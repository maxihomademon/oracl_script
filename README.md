# Oracle XE в Docker

| Файл | Назначение |
|---|---|
| [setup-nts.py](setup-nts.py) | Учётная запись NTS, права и синонимы |
| [oracle-l2-v2.py](oracle-l2-v2.py) | Процедуры очистки PLAZA и четыре таймера systemd |
| [legacy/oracle-l2.py](legacy/oracle-l2.py) | Первая версия, требует готовых процедур. Не устанавливайте вместе с v2 |
| [symmetricds](symmetricds/) | Альтернативные SQL-скрипты настройки SymmetricDS |
| [rutoll_costs_template.sql](sql/rutoll_costs_template.sql) | Одна вставка с привязанными параметрами без тарифных данных |

## Очистка данных PLAZA

На хосте Docker нужны Python 3 и systemd. Для проверки без удаления выполните `sudo python3 oracle-l2-v2.py audit`. Для просмотра встроенного SQL используйте `sudo python3 oracle-l2-v2.py print-sql`.

После проверки резервной копии и условий хранения команда `sudo python3 oracle-l2-v2.py prepare` создаёт отсутствующие процедуры. Команда `sudo python3 oracle-l2-v2.py install` устанавливает службы и выключенные таймеры, сохраняя пароль PLAZA в /etc/rutoll-oracle-l2/plaza.password с правами 0600. Для NTS используйте отдельный setup-nts.py.

**Запуск служб или команды run удаляет данные с фиксацией по пакетам.** Проверьте часовой пояс, передачу на L3, зависимые таблицы и репликацию удалений до включения. photos использует начало часа минус 5 часов. transactions и turns используют начало предыдущего месяца минус 3 часа, exit-helper — начало предыдущего месяца. У turns и exit-helper нет фильтра TOREAD_L3. Расписание по времени хоста — photos каждый час в :15, остальные первого числа в 00:30, 01:00 и 01:45 соответственно.

## SymmetricDS

Выберите один вариант под свою схему и клиент. Не выполняйте каталог целиком. Сначала проверьте SQL на копии базы, сохраните конфигурацию и остановите затронутые движки на время изменения. Файлы могут содержать COMMIT и DELETE без WHERE.

- fixed_sqlplus и fixed — одинаковые варианты с MERGE. fixed_dbeaver предназначен для DBeaver.
- insert_if_not_exists, plsql_ignore_duplicates, pure_sql и single_block — альтернативные варианты для DBeaver с разным поведением при совпадениях.
- delete_insert, fixed_dates, symmetric_config и oracle_symmetricds_setup содержат удаление конфигурации. Проверьте внешние ключи и существующие узлы перед запуском.

## Настройка NTS в Oracle XE 21c

[setup-nts.py](setup-nts.py) запускается на хосте Docker с Python 3. Скрипт вызывает SQL*Plus через docker exec от имени oracle в контейнере oracle-xe-21c-db. Административные запросы выполняются с правами SYSDBA в XE, CDB$ROOT.

## Проверка без изменений

```bash
sudo python3 setup-nts.py check
```

Команда проверяет пользователя, конфликты имён, табличные пространства и наличие 50 объектов PLAZA. Пароль нового пользователя запрашивается интерактивно.

## Создание и проверка

При пустом PREFIX=[] и отсутствии NTS выполните команды по очереди.

```bash
sudo python3 setup-nts.py apply
sudo python3 setup-nts.py verify
sudo python3 setup-nts.py test
```

Пользователь общий для CDB. CREATE SESSION и объектные права выдаются в корневом контейнере. Скрипт создаёт 50 частных синонимов, выдаёт SELECT, INSERT, UPDATE, DELETE на 46 таблиц или представлений и SELECT на 4 последовательности. Флаг --any-synonym дополнительно выдаёт широкую привилегию CREATE ANY SYNONYM. Для создания синонимов самим скриптом она не нужна.

DDL и GRANT могут сохраниться частично при ошибке. Для дополнения прав существующего NTS после проверки его владельца используйте apply --existing-nts. Пароль не изменяется.

## Если PREFIX=[C##]

**Изменение COMMON_USER_PREFIX затрагивает всю CDB и допускает конфликты имён в PDB.** Сначала проверьте процедуру на тестовой копии. Нужны резервная копия базы, план восстановления и окно обслуживания. Согласуйте остановку зависимых приложений. Скрипт не перезапускает Oracle.

1. Команда `sudo python3 setup-nts.py stage --allow-cdb-change` сохраняет копию параметров в PFILE и записывает пустой префикс в SPFILE.
2. После планового перезапуска Oracle проверьте открытие PDB и результат check. Только при PREFIX=[] переходите к созданию NTS.
3. Для возврата C## выполните `sudo python3 setup-nts.py restore --allow-cdb-change`. После следующего планового перезапуска повторите check, verify и test. Проверьте доступность всех PDB и приложений.

Параметр описан в [документации Oracle](https://docs.oracle.com/en/database/oracle/oracle-database/21/refrn/COMMON_USER_PREFIX.html). На рабочей базе сценарий не проверен.
