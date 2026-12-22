#!/usr/bin/env python3
"""Oracle XE 21 / PLAZA, CDB$ROOT. No automatic restart or password reset."""
import argparse, getpass, re, subprocess, datetime, sys
TABLES="BLACKLISTED_PLATES DEVICES_HOME DEVICES_IOP EMERGENCY_PASSAGES EMERGENCY_TYPES ETS_PROVIDERS FARECODES FAREINFO FARES GRNZ JOURNEYINFO JOURNEYS LANE_IDS LANE_MODES LISTINFO MODULATION MODULATIONCODES MODULATIONINFO MOPOBSERVATIONCODES MOPTYPES OBE_CARDME OBE_ISSUERS OBE_MODELS OPERATIONCODES PARAMETERINFO PARAMETERS PASSAGEOBSERVATIONCODES PASSAGEOBSERVATION_COUNTERS PHOTOS PHOTOSTRACE RECEIPT_PARAMS ROAMING_SUBSCRIBERS ROAMING_TRANSACTIONS ROAMING_VERSIONS RUTOLL_COSTS STAFF STAFF_CARD STAFFINFO SUBSCRIBERS SUBSCRIBERS_EX TABLEINFO TABLES TRANSACTIONS TRAVEL_TIMES TURN_REPORT TURNS".split()
SEQS="SEQ_STAFF STAFF_CARD_ID STAFF_ID TABLES_ID".split()
ALL=TABLES+SEQS
def require(cond,msg):
    if not cond: raise SystemExit(msg)
def sql(body,secret='',test=False):
    connect='connect / as sysdba' if not test else 'connect NTS/"'+secret+'"@//localhost:1521/XE'
    data="""whenever oserror exit failure rollback
whenever sqlerror exit failure rollback
set echo off
set verify off
set define off
"""+connect+"""
set heading off
set feedback off
set linesize 300
set pagesize 0
set sqlblanklines on
begin
 if sys_context('USERENV','CON_NAME')<>'CDB$ROOT' or upper(sys_context('USERENV','DB_NAME'))<>'XE' or user<>'"""+('NTS' if test else 'SYS')+"""' then raise_application_error(-20001,'Unexpected database or login'); end if;
end;
/
"""+body+'\nprompt NTS_END\nexit success rollback\n'
    p=subprocess.run(['docker','exec','-i','-u','oracle','oracle-xe-21c-db','sqlplus','-s','-L','/nolog'],input=data,text=True,stdout=subprocess.PIPE,stderr=subprocess.STDOUT)
    out=p.stdout.strip()
    if secret: out=out.replace(secret,'***')
    require(not p.returncode and out.endswith('NTS_END') and not re.search(r'(?m)^\s*(ORA|PLS|SP2)-\d',out),out+'\nОшибка. Уже выполненные DDL и GRANT сохраняются.')
    return [l.strip() for l in out.splitlines() if l.strip() and l.strip()!='NTS_END']
def listing(names): return ','.join("'"+n+"'" for n in names)
def scan():
    lines=sql(f"""select 'PREFIX=['||value||']' from v$parameter where name='common_user_prefix';
select 'SPFILE='||value from v$parameter where name='spfile';
select 'PENDING='||sid||':'||nvl(value,'EMPTY') from v$spparameter where name='common_user_prefix' and isspecified='TRUE';
select 'PDB='||name||':'||open_mode from v$pdbs;
select 'USER='||common||':'||oracle_maintained||':'||account_status from dba_users where username='NTS';
select 'LOCAL='||con_id from cdb_users where username='NTS' and common='NO';
select 'ROLE='||con_id from cdb_roles where role='NTS';
select 'TS='||tablespace_name from dba_tablespaces where tablespace_name in ('PLAZA','TEMP') and status='ONLINE';
select 'OBJ='||object_name from dba_objects where owner='PLAZA' and status='VALID' and ((object_type in ('TABLE','VIEW') and object_name in ({listing(TABLES)})) or (object_type='SEQUENCE' and object_name in ({listing(SEQS)})));
select 'CONFLICT='||object_name from dba_objects where owner='NTS' and object_name in ({listing(ALL)}) and object_type<>'SYNONYM';
select case when table_owner='PLAZA' and table_name=synonym_name and db_link is null then 'SYN=' else 'CONFLICT=' end||synonym_name from dba_synonyms where owner='NTS' and synonym_name in ({listing(ALL)});
select 'PRIV='||table_name||':'||privilege from dba_tab_privs where grantee='NTS' and owner='PLAZA';
select 'SYS='||privilege from dba_sys_privs where grantee='NTS';""")
    for x in lines:
        if not x.startswith(('OBJ=','SYN=','PRIV=')): print(x)
    return set(lines)
def validate(s):
    missing=[n for n in ALL if 'OBJ='+n not in s]
    require(not missing,'Отсутствуют объекты: '+str(missing))
    require({'TS=PLAZA','TS=TEMP'}<=s,'Проверьте PLAZA и TEMP')
    require(not any(x.startswith(('ROLE=','LOCAL=','CONFLICT=')) or (x.startswith('PDB=') and x.split(':')[-1] not in ('READ ONLY','READ WRITE')) for x in s),'Конфликт имён или закрытая PDB')
    print('Проверено 46 таблиц/представлений и 4 последовательности.')
def verify(s):
    missing=[]
    for n in ALL:
        if 'SYN='+n not in s: missing.append('SYN '+n)
        for v in (['SELECT'] if n in SEQS else ['SELECT','INSERT','UPDATE','DELETE']):
            if 'PRIV='+n+':'+v not in s: missing.append(v+' '+n)
    require(not missing and 'SYS=CREATE SESSION' in s and 'USER=YES:N:OPEN' in s,'Проверьте пользователя, CREATE SESSION и права: '+str(missing))
    print('NTS OPEN, CREATE SESSION, 188 объектных прав и 50 синонимов проверены.')
def main():
    a=argparse.ArgumentParser(description=__doc__)
    a.add_argument('mode',choices=['check','stage','apply','restore','verify','test'])
    a.add_argument('--allow-cdb-change',action='store_true')
    a.add_argument('--existing-nts',action='store_true')
    a.add_argument('--any-synonym',action='store_true',help='Дополнительная системная привилегия из оригинала')
    args=a.parse_args()
    s=scan()
    existing=any(x.startswith('USER=') for x in s)
    if args.mode in ('stage','restore'):
        require(args.allow_cdb_change,'Изменение общего параметра требует --allow-cdb-change')
        require(any(x.startswith('SPFILE=') and len(x)>7 for x in s),'SPFILE не обнаружен')
        require(not any(x.startswith('PENDING=') and x not in ('PENDING=*:C##','PENDING=*:EMPTY') for x in s),'Нестандартные параметры SPFILE')
        if args.mode=='restore':
            sql("alter system set common_user_prefix='C##' scope=spfile sid='*';")
            print('C## записан в SPFILE. Вступит в силу после перезапуска.')
            return
        validate(s)
        require(not existing and 'PREFIX=[C##]' in s,'NTS уже существует или префикс отличается от C##')
        backup='/opt/oracle/oradata/initXE_before_NTS_'+datetime.datetime.now().strftime('%Y%m%d%H%M%S')+'.ora'
        sql("create pfile='"+backup+"' from spfile;")
        print('Копия параметров внутри контейнера:',backup)
        sql("alter system set common_user_prefix='' scope=spfile sid='*';")
        print('Пустой префикс записан в SPFILE. Нужен перезапуск.')
        return
    validate(s)
    if args.mode=='check':
        print('NTS существует' if existing else 'NTS отсутствует')
        return
    pw=''
    if args.mode=='apply':
        if existing:
            require(args.existing_nts and 'USER=YES:N:OPEN' in s,'Проверьте существующий NTS. Для добавления прав используйте --existing-nts. Пароль не изменяется.')
        else:
            require('PREFIX=[]' in s,'Создание NTS при текущем префиксе невозможнo. Проверьте stage и перезапуск.')
            while True:
                pw=getpass.getpass('Новый пароль NTS (8–30 символов): ')
                if not 8 <= len(pw) <= 30:
                    print('Длина пароля должна быть от 8 до 30 символов.')
                elif not re.fullmatch(r'[A-Za-z0-9_#!@.%-]+',pw):
                    print('Разрешены A-Z a-z 0-9 _#!@.%-')
                elif pw != getpass.getpass('Повторите пароль: '):
                    print('Пароли не совпадают. Введите заново.')
                else:
                    break
            sql(f'create user NTS identified by "{pw}" container=all;',pw)
        statements=['alter user NTS default tablespace PLAZA container=current;','alter user NTS temporary tablespace TEMP container=current;','grant create session to NTS container=current;']
        if args.any_synonym: statements.append('grant create any synonym to NTS container=current;')
        for n in ALL:
            priv='select' if n in SEQS else 'select, insert, update, delete'
            statements.append(f'grant {priv} on PLAZA.{n} to NTS;')
            if 'SYN='+n not in s: statements.append(f'create synonym NTS.{n} for PLAZA.{n};')
        sql('\n'.join(statements))
        s=scan()
        if args.any_synonym: require('SYS=CREATE ANY SYNONYM' in s,'Проверьте CREATE ANY SYNONYM')
    verify(s)
    if args.mode=='test' or pw:
        pw=pw or getpass.getpass('Пароль NTS: ')
        require(pw and not any(c in pw for c in '"\r\n\x00'),'Недопустимый пароль')
        sql('\n'.join('select 1 from '+n+' where 1=0;' for n in TABLES),pw,True)
        print('Вход NTS и обращение к 46 объектам через синонимы проверены.')
if __name__=='__main__': main()
