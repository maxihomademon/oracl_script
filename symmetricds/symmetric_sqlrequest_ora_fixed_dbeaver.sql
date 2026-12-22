-- DBeaver / SQL Developer compatible version.
-- Запускать как SQL script, не как один statement.

-- Исправленная версия symmetric_sqlrequest_ora.sql
-- Режим: идемпотентная загрузка конфигурации SymmetricDS для Oracle.
-- Все INSERT заменены на MERGE: при наличии записи она обновляется, при отсутствии добавляется.
-- create_time сохраняется при обновлении и заполняется только при первой вставке.
-- to_date(sysdate, ...) заменено на SYSDATE.


MERGE INTO sym_node_group t
USING (
    SELECT
        'level2' AS node_group_id,
        'Level SVP2' AS description,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time
    FROM dual
) s
ON (
    t.node_group_id = s.node_group_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.description = s.description,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time
WHEN NOT MATCHED THEN
    INSERT (node_group_id, description, create_time, last_update_by, last_update_time)
    VALUES (s.node_group_id, s.description, s.create_time, s.last_update_by, s.last_update_time);

MERGE INTO sym_node_group t
USING (
    SELECT
        'level1' AS node_group_id,
        'Level LC' AS description,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time
    FROM dual
) s
ON (
    t.node_group_id = s.node_group_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.description = s.description,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time
WHEN NOT MATCHED THEN
    INSERT (node_group_id, description, create_time, last_update_by, last_update_time)
    VALUES (s.node_group_id, s.description, s.create_time, s.last_update_by, s.last_update_time);

MERGE INTO sym_node_group_link t
USING (
    SELECT
        'level1' AS source_node_group_id,
        'level2' AS target_node_group_id,
        'P' AS data_event_action,
        1 AS sync_config_enabled,
        0 AS is_reversible,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time
    FROM dual
) s
ON (
    t.source_node_group_id = s.source_node_group_id AND
    t.target_node_group_id = s.target_node_group_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.data_event_action = s.data_event_action,
        t.sync_config_enabled = s.sync_config_enabled,
        t.is_reversible = s.is_reversible,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time
WHEN NOT MATCHED THEN
    INSERT (source_node_group_id, target_node_group_id, data_event_action, sync_config_enabled, is_reversible, create_time, last_update_by, last_update_time)
    VALUES (s.source_node_group_id, s.target_node_group_id, s.data_event_action, s.sync_config_enabled, s.is_reversible, s.create_time, s.last_update_by, s.last_update_time);

MERGE INTO sym_node_group_link t
USING (
    SELECT
        'level2' AS source_node_group_id,
        'level1' AS target_node_group_id,
        'W' AS data_event_action,
        1 AS sync_config_enabled,
        0 AS is_reversible,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time
    FROM dual
) s
ON (
    t.source_node_group_id = s.source_node_group_id AND
    t.target_node_group_id = s.target_node_group_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.data_event_action = s.data_event_action,
        t.sync_config_enabled = s.sync_config_enabled,
        t.is_reversible = s.is_reversible,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time
WHEN NOT MATCHED THEN
    INSERT (source_node_group_id, target_node_group_id, data_event_action, sync_config_enabled, is_reversible, create_time, last_update_by, last_update_time)
    VALUES (s.source_node_group_id, s.target_node_group_id, s.data_event_action, s.sync_config_enabled, s.is_reversible, s.create_time, s.last_update_by, s.last_update_time);

MERGE INTO sym_router t
USING (
    SELECT
        '1_2_identity' AS router_id,
        null AS target_catalog_name,
        null AS target_schema_name,
        null AS target_table_name,
        'level1' AS source_node_group_id,
        'level2' AS target_node_group_id,
        'default' AS router_type,
        null AS router_expression,
        1 AS sync_on_update,
        1 AS sync_on_insert,
        1 AS sync_on_delete,
        1 AS use_source_catalog_schema,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.router_id = s.router_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.target_catalog_name = s.target_catalog_name,
        t.target_schema_name = s.target_schema_name,
        t.target_table_name = s.target_table_name,
        t.source_node_group_id = s.source_node_group_id,
        t.target_node_group_id = s.target_node_group_id,
        t.router_type = s.router_type,
        t.router_expression = s.router_expression,
        t.sync_on_update = s.sync_on_update,
        t.sync_on_insert = s.sync_on_insert,
        t.sync_on_delete = s.sync_on_delete,
        t.use_source_catalog_schema = s.use_source_catalog_schema,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (router_id, target_catalog_name, target_schema_name, target_table_name, source_node_group_id, target_node_group_id, router_type, router_expression, sync_on_update, sync_on_insert, sync_on_delete, use_source_catalog_schema, create_time, last_update_by, last_update_time, description)
    VALUES (s.router_id, s.target_catalog_name, s.target_schema_name, s.target_table_name, s.source_node_group_id, s.target_node_group_id, s.router_type, s.router_expression, s.sync_on_update, s.sync_on_insert, s.sync_on_delete, s.use_source_catalog_schema, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_router t
USING (
    SELECT
        '2_1_identity' AS router_id,
        null AS target_catalog_name,
        null AS target_schema_name,
        null AS target_table_name,
        'level2' AS source_node_group_id,
        'level1' AS target_node_group_id,
        'default' AS router_type,
        null AS router_expression,
        1 AS sync_on_update,
        1 AS sync_on_insert,
        1 AS sync_on_delete,
        1 AS use_source_catalog_schema,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.router_id = s.router_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.target_catalog_name = s.target_catalog_name,
        t.target_schema_name = s.target_schema_name,
        t.target_table_name = s.target_table_name,
        t.source_node_group_id = s.source_node_group_id,
        t.target_node_group_id = s.target_node_group_id,
        t.router_type = s.router_type,
        t.router_expression = s.router_expression,
        t.sync_on_update = s.sync_on_update,
        t.sync_on_insert = s.sync_on_insert,
        t.sync_on_delete = s.sync_on_delete,
        t.use_source_catalog_schema = s.use_source_catalog_schema,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (router_id, target_catalog_name, target_schema_name, target_table_name, source_node_group_id, target_node_group_id, router_type, router_expression, sync_on_update, sync_on_insert, sync_on_delete, use_source_catalog_schema, create_time, last_update_by, last_update_time, description)
    VALUES (s.router_id, s.target_catalog_name, s.target_schema_name, s.target_table_name, s.source_node_group_id, s.target_node_group_id, s.router_type, s.router_expression, s.sync_on_update, s.sync_on_insert, s.sync_on_delete, s.use_source_catalog_schema, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_channel t
USING (
    SELECT
        'alarms' AS channel_id,
        1 AS processing_order,
        100000 AS max_batch_size,
        60 AS max_batch_to_send,
        100000 AS max_data_to_route,
        0 AS extract_period_millis,
        1 AS enabled,
        1 AS use_old_data_to_route,
        1 AS use_row_data_to_route,
        1 AS use_pk_data_to_route,
        0 AS reload_flag,
        0 AS file_sync_flag,
        0 AS contains_big_lob,
        'default' AS batch_algorithm,
        'default' AS data_loader_type,
        'alarms from lane' AS description,
        'default' AS queue,
        0.000 AS max_network_kbps,
        null AS data_event_action,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time
    FROM dual
) s
ON (
    t.channel_id = s.channel_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.processing_order = s.processing_order,
        t.max_batch_size = s.max_batch_size,
        t.max_batch_to_send = s.max_batch_to_send,
        t.max_data_to_route = s.max_data_to_route,
        t.extract_period_millis = s.extract_period_millis,
        t.enabled = s.enabled,
        t.use_old_data_to_route = s.use_old_data_to_route,
        t.use_row_data_to_route = s.use_row_data_to_route,
        t.use_pk_data_to_route = s.use_pk_data_to_route,
        t.reload_flag = s.reload_flag,
        t.file_sync_flag = s.file_sync_flag,
        t.contains_big_lob = s.contains_big_lob,
        t.batch_algorithm = s.batch_algorithm,
        t.data_loader_type = s.data_loader_type,
        t.description = s.description,
        t.queue = s.queue,
        t.max_network_kbps = s.max_network_kbps,
        t.data_event_action = s.data_event_action,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time
WHEN NOT MATCHED THEN
    INSERT (channel_id, processing_order, max_batch_size, max_batch_to_send, max_data_to_route, extract_period_millis, enabled, use_old_data_to_route, use_row_data_to_route, use_pk_data_to_route, reload_flag, file_sync_flag, contains_big_lob, batch_algorithm, data_loader_type, description, queue, max_network_kbps, data_event_action, create_time, last_update_by, last_update_time)
    VALUES (s.channel_id, s.processing_order, s.max_batch_size, s.max_batch_to_send, s.max_data_to_route, s.extract_period_millis, s.enabled, s.use_old_data_to_route, s.use_row_data_to_route, s.use_pk_data_to_route, s.reload_flag, s.file_sync_flag, s.contains_big_lob, s.batch_algorithm, s.data_loader_type, s.description, s.queue, s.max_network_kbps, s.data_event_action, s.create_time, s.last_update_by, s.last_update_time);

MERGE INTO sym_channel t
USING (
    SELECT
        'codes' AS channel_id,
        1 AS processing_order,
        100000 AS max_batch_size,
        60 AS max_batch_to_send,
        100000 AS max_data_to_route,
        0 AS extract_period_millis,
        1 AS enabled,
        1 AS use_old_data_to_route,
        1 AS use_row_data_to_route,
        1 AS use_pk_data_to_route,
        0 AS reload_flag,
        0 AS file_sync_flag,
        0 AS contains_big_lob,
        'default' AS batch_algorithm,
        'default' AS data_loader_type,
        'constant data from level2' AS description,
        'default' AS queue,
        0.000 AS max_network_kbps,
        null AS data_event_action,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time
    FROM dual
) s
ON (
    t.channel_id = s.channel_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.processing_order = s.processing_order,
        t.max_batch_size = s.max_batch_size,
        t.max_batch_to_send = s.max_batch_to_send,
        t.max_data_to_route = s.max_data_to_route,
        t.extract_period_millis = s.extract_period_millis,
        t.enabled = s.enabled,
        t.use_old_data_to_route = s.use_old_data_to_route,
        t.use_row_data_to_route = s.use_row_data_to_route,
        t.use_pk_data_to_route = s.use_pk_data_to_route,
        t.reload_flag = s.reload_flag,
        t.file_sync_flag = s.file_sync_flag,
        t.contains_big_lob = s.contains_big_lob,
        t.batch_algorithm = s.batch_algorithm,
        t.data_loader_type = s.data_loader_type,
        t.description = s.description,
        t.queue = s.queue,
        t.max_network_kbps = s.max_network_kbps,
        t.data_event_action = s.data_event_action,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time
WHEN NOT MATCHED THEN
    INSERT (channel_id, processing_order, max_batch_size, max_batch_to_send, max_data_to_route, extract_period_millis, enabled, use_old_data_to_route, use_row_data_to_route, use_pk_data_to_route, reload_flag, file_sync_flag, contains_big_lob, batch_algorithm, data_loader_type, description, queue, max_network_kbps, data_event_action, create_time, last_update_by, last_update_time)
    VALUES (s.channel_id, s.processing_order, s.max_batch_size, s.max_batch_to_send, s.max_data_to_route, s.extract_period_millis, s.enabled, s.use_old_data_to_route, s.use_row_data_to_route, s.use_pk_data_to_route, s.reload_flag, s.file_sync_flag, s.contains_big_lob, s.batch_algorithm, s.data_loader_type, s.description, s.queue, s.max_network_kbps, s.data_event_action, s.create_time, s.last_update_by, s.last_update_time);

MERGE INTO sym_channel t
USING (
    SELECT
        'config' AS channel_id,
        0 AS processing_order,
        2000 AS max_batch_size,
        100 AS max_batch_to_send,
        10000 AS max_data_to_route,
        0 AS extract_period_millis,
        1 AS enabled,
        1 AS use_old_data_to_route,
        1 AS use_row_data_to_route,
        1 AS use_pk_data_to_route,
        0 AS reload_flag,
        0 AS file_sync_flag,
        1 AS contains_big_lob,
        'default' AS batch_algorithm,
        'default' AS data_loader_type,
        null AS description,
        'default' AS queue,
        0.000 AS max_network_kbps,
        null AS data_event_action,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time
    FROM dual
) s
ON (
    t.channel_id = s.channel_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.processing_order = s.processing_order,
        t.max_batch_size = s.max_batch_size,
        t.max_batch_to_send = s.max_batch_to_send,
        t.max_data_to_route = s.max_data_to_route,
        t.extract_period_millis = s.extract_period_millis,
        t.enabled = s.enabled,
        t.use_old_data_to_route = s.use_old_data_to_route,
        t.use_row_data_to_route = s.use_row_data_to_route,
        t.use_pk_data_to_route = s.use_pk_data_to_route,
        t.reload_flag = s.reload_flag,
        t.file_sync_flag = s.file_sync_flag,
        t.contains_big_lob = s.contains_big_lob,
        t.batch_algorithm = s.batch_algorithm,
        t.data_loader_type = s.data_loader_type,
        t.description = s.description,
        t.queue = s.queue,
        t.max_network_kbps = s.max_network_kbps,
        t.data_event_action = s.data_event_action,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time
WHEN NOT MATCHED THEN
    INSERT (channel_id, processing_order, max_batch_size, max_batch_to_send, max_data_to_route, extract_period_millis, enabled, use_old_data_to_route, use_row_data_to_route, use_pk_data_to_route, reload_flag, file_sync_flag, contains_big_lob, batch_algorithm, data_loader_type, description, queue, max_network_kbps, data_event_action, create_time, last_update_by, last_update_time)
    VALUES (s.channel_id, s.processing_order, s.max_batch_size, s.max_batch_to_send, s.max_data_to_route, s.extract_period_millis, s.enabled, s.use_old_data_to_route, s.use_row_data_to_route, s.use_pk_data_to_route, s.reload_flag, s.file_sync_flag, s.contains_big_lob, s.batch_algorithm, s.data_loader_type, s.description, s.queue, s.max_network_kbps, s.data_event_action, s.create_time, s.last_update_by, s.last_update_time);

MERGE INTO sym_channel t
USING (
    SELECT
        'counters' AS channel_id,
        1 AS processing_order,
        100000 AS max_batch_size,
        60 AS max_batch_to_send,
        100000 AS max_data_to_route,
        0 AS extract_period_millis,
        1 AS enabled,
        1 AS use_old_data_to_route,
        1 AS use_row_data_to_route,
        1 AS use_pk_data_to_route,
        0 AS reload_flag,
        0 AS file_sync_flag,
        0 AS contains_big_lob,
        'default' AS batch_algorithm,
        'default' AS data_loader_type,
        'counters from lane' AS description,
        'default' AS queue,
        0.000 AS max_network_kbps,
        null AS data_event_action,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time
    FROM dual
) s
ON (
    t.channel_id = s.channel_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.processing_order = s.processing_order,
        t.max_batch_size = s.max_batch_size,
        t.max_batch_to_send = s.max_batch_to_send,
        t.max_data_to_route = s.max_data_to_route,
        t.extract_period_millis = s.extract_period_millis,
        t.enabled = s.enabled,
        t.use_old_data_to_route = s.use_old_data_to_route,
        t.use_row_data_to_route = s.use_row_data_to_route,
        t.use_pk_data_to_route = s.use_pk_data_to_route,
        t.reload_flag = s.reload_flag,
        t.file_sync_flag = s.file_sync_flag,
        t.contains_big_lob = s.contains_big_lob,
        t.batch_algorithm = s.batch_algorithm,
        t.data_loader_type = s.data_loader_type,
        t.description = s.description,
        t.queue = s.queue,
        t.max_network_kbps = s.max_network_kbps,
        t.data_event_action = s.data_event_action,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time
WHEN NOT MATCHED THEN
    INSERT (channel_id, processing_order, max_batch_size, max_batch_to_send, max_data_to_route, extract_period_millis, enabled, use_old_data_to_route, use_row_data_to_route, use_pk_data_to_route, reload_flag, file_sync_flag, contains_big_lob, batch_algorithm, data_loader_type, description, queue, max_network_kbps, data_event_action, create_time, last_update_by, last_update_time)
    VALUES (s.channel_id, s.processing_order, s.max_batch_size, s.max_batch_to_send, s.max_data_to_route, s.extract_period_millis, s.enabled, s.use_old_data_to_route, s.use_row_data_to_route, s.use_pk_data_to_route, s.reload_flag, s.file_sync_flag, s.contains_big_lob, s.batch_algorithm, s.data_loader_type, s.description, s.queue, s.max_network_kbps, s.data_event_action, s.create_time, s.last_update_by, s.last_update_time);

MERGE INTO sym_channel t
USING (
    SELECT
        'default' AS channel_id,
        99999 AS processing_order,
        1000 AS max_batch_size,
        100 AS max_batch_to_send,
        10000 AS max_data_to_route,
        0 AS extract_period_millis,
        1 AS enabled,
        1 AS use_old_data_to_route,
        1 AS use_row_data_to_route,
        1 AS use_pk_data_to_route,
        0 AS reload_flag,
        0 AS file_sync_flag,
        0 AS contains_big_lob,
        'default' AS batch_algorithm,
        'default' AS data_loader_type,
        null AS description,
        'default' AS queue,
        0.000 AS max_network_kbps,
        null AS data_event_action,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time
    FROM dual
) s
ON (
    t.channel_id = s.channel_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.processing_order = s.processing_order,
        t.max_batch_size = s.max_batch_size,
        t.max_batch_to_send = s.max_batch_to_send,
        t.max_data_to_route = s.max_data_to_route,
        t.extract_period_millis = s.extract_period_millis,
        t.enabled = s.enabled,
        t.use_old_data_to_route = s.use_old_data_to_route,
        t.use_row_data_to_route = s.use_row_data_to_route,
        t.use_pk_data_to_route = s.use_pk_data_to_route,
        t.reload_flag = s.reload_flag,
        t.file_sync_flag = s.file_sync_flag,
        t.contains_big_lob = s.contains_big_lob,
        t.batch_algorithm = s.batch_algorithm,
        t.data_loader_type = s.data_loader_type,
        t.description = s.description,
        t.queue = s.queue,
        t.max_network_kbps = s.max_network_kbps,
        t.data_event_action = s.data_event_action,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time
WHEN NOT MATCHED THEN
    INSERT (channel_id, processing_order, max_batch_size, max_batch_to_send, max_data_to_route, extract_period_millis, enabled, use_old_data_to_route, use_row_data_to_route, use_pk_data_to_route, reload_flag, file_sync_flag, contains_big_lob, batch_algorithm, data_loader_type, description, queue, max_network_kbps, data_event_action, create_time, last_update_by, last_update_time)
    VALUES (s.channel_id, s.processing_order, s.max_batch_size, s.max_batch_to_send, s.max_data_to_route, s.extract_period_millis, s.enabled, s.use_old_data_to_route, s.use_row_data_to_route, s.use_pk_data_to_route, s.reload_flag, s.file_sync_flag, s.contains_big_lob, s.batch_algorithm, s.data_loader_type, s.description, s.queue, s.max_network_kbps, s.data_event_action, s.create_time, s.last_update_by, s.last_update_time);

MERGE INTO sym_channel t
USING (
    SELECT
        'dynamic' AS channel_id,
        99999 AS processing_order,
        1000 AS max_batch_size,
        100 AS max_batch_to_send,
        10000 AS max_data_to_route,
        0 AS extract_period_millis,
        1 AS enabled,
        1 AS use_old_data_to_route,
        1 AS use_row_data_to_route,
        1 AS use_pk_data_to_route,
        0 AS reload_flag,
        0 AS file_sync_flag,
        0 AS contains_big_lob,
        'default' AS batch_algorithm,
        'default' AS data_loader_type,
        null AS description,
        'default' AS queue,
        0.000 AS max_network_kbps,
        null AS data_event_action,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time
    FROM dual
) s
ON (
    t.channel_id = s.channel_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.processing_order = s.processing_order,
        t.max_batch_size = s.max_batch_size,
        t.max_batch_to_send = s.max_batch_to_send,
        t.max_data_to_route = s.max_data_to_route,
        t.extract_period_millis = s.extract_period_millis,
        t.enabled = s.enabled,
        t.use_old_data_to_route = s.use_old_data_to_route,
        t.use_row_data_to_route = s.use_row_data_to_route,
        t.use_pk_data_to_route = s.use_pk_data_to_route,
        t.reload_flag = s.reload_flag,
        t.file_sync_flag = s.file_sync_flag,
        t.contains_big_lob = s.contains_big_lob,
        t.batch_algorithm = s.batch_algorithm,
        t.data_loader_type = s.data_loader_type,
        t.description = s.description,
        t.queue = s.queue,
        t.max_network_kbps = s.max_network_kbps,
        t.data_event_action = s.data_event_action,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time
WHEN NOT MATCHED THEN
    INSERT (channel_id, processing_order, max_batch_size, max_batch_to_send, max_data_to_route, extract_period_millis, enabled, use_old_data_to_route, use_row_data_to_route, use_pk_data_to_route, reload_flag, file_sync_flag, contains_big_lob, batch_algorithm, data_loader_type, description, queue, max_network_kbps, data_event_action, create_time, last_update_by, last_update_time)
    VALUES (s.channel_id, s.processing_order, s.max_batch_size, s.max_batch_to_send, s.max_data_to_route, s.extract_period_millis, s.enabled, s.use_old_data_to_route, s.use_row_data_to_route, s.use_pk_data_to_route, s.reload_flag, s.file_sync_flag, s.contains_big_lob, s.batch_algorithm, s.data_loader_type, s.description, s.queue, s.max_network_kbps, s.data_event_action, s.create_time, s.last_update_by, s.last_update_time);

MERGE INTO sym_channel t
USING (
    SELECT
        'filesync' AS channel_id,
        3 AS processing_order,
        100 AS max_batch_size,
        100 AS max_batch_to_send,
        10000 AS max_data_to_route,
        0 AS extract_period_millis,
        1 AS enabled,
        1 AS use_old_data_to_route,
        1 AS use_row_data_to_route,
        1 AS use_pk_data_to_route,
        0 AS reload_flag,
        1 AS file_sync_flag,
        0 AS contains_big_lob,
        'nontransactional' AS batch_algorithm,
        'default' AS data_loader_type,
        null AS description,
        'default' AS queue,
        0.000 AS max_network_kbps,
        null AS data_event_action,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time
    FROM dual
) s
ON (
    t.channel_id = s.channel_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.processing_order = s.processing_order,
        t.max_batch_size = s.max_batch_size,
        t.max_batch_to_send = s.max_batch_to_send,
        t.max_data_to_route = s.max_data_to_route,
        t.extract_period_millis = s.extract_period_millis,
        t.enabled = s.enabled,
        t.use_old_data_to_route = s.use_old_data_to_route,
        t.use_row_data_to_route = s.use_row_data_to_route,
        t.use_pk_data_to_route = s.use_pk_data_to_route,
        t.reload_flag = s.reload_flag,
        t.file_sync_flag = s.file_sync_flag,
        t.contains_big_lob = s.contains_big_lob,
        t.batch_algorithm = s.batch_algorithm,
        t.data_loader_type = s.data_loader_type,
        t.description = s.description,
        t.queue = s.queue,
        t.max_network_kbps = s.max_network_kbps,
        t.data_event_action = s.data_event_action,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time
WHEN NOT MATCHED THEN
    INSERT (channel_id, processing_order, max_batch_size, max_batch_to_send, max_data_to_route, extract_period_millis, enabled, use_old_data_to_route, use_row_data_to_route, use_pk_data_to_route, reload_flag, file_sync_flag, contains_big_lob, batch_algorithm, data_loader_type, description, queue, max_network_kbps, data_event_action, create_time, last_update_by, last_update_time)
    VALUES (s.channel_id, s.processing_order, s.max_batch_size, s.max_batch_to_send, s.max_data_to_route, s.extract_period_millis, s.enabled, s.use_old_data_to_route, s.use_row_data_to_route, s.use_pk_data_to_route, s.reload_flag, s.file_sync_flag, s.contains_big_lob, s.batch_algorithm, s.data_loader_type, s.description, s.queue, s.max_network_kbps, s.data_event_action, s.create_time, s.last_update_by, s.last_update_time);

MERGE INTO sym_channel t
USING (
    SELECT
        'filesync_reload' AS channel_id,
        1 AS processing_order,
        10000 AS max_batch_size,
        100 AS max_batch_to_send,
        10000 AS max_data_to_route,
        0 AS extract_period_millis,
        1 AS enabled,
        1 AS use_old_data_to_route,
        1 AS use_row_data_to_route,
        1 AS use_pk_data_to_route,
        1 AS reload_flag,
        1 AS file_sync_flag,
        0 AS contains_big_lob,
        'nontransactional' AS batch_algorithm,
        'default' AS data_loader_type,
        null AS description,
        'default' AS queue,
        0.000 AS max_network_kbps,
        null AS data_event_action,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time
    FROM dual
) s
ON (
    t.channel_id = s.channel_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.processing_order = s.processing_order,
        t.max_batch_size = s.max_batch_size,
        t.max_batch_to_send = s.max_batch_to_send,
        t.max_data_to_route = s.max_data_to_route,
        t.extract_period_millis = s.extract_period_millis,
        t.enabled = s.enabled,
        t.use_old_data_to_route = s.use_old_data_to_route,
        t.use_row_data_to_route = s.use_row_data_to_route,
        t.use_pk_data_to_route = s.use_pk_data_to_route,
        t.reload_flag = s.reload_flag,
        t.file_sync_flag = s.file_sync_flag,
        t.contains_big_lob = s.contains_big_lob,
        t.batch_algorithm = s.batch_algorithm,
        t.data_loader_type = s.data_loader_type,
        t.description = s.description,
        t.queue = s.queue,
        t.max_network_kbps = s.max_network_kbps,
        t.data_event_action = s.data_event_action,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time
WHEN NOT MATCHED THEN
    INSERT (channel_id, processing_order, max_batch_size, max_batch_to_send, max_data_to_route, extract_period_millis, enabled, use_old_data_to_route, use_row_data_to_route, use_pk_data_to_route, reload_flag, file_sync_flag, contains_big_lob, batch_algorithm, data_loader_type, description, queue, max_network_kbps, data_event_action, create_time, last_update_by, last_update_time)
    VALUES (s.channel_id, s.processing_order, s.max_batch_size, s.max_batch_to_send, s.max_data_to_route, s.extract_period_millis, s.enabled, s.use_old_data_to_route, s.use_row_data_to_route, s.use_pk_data_to_route, s.reload_flag, s.file_sync_flag, s.contains_big_lob, s.batch_algorithm, s.data_loader_type, s.description, s.queue, s.max_network_kbps, s.data_event_action, s.create_time, s.last_update_by, s.last_update_time);

MERGE INTO sym_channel t
USING (
    SELECT
        'heartbeat' AS channel_id,
        2 AS processing_order,
        100 AS max_batch_size,
        100 AS max_batch_to_send,
        10000 AS max_data_to_route,
        0 AS extract_period_millis,
        1 AS enabled,
        1 AS use_old_data_to_route,
        1 AS use_row_data_to_route,
        1 AS use_pk_data_to_route,
        0 AS reload_flag,
        0 AS file_sync_flag,
        0 AS contains_big_lob,
        'default' AS batch_algorithm,
        'default' AS data_loader_type,
        null AS description,
        'default' AS queue,
        0.000 AS max_network_kbps,
        null AS data_event_action,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time
    FROM dual
) s
ON (
    t.channel_id = s.channel_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.processing_order = s.processing_order,
        t.max_batch_size = s.max_batch_size,
        t.max_batch_to_send = s.max_batch_to_send,
        t.max_data_to_route = s.max_data_to_route,
        t.extract_period_millis = s.extract_period_millis,
        t.enabled = s.enabled,
        t.use_old_data_to_route = s.use_old_data_to_route,
        t.use_row_data_to_route = s.use_row_data_to_route,
        t.use_pk_data_to_route = s.use_pk_data_to_route,
        t.reload_flag = s.reload_flag,
        t.file_sync_flag = s.file_sync_flag,
        t.contains_big_lob = s.contains_big_lob,
        t.batch_algorithm = s.batch_algorithm,
        t.data_loader_type = s.data_loader_type,
        t.description = s.description,
        t.queue = s.queue,
        t.max_network_kbps = s.max_network_kbps,
        t.data_event_action = s.data_event_action,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time
WHEN NOT MATCHED THEN
    INSERT (channel_id, processing_order, max_batch_size, max_batch_to_send, max_data_to_route, extract_period_millis, enabled, use_old_data_to_route, use_row_data_to_route, use_pk_data_to_route, reload_flag, file_sync_flag, contains_big_lob, batch_algorithm, data_loader_type, description, queue, max_network_kbps, data_event_action, create_time, last_update_by, last_update_time)
    VALUES (s.channel_id, s.processing_order, s.max_batch_size, s.max_batch_to_send, s.max_data_to_route, s.extract_period_millis, s.enabled, s.use_old_data_to_route, s.use_row_data_to_route, s.use_pk_data_to_route, s.reload_flag, s.file_sync_flag, s.contains_big_lob, s.batch_algorithm, s.data_loader_type, s.description, s.queue, s.max_network_kbps, s.data_event_action, s.create_time, s.last_update_by, s.last_update_time);

MERGE INTO sym_channel t
USING (
    SELECT
        'journeys' AS channel_id,
        1 AS processing_order,
        100000 AS max_batch_size,
        60 AS max_batch_to_send,
        100000 AS max_data_to_route,
        0 AS extract_period_millis,
        1 AS enabled,
        1 AS use_old_data_to_route,
        1 AS use_row_data_to_route,
        1 AS use_pk_data_to_route,
        0 AS reload_flag,
        0 AS file_sync_flag,
        0 AS contains_big_lob,
        'default' AS batch_algorithm,
        'default' AS data_loader_type,
        'journeys information' AS description,
        'default' AS queue,
        0.000 AS max_network_kbps,
        null AS data_event_action,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time
    FROM dual
) s
ON (
    t.channel_id = s.channel_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.processing_order = s.processing_order,
        t.max_batch_size = s.max_batch_size,
        t.max_batch_to_send = s.max_batch_to_send,
        t.max_data_to_route = s.max_data_to_route,
        t.extract_period_millis = s.extract_period_millis,
        t.enabled = s.enabled,
        t.use_old_data_to_route = s.use_old_data_to_route,
        t.use_row_data_to_route = s.use_row_data_to_route,
        t.use_pk_data_to_route = s.use_pk_data_to_route,
        t.reload_flag = s.reload_flag,
        t.file_sync_flag = s.file_sync_flag,
        t.contains_big_lob = s.contains_big_lob,
        t.batch_algorithm = s.batch_algorithm,
        t.data_loader_type = s.data_loader_type,
        t.description = s.description,
        t.queue = s.queue,
        t.max_network_kbps = s.max_network_kbps,
        t.data_event_action = s.data_event_action,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time
WHEN NOT MATCHED THEN
    INSERT (channel_id, processing_order, max_batch_size, max_batch_to_send, max_data_to_route, extract_period_millis, enabled, use_old_data_to_route, use_row_data_to_route, use_pk_data_to_route, reload_flag, file_sync_flag, contains_big_lob, batch_algorithm, data_loader_type, description, queue, max_network_kbps, data_event_action, create_time, last_update_by, last_update_time)
    VALUES (s.channel_id, s.processing_order, s.max_batch_size, s.max_batch_to_send, s.max_data_to_route, s.extract_period_millis, s.enabled, s.use_old_data_to_route, s.use_row_data_to_route, s.use_pk_data_to_route, s.reload_flag, s.file_sync_flag, s.contains_big_lob, s.batch_algorithm, s.data_loader_type, s.description, s.queue, s.max_network_kbps, s.data_event_action, s.create_time, s.last_update_by, s.last_update_time);

MERGE INTO sym_channel t
USING (
    SELECT
        'monitor' AS channel_id,
        2 AS processing_order,
        100 AS max_batch_size,
        100 AS max_batch_to_send,
        500000 AS max_data_to_route,
        0 AS extract_period_millis,
        1 AS enabled,
        1 AS use_old_data_to_route,
        1 AS use_row_data_to_route,
        1 AS use_pk_data_to_route,
        0 AS reload_flag,
        0 AS file_sync_flag,
        1 AS contains_big_lob,
        'default' AS batch_algorithm,
        'default' AS data_loader_type,
        null AS description,
        'default' AS queue,
        0.000 AS max_network_kbps,
        null AS data_event_action,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time
    FROM dual
) s
ON (
    t.channel_id = s.channel_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.processing_order = s.processing_order,
        t.max_batch_size = s.max_batch_size,
        t.max_batch_to_send = s.max_batch_to_send,
        t.max_data_to_route = s.max_data_to_route,
        t.extract_period_millis = s.extract_period_millis,
        t.enabled = s.enabled,
        t.use_old_data_to_route = s.use_old_data_to_route,
        t.use_row_data_to_route = s.use_row_data_to_route,
        t.use_pk_data_to_route = s.use_pk_data_to_route,
        t.reload_flag = s.reload_flag,
        t.file_sync_flag = s.file_sync_flag,
        t.contains_big_lob = s.contains_big_lob,
        t.batch_algorithm = s.batch_algorithm,
        t.data_loader_type = s.data_loader_type,
        t.description = s.description,
        t.queue = s.queue,
        t.max_network_kbps = s.max_network_kbps,
        t.data_event_action = s.data_event_action,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time
WHEN NOT MATCHED THEN
    INSERT (channel_id, processing_order, max_batch_size, max_batch_to_send, max_data_to_route, extract_period_millis, enabled, use_old_data_to_route, use_row_data_to_route, use_pk_data_to_route, reload_flag, file_sync_flag, contains_big_lob, batch_algorithm, data_loader_type, description, queue, max_network_kbps, data_event_action, create_time, last_update_by, last_update_time)
    VALUES (s.channel_id, s.processing_order, s.max_batch_size, s.max_batch_to_send, s.max_data_to_route, s.extract_period_millis, s.enabled, s.use_old_data_to_route, s.use_row_data_to_route, s.use_pk_data_to_route, s.reload_flag, s.file_sync_flag, s.contains_big_lob, s.batch_algorithm, s.data_loader_type, s.description, s.queue, s.max_network_kbps, s.data_event_action, s.create_time, s.last_update_by, s.last_update_time);

MERGE INTO sym_channel t
USING (
    SELECT
        'obe' AS channel_id,
        1 AS processing_order,
        100000 AS max_batch_size,
        60 AS max_batch_to_send,
        100000 AS max_data_to_route,
        0 AS extract_period_millis,
        1 AS enabled,
        1 AS use_old_data_to_route,
        1 AS use_row_data_to_route,
        1 AS use_pk_data_to_route,
        0 AS reload_flag,
        0 AS file_sync_flag,
        0 AS contains_big_lob,
        'default' AS batch_algorithm,
        'default' AS data_loader_type,
        'obe information' AS description,
        'default' AS queue,
        0.000 AS max_network_kbps,
        null AS data_event_action,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time
    FROM dual
) s
ON (
    t.channel_id = s.channel_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.processing_order = s.processing_order,
        t.max_batch_size = s.max_batch_size,
        t.max_batch_to_send = s.max_batch_to_send,
        t.max_data_to_route = s.max_data_to_route,
        t.extract_period_millis = s.extract_period_millis,
        t.enabled = s.enabled,
        t.use_old_data_to_route = s.use_old_data_to_route,
        t.use_row_data_to_route = s.use_row_data_to_route,
        t.use_pk_data_to_route = s.use_pk_data_to_route,
        t.reload_flag = s.reload_flag,
        t.file_sync_flag = s.file_sync_flag,
        t.contains_big_lob = s.contains_big_lob,
        t.batch_algorithm = s.batch_algorithm,
        t.data_loader_type = s.data_loader_type,
        t.description = s.description,
        t.queue = s.queue,
        t.max_network_kbps = s.max_network_kbps,
        t.data_event_action = s.data_event_action,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time
WHEN NOT MATCHED THEN
    INSERT (channel_id, processing_order, max_batch_size, max_batch_to_send, max_data_to_route, extract_period_millis, enabled, use_old_data_to_route, use_row_data_to_route, use_pk_data_to_route, reload_flag, file_sync_flag, contains_big_lob, batch_algorithm, data_loader_type, description, queue, max_network_kbps, data_event_action, create_time, last_update_by, last_update_time)
    VALUES (s.channel_id, s.processing_order, s.max_batch_size, s.max_batch_to_send, s.max_data_to_route, s.extract_period_millis, s.enabled, s.use_old_data_to_route, s.use_row_data_to_route, s.use_pk_data_to_route, s.reload_flag, s.file_sync_flag, s.contains_big_lob, s.batch_algorithm, s.data_loader_type, s.description, s.queue, s.max_network_kbps, s.data_event_action, s.create_time, s.last_update_by, s.last_update_time);

MERGE INTO sym_channel t
USING (
    SELECT
        'parameters' AS channel_id,
        1 AS processing_order,
        100000 AS max_batch_size,
        60 AS max_batch_to_send,
        100000 AS max_data_to_route,
        0 AS extract_period_millis,
        1 AS enabled,
        1 AS use_old_data_to_route,
        1 AS use_row_data_to_route,
        1 AS use_pk_data_to_route,
        0 AS reload_flag,
        0 AS file_sync_flag,
        0 AS contains_big_lob,
        'default' AS batch_algorithm,
        'default' AS data_loader_type,
        'lane parameters' AS description,
        'default' AS queue,
        0.000 AS max_network_kbps,
        null AS data_event_action,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time
    FROM dual
) s
ON (
    t.channel_id = s.channel_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.processing_order = s.processing_order,
        t.max_batch_size = s.max_batch_size,
        t.max_batch_to_send = s.max_batch_to_send,
        t.max_data_to_route = s.max_data_to_route,
        t.extract_period_millis = s.extract_period_millis,
        t.enabled = s.enabled,
        t.use_old_data_to_route = s.use_old_data_to_route,
        t.use_row_data_to_route = s.use_row_data_to_route,
        t.use_pk_data_to_route = s.use_pk_data_to_route,
        t.reload_flag = s.reload_flag,
        t.file_sync_flag = s.file_sync_flag,
        t.contains_big_lob = s.contains_big_lob,
        t.batch_algorithm = s.batch_algorithm,
        t.data_loader_type = s.data_loader_type,
        t.description = s.description,
        t.queue = s.queue,
        t.max_network_kbps = s.max_network_kbps,
        t.data_event_action = s.data_event_action,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time
WHEN NOT MATCHED THEN
    INSERT (channel_id, processing_order, max_batch_size, max_batch_to_send, max_data_to_route, extract_period_millis, enabled, use_old_data_to_route, use_row_data_to_route, use_pk_data_to_route, reload_flag, file_sync_flag, contains_big_lob, batch_algorithm, data_loader_type, description, queue, max_network_kbps, data_event_action, create_time, last_update_by, last_update_time)
    VALUES (s.channel_id, s.processing_order, s.max_batch_size, s.max_batch_to_send, s.max_data_to_route, s.extract_period_millis, s.enabled, s.use_old_data_to_route, s.use_row_data_to_route, s.use_pk_data_to_route, s.reload_flag, s.file_sync_flag, s.contains_big_lob, s.batch_algorithm, s.data_loader_type, s.description, s.queue, s.max_network_kbps, s.data_event_action, s.create_time, s.last_update_by, s.last_update_time);

MERGE INTO sym_channel t
USING (
    SELECT
        'photos' AS channel_id,
        1 AS processing_order,
        10 AS max_batch_size,
        10 AS max_batch_to_send,
        50 AS max_data_to_route,
        0 AS extract_period_millis,
        1 AS enabled,
        0 AS use_old_data_to_route,
        1 AS use_row_data_to_route,
        1 AS use_pk_data_to_route,
        0 AS reload_flag,
        0 AS file_sync_flag,
        1 AS contains_big_lob,
        'nontransactional' AS batch_algorithm,
        'default' AS data_loader_type,
        'photos' AS description,
        'default' AS queue,
        0.000 AS max_network_kbps,
        null AS data_event_action,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time
    FROM dual
) s
ON (
    t.channel_id = s.channel_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.processing_order = s.processing_order,
        t.max_batch_size = s.max_batch_size,
        t.max_batch_to_send = s.max_batch_to_send,
        t.max_data_to_route = s.max_data_to_route,
        t.extract_period_millis = s.extract_period_millis,
        t.enabled = s.enabled,
        t.use_old_data_to_route = s.use_old_data_to_route,
        t.use_row_data_to_route = s.use_row_data_to_route,
        t.use_pk_data_to_route = s.use_pk_data_to_route,
        t.reload_flag = s.reload_flag,
        t.file_sync_flag = s.file_sync_flag,
        t.contains_big_lob = s.contains_big_lob,
        t.batch_algorithm = s.batch_algorithm,
        t.data_loader_type = s.data_loader_type,
        t.description = s.description,
        t.queue = s.queue,
        t.max_network_kbps = s.max_network_kbps,
        t.data_event_action = s.data_event_action,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time
WHEN NOT MATCHED THEN
    INSERT (channel_id, processing_order, max_batch_size, max_batch_to_send, max_data_to_route, extract_period_millis, enabled, use_old_data_to_route, use_row_data_to_route, use_pk_data_to_route, reload_flag, file_sync_flag, contains_big_lob, batch_algorithm, data_loader_type, description, queue, max_network_kbps, data_event_action, create_time, last_update_by, last_update_time)
    VALUES (s.channel_id, s.processing_order, s.max_batch_size, s.max_batch_to_send, s.max_data_to_route, s.extract_period_millis, s.enabled, s.use_old_data_to_route, s.use_row_data_to_route, s.use_pk_data_to_route, s.reload_flag, s.file_sync_flag, s.contains_big_lob, s.batch_algorithm, s.data_loader_type, s.description, s.queue, s.max_network_kbps, s.data_event_action, s.create_time, s.last_update_by, s.last_update_time);

MERGE INTO sym_channel t
USING (
    SELECT
        'plates' AS channel_id,
        1 AS processing_order,
        100 AS max_batch_size,
        1000 AS max_batch_to_send,
        100000 AS max_data_to_route,
        0 AS extract_period_millis,
        1 AS enabled,
        1 AS use_old_data_to_route,
        1 AS use_row_data_to_route,
        1 AS use_pk_data_to_route,
        0 AS reload_flag,
        0 AS file_sync_flag,
        0 AS contains_big_lob,
        'default' AS batch_algorithm,
        'default' AS data_loader_type,
        'blacklisted plates' AS description,
        'default' AS queue,
        0.000 AS max_network_kbps,
        null AS data_event_action,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time
    FROM dual
) s
ON (
    t.channel_id = s.channel_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.processing_order = s.processing_order,
        t.max_batch_size = s.max_batch_size,
        t.max_batch_to_send = s.max_batch_to_send,
        t.max_data_to_route = s.max_data_to_route,
        t.extract_period_millis = s.extract_period_millis,
        t.enabled = s.enabled,
        t.use_old_data_to_route = s.use_old_data_to_route,
        t.use_row_data_to_route = s.use_row_data_to_route,
        t.use_pk_data_to_route = s.use_pk_data_to_route,
        t.reload_flag = s.reload_flag,
        t.file_sync_flag = s.file_sync_flag,
        t.contains_big_lob = s.contains_big_lob,
        t.batch_algorithm = s.batch_algorithm,
        t.data_loader_type = s.data_loader_type,
        t.description = s.description,
        t.queue = s.queue,
        t.max_network_kbps = s.max_network_kbps,
        t.data_event_action = s.data_event_action,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time
WHEN NOT MATCHED THEN
    INSERT (channel_id, processing_order, max_batch_size, max_batch_to_send, max_data_to_route, extract_period_millis, enabled, use_old_data_to_route, use_row_data_to_route, use_pk_data_to_route, reload_flag, file_sync_flag, contains_big_lob, batch_algorithm, data_loader_type, description, queue, max_network_kbps, data_event_action, create_time, last_update_by, last_update_time)
    VALUES (s.channel_id, s.processing_order, s.max_batch_size, s.max_batch_to_send, s.max_data_to_route, s.extract_period_millis, s.enabled, s.use_old_data_to_route, s.use_row_data_to_route, s.use_pk_data_to_route, s.reload_flag, s.file_sync_flag, s.contains_big_lob, s.batch_algorithm, s.data_loader_type, s.description, s.queue, s.max_network_kbps, s.data_event_action, s.create_time, s.last_update_by, s.last_update_time);

MERGE INTO sym_channel t
USING (
    SELECT
        'reload' AS channel_id,
        1 AS processing_order,
        10000 AS max_batch_size,
        1 AS max_batch_to_send,
        10000 AS max_data_to_route,
        0 AS extract_period_millis,
        1 AS enabled,
        1 AS use_old_data_to_route,
        1 AS use_row_data_to_route,
        1 AS use_pk_data_to_route,
        1 AS reload_flag,
        0 AS file_sync_flag,
        0 AS contains_big_lob,
        'default' AS batch_algorithm,
        'default' AS data_loader_type,
        null AS description,
        'default' AS queue,
        0.000 AS max_network_kbps,
        null AS data_event_action,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time
    FROM dual
) s
ON (
    t.channel_id = s.channel_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.processing_order = s.processing_order,
        t.max_batch_size = s.max_batch_size,
        t.max_batch_to_send = s.max_batch_to_send,
        t.max_data_to_route = s.max_data_to_route,
        t.extract_period_millis = s.extract_period_millis,
        t.enabled = s.enabled,
        t.use_old_data_to_route = s.use_old_data_to_route,
        t.use_row_data_to_route = s.use_row_data_to_route,
        t.use_pk_data_to_route = s.use_pk_data_to_route,
        t.reload_flag = s.reload_flag,
        t.file_sync_flag = s.file_sync_flag,
        t.contains_big_lob = s.contains_big_lob,
        t.batch_algorithm = s.batch_algorithm,
        t.data_loader_type = s.data_loader_type,
        t.description = s.description,
        t.queue = s.queue,
        t.max_network_kbps = s.max_network_kbps,
        t.data_event_action = s.data_event_action,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time
WHEN NOT MATCHED THEN
    INSERT (channel_id, processing_order, max_batch_size, max_batch_to_send, max_data_to_route, extract_period_millis, enabled, use_old_data_to_route, use_row_data_to_route, use_pk_data_to_route, reload_flag, file_sync_flag, contains_big_lob, batch_algorithm, data_loader_type, description, queue, max_network_kbps, data_event_action, create_time, last_update_by, last_update_time)
    VALUES (s.channel_id, s.processing_order, s.max_batch_size, s.max_batch_to_send, s.max_data_to_route, s.extract_period_millis, s.enabled, s.use_old_data_to_route, s.use_row_data_to_route, s.use_pk_data_to_route, s.reload_flag, s.file_sync_flag, s.contains_big_lob, s.batch_algorithm, s.data_loader_type, s.description, s.queue, s.max_network_kbps, s.data_event_action, s.create_time, s.last_update_by, s.last_update_time);

MERGE INTO sym_channel t
USING (
    SELECT
        'reports' AS channel_id,
        1 AS processing_order,
        500 AS max_batch_size,
        500 AS max_batch_to_send,
        5000 AS max_data_to_route,
        0 AS extract_period_millis,
        1 AS enabled,
        1 AS use_old_data_to_route,
        1 AS use_row_data_to_route,
        1 AS use_pk_data_to_route,
        0 AS reload_flag,
        0 AS file_sync_flag,
        0 AS contains_big_lob,
        'nontransactional' AS batch_algorithm,
        'default' AS data_loader_type,
        'fiscal reports data from lane' AS description,
        'default' AS queue,
        0.000 AS max_network_kbps,
        null AS data_event_action,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time
    FROM dual
) s
ON (
    t.channel_id = s.channel_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.processing_order = s.processing_order,
        t.max_batch_size = s.max_batch_size,
        t.max_batch_to_send = s.max_batch_to_send,
        t.max_data_to_route = s.max_data_to_route,
        t.extract_period_millis = s.extract_period_millis,
        t.enabled = s.enabled,
        t.use_old_data_to_route = s.use_old_data_to_route,
        t.use_row_data_to_route = s.use_row_data_to_route,
        t.use_pk_data_to_route = s.use_pk_data_to_route,
        t.reload_flag = s.reload_flag,
        t.file_sync_flag = s.file_sync_flag,
        t.contains_big_lob = s.contains_big_lob,
        t.batch_algorithm = s.batch_algorithm,
        t.data_loader_type = s.data_loader_type,
        t.description = s.description,
        t.queue = s.queue,
        t.max_network_kbps = s.max_network_kbps,
        t.data_event_action = s.data_event_action,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time
WHEN NOT MATCHED THEN
    INSERT (channel_id, processing_order, max_batch_size, max_batch_to_send, max_data_to_route, extract_period_millis, enabled, use_old_data_to_route, use_row_data_to_route, use_pk_data_to_route, reload_flag, file_sync_flag, contains_big_lob, batch_algorithm, data_loader_type, description, queue, max_network_kbps, data_event_action, create_time, last_update_by, last_update_time)
    VALUES (s.channel_id, s.processing_order, s.max_batch_size, s.max_batch_to_send, s.max_data_to_route, s.extract_period_millis, s.enabled, s.use_old_data_to_route, s.use_row_data_to_route, s.use_pk_data_to_route, s.reload_flag, s.file_sync_flag, s.contains_big_lob, s.batch_algorithm, s.data_loader_type, s.description, s.queue, s.max_network_kbps, s.data_event_action, s.create_time, s.last_update_by, s.last_update_time);

MERGE INTO sym_channel t
USING (
    SELECT
        'roaming_lists' AS channel_id,
        1 AS processing_order,
        2000000 AS max_batch_size,
        20 AS max_batch_to_send,
        2000000 AS max_data_to_route,
        0 AS extract_period_millis,
        1 AS enabled,
        0 AS use_old_data_to_route,
        0 AS use_row_data_to_route,
        1 AS use_pk_data_to_route,
        0 AS reload_flag,
        0 AS file_sync_flag,
        0 AS contains_big_lob,
        'default' AS batch_algorithm,
        'default' AS data_loader_type,
        'roaming lists from L3' AS description,
        'default' AS queue,
        0.000 AS max_network_kbps,
        null AS data_event_action,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time
    FROM dual
) s
ON (
    t.channel_id = s.channel_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.processing_order = s.processing_order,
        t.max_batch_size = s.max_batch_size,
        t.max_batch_to_send = s.max_batch_to_send,
        t.max_data_to_route = s.max_data_to_route,
        t.extract_period_millis = s.extract_period_millis,
        t.enabled = s.enabled,
        t.use_old_data_to_route = s.use_old_data_to_route,
        t.use_row_data_to_route = s.use_row_data_to_route,
        t.use_pk_data_to_route = s.use_pk_data_to_route,
        t.reload_flag = s.reload_flag,
        t.file_sync_flag = s.file_sync_flag,
        t.contains_big_lob = s.contains_big_lob,
        t.batch_algorithm = s.batch_algorithm,
        t.data_loader_type = s.data_loader_type,
        t.description = s.description,
        t.queue = s.queue,
        t.max_network_kbps = s.max_network_kbps,
        t.data_event_action = s.data_event_action,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time
WHEN NOT MATCHED THEN
    INSERT (channel_id, processing_order, max_batch_size, max_batch_to_send, max_data_to_route, extract_period_millis, enabled, use_old_data_to_route, use_row_data_to_route, use_pk_data_to_route, reload_flag, file_sync_flag, contains_big_lob, batch_algorithm, data_loader_type, description, queue, max_network_kbps, data_event_action, create_time, last_update_by, last_update_time)
    VALUES (s.channel_id, s.processing_order, s.max_batch_size, s.max_batch_to_send, s.max_data_to_route, s.extract_period_millis, s.enabled, s.use_old_data_to_route, s.use_row_data_to_route, s.use_pk_data_to_route, s.reload_flag, s.file_sync_flag, s.contains_big_lob, s.batch_algorithm, s.data_loader_type, s.description, s.queue, s.max_network_kbps, s.data_event_action, s.create_time, s.last_update_by, s.last_update_time);

MERGE INTO sym_channel t
USING (
    SELECT
        'roaming_trans' AS channel_id,
        1 AS processing_order,
        50 AS max_batch_size,
        500 AS max_batch_to_send,
        10000 AS max_data_to_route,
        0 AS extract_period_millis,
        1 AS enabled,
        1 AS use_old_data_to_route,
        1 AS use_row_data_to_route,
        1 AS use_pk_data_to_route,
        0 AS reload_flag,
        0 AS file_sync_flag,
        0 AS contains_big_lob,
        'default' AS batch_algorithm,
        'default' AS data_loader_type,
        'roaming transactional data from lane' AS description,
        'default' AS queue,
        0.000 AS max_network_kbps,
        null AS data_event_action,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time
    FROM dual
) s
ON (
    t.channel_id = s.channel_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.processing_order = s.processing_order,
        t.max_batch_size = s.max_batch_size,
        t.max_batch_to_send = s.max_batch_to_send,
        t.max_data_to_route = s.max_data_to_route,
        t.extract_period_millis = s.extract_period_millis,
        t.enabled = s.enabled,
        t.use_old_data_to_route = s.use_old_data_to_route,
        t.use_row_data_to_route = s.use_row_data_to_route,
        t.use_pk_data_to_route = s.use_pk_data_to_route,
        t.reload_flag = s.reload_flag,
        t.file_sync_flag = s.file_sync_flag,
        t.contains_big_lob = s.contains_big_lob,
        t.batch_algorithm = s.batch_algorithm,
        t.data_loader_type = s.data_loader_type,
        t.description = s.description,
        t.queue = s.queue,
        t.max_network_kbps = s.max_network_kbps,
        t.data_event_action = s.data_event_action,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time
WHEN NOT MATCHED THEN
    INSERT (channel_id, processing_order, max_batch_size, max_batch_to_send, max_data_to_route, extract_period_millis, enabled, use_old_data_to_route, use_row_data_to_route, use_pk_data_to_route, reload_flag, file_sync_flag, contains_big_lob, batch_algorithm, data_loader_type, description, queue, max_network_kbps, data_event_action, create_time, last_update_by, last_update_time)
    VALUES (s.channel_id, s.processing_order, s.max_batch_size, s.max_batch_to_send, s.max_data_to_route, s.extract_period_millis, s.enabled, s.use_old_data_to_route, s.use_row_data_to_route, s.use_pk_data_to_route, s.reload_flag, s.file_sync_flag, s.contains_big_lob, s.batch_algorithm, s.data_loader_type, s.description, s.queue, s.max_network_kbps, s.data_event_action, s.create_time, s.last_update_by, s.last_update_time);

MERGE INTO sym_channel t
USING (
    SELECT
        'staff' AS channel_id,
        1 AS processing_order,
        100000 AS max_batch_size,
        60 AS max_batch_to_send,
        100000 AS max_data_to_route,
        0 AS extract_period_millis,
        1 AS enabled,
        1 AS use_old_data_to_route,
        1 AS use_row_data_to_route,
        1 AS use_pk_data_to_route,
        0 AS reload_flag,
        0 AS file_sync_flag,
        0 AS contains_big_lob,
        'default' AS batch_algorithm,
        'default' AS data_loader_type,
        'staff data from level2' AS description,
        'default' AS queue,
        0.000 AS max_network_kbps,
        null AS data_event_action,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time
    FROM dual
) s
ON (
    t.channel_id = s.channel_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.processing_order = s.processing_order,
        t.max_batch_size = s.max_batch_size,
        t.max_batch_to_send = s.max_batch_to_send,
        t.max_data_to_route = s.max_data_to_route,
        t.extract_period_millis = s.extract_period_millis,
        t.enabled = s.enabled,
        t.use_old_data_to_route = s.use_old_data_to_route,
        t.use_row_data_to_route = s.use_row_data_to_route,
        t.use_pk_data_to_route = s.use_pk_data_to_route,
        t.reload_flag = s.reload_flag,
        t.file_sync_flag = s.file_sync_flag,
        t.contains_big_lob = s.contains_big_lob,
        t.batch_algorithm = s.batch_algorithm,
        t.data_loader_type = s.data_loader_type,
        t.description = s.description,
        t.queue = s.queue,
        t.max_network_kbps = s.max_network_kbps,
        t.data_event_action = s.data_event_action,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time
WHEN NOT MATCHED THEN
    INSERT (channel_id, processing_order, max_batch_size, max_batch_to_send, max_data_to_route, extract_period_millis, enabled, use_old_data_to_route, use_row_data_to_route, use_pk_data_to_route, reload_flag, file_sync_flag, contains_big_lob, batch_algorithm, data_loader_type, description, queue, max_network_kbps, data_event_action, create_time, last_update_by, last_update_time)
    VALUES (s.channel_id, s.processing_order, s.max_batch_size, s.max_batch_to_send, s.max_data_to_route, s.extract_period_millis, s.enabled, s.use_old_data_to_route, s.use_row_data_to_route, s.use_pk_data_to_route, s.reload_flag, s.file_sync_flag, s.contains_big_lob, s.batch_algorithm, s.data_loader_type, s.description, s.queue, s.max_network_kbps, s.data_event_action, s.create_time, s.last_update_by, s.last_update_time);

MERGE INTO sym_channel t
USING (
    SELECT
        'tariffs' AS channel_id,
        1 AS processing_order,
        10000 AS max_batch_size,
        60 AS max_batch_to_send,
        100000 AS max_data_to_route,
        0 AS extract_period_millis,
        1 AS enabled,
        1 AS use_old_data_to_route,
        1 AS use_row_data_to_route,
        1 AS use_pk_data_to_route,
        0 AS reload_flag,
        0 AS file_sync_flag,
        0 AS contains_big_lob,
        'default' AS batch_algorithm,
        'default' AS data_loader_type,
        'tariffs data from level2' AS description,
        'default' AS queue,
        0.000 AS max_network_kbps,
        null AS data_event_action,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time
    FROM dual
) s
ON (
    t.channel_id = s.channel_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.processing_order = s.processing_order,
        t.max_batch_size = s.max_batch_size,
        t.max_batch_to_send = s.max_batch_to_send,
        t.max_data_to_route = s.max_data_to_route,
        t.extract_period_millis = s.extract_period_millis,
        t.enabled = s.enabled,
        t.use_old_data_to_route = s.use_old_data_to_route,
        t.use_row_data_to_route = s.use_row_data_to_route,
        t.use_pk_data_to_route = s.use_pk_data_to_route,
        t.reload_flag = s.reload_flag,
        t.file_sync_flag = s.file_sync_flag,
        t.contains_big_lob = s.contains_big_lob,
        t.batch_algorithm = s.batch_algorithm,
        t.data_loader_type = s.data_loader_type,
        t.description = s.description,
        t.queue = s.queue,
        t.max_network_kbps = s.max_network_kbps,
        t.data_event_action = s.data_event_action,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time
WHEN NOT MATCHED THEN
    INSERT (channel_id, processing_order, max_batch_size, max_batch_to_send, max_data_to_route, extract_period_millis, enabled, use_old_data_to_route, use_row_data_to_route, use_pk_data_to_route, reload_flag, file_sync_flag, contains_big_lob, batch_algorithm, data_loader_type, description, queue, max_network_kbps, data_event_action, create_time, last_update_by, last_update_time)
    VALUES (s.channel_id, s.processing_order, s.max_batch_size, s.max_batch_to_send, s.max_data_to_route, s.extract_period_millis, s.enabled, s.use_old_data_to_route, s.use_row_data_to_route, s.use_pk_data_to_route, s.reload_flag, s.file_sync_flag, s.contains_big_lob, s.batch_algorithm, s.data_loader_type, s.description, s.queue, s.max_network_kbps, s.data_event_action, s.create_time, s.last_update_by, s.last_update_time);

MERGE INTO sym_channel t
USING (
    SELECT
        'titles' AS channel_id,
        1 AS processing_order,
        5000 AS max_batch_size,
        20 AS max_batch_to_send,
        100000 AS max_data_to_route,
        0 AS extract_period_millis,
        1 AS enabled,
        1 AS use_old_data_to_route,
        1 AS use_row_data_to_route,
        1 AS use_pk_data_to_route,
        0 AS reload_flag,
        0 AS file_sync_flag,
        0 AS contains_big_lob,
        'nontransactional' AS batch_algorithm,
        'default' AS data_loader_type,
        'titles (csc and obu) data from level2' AS description,
        'default' AS queue,
        0.000 AS max_network_kbps,
        null AS data_event_action,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time
    FROM dual
) s
ON (
    t.channel_id = s.channel_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.processing_order = s.processing_order,
        t.max_batch_size = s.max_batch_size,
        t.max_batch_to_send = s.max_batch_to_send,
        t.max_data_to_route = s.max_data_to_route,
        t.extract_period_millis = s.extract_period_millis,
        t.enabled = s.enabled,
        t.use_old_data_to_route = s.use_old_data_to_route,
        t.use_row_data_to_route = s.use_row_data_to_route,
        t.use_pk_data_to_route = s.use_pk_data_to_route,
        t.reload_flag = s.reload_flag,
        t.file_sync_flag = s.file_sync_flag,
        t.contains_big_lob = s.contains_big_lob,
        t.batch_algorithm = s.batch_algorithm,
        t.data_loader_type = s.data_loader_type,
        t.description = s.description,
        t.queue = s.queue,
        t.max_network_kbps = s.max_network_kbps,
        t.data_event_action = s.data_event_action,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time
WHEN NOT MATCHED THEN
    INSERT (channel_id, processing_order, max_batch_size, max_batch_to_send, max_data_to_route, extract_period_millis, enabled, use_old_data_to_route, use_row_data_to_route, use_pk_data_to_route, reload_flag, file_sync_flag, contains_big_lob, batch_algorithm, data_loader_type, description, queue, max_network_kbps, data_event_action, create_time, last_update_by, last_update_time)
    VALUES (s.channel_id, s.processing_order, s.max_batch_size, s.max_batch_to_send, s.max_data_to_route, s.extract_period_millis, s.enabled, s.use_old_data_to_route, s.use_row_data_to_route, s.use_pk_data_to_route, s.reload_flag, s.file_sync_flag, s.contains_big_lob, s.batch_algorithm, s.data_loader_type, s.description, s.queue, s.max_network_kbps, s.data_event_action, s.create_time, s.last_update_by, s.last_update_time);

MERGE INTO sym_channel t
USING (
    SELECT
        'transactions' AS channel_id,
        1 AS processing_order,
        100 AS max_batch_size,
        500 AS max_batch_to_send,
        20000 AS max_data_to_route,
        0 AS extract_period_millis,
        1 AS enabled,
        1 AS use_old_data_to_route,
        1 AS use_row_data_to_route,
        1 AS use_pk_data_to_route,
        0 AS reload_flag,
        0 AS file_sync_flag,
        0 AS contains_big_lob,
        'default' AS batch_algorithm,
        'default' AS data_loader_type,
        'transactional data from lane' AS description,
        'default' AS queue,
        0.000 AS max_network_kbps,
        null AS data_event_action,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time
    FROM dual
) s
ON (
    t.channel_id = s.channel_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.processing_order = s.processing_order,
        t.max_batch_size = s.max_batch_size,
        t.max_batch_to_send = s.max_batch_to_send,
        t.max_data_to_route = s.max_data_to_route,
        t.extract_period_millis = s.extract_period_millis,
        t.enabled = s.enabled,
        t.use_old_data_to_route = s.use_old_data_to_route,
        t.use_row_data_to_route = s.use_row_data_to_route,
        t.use_pk_data_to_route = s.use_pk_data_to_route,
        t.reload_flag = s.reload_flag,
        t.file_sync_flag = s.file_sync_flag,
        t.contains_big_lob = s.contains_big_lob,
        t.batch_algorithm = s.batch_algorithm,
        t.data_loader_type = s.data_loader_type,
        t.description = s.description,
        t.queue = s.queue,
        t.max_network_kbps = s.max_network_kbps,
        t.data_event_action = s.data_event_action,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time
WHEN NOT MATCHED THEN
    INSERT (channel_id, processing_order, max_batch_size, max_batch_to_send, max_data_to_route, extract_period_millis, enabled, use_old_data_to_route, use_row_data_to_route, use_pk_data_to_route, reload_flag, file_sync_flag, contains_big_lob, batch_algorithm, data_loader_type, description, queue, max_network_kbps, data_event_action, create_time, last_update_by, last_update_time)
    VALUES (s.channel_id, s.processing_order, s.max_batch_size, s.max_batch_to_send, s.max_data_to_route, s.extract_period_millis, s.enabled, s.use_old_data_to_route, s.use_row_data_to_route, s.use_pk_data_to_route, s.reload_flag, s.file_sync_flag, s.contains_big_lob, s.batch_algorithm, s.data_loader_type, s.description, s.queue, s.max_network_kbps, s.data_event_action, s.create_time, s.last_update_by, s.last_update_time);

MERGE INTO sym_channel t
USING (
    SELECT
        'vehicles' AS channel_id,
        1 AS processing_order,
        100000 AS max_batch_size,
        60 AS max_batch_to_send,
        100000 AS max_data_to_route,
        0 AS extract_period_millis,
        1 AS enabled,
        1 AS use_old_data_to_route,
        1 AS use_row_data_to_route,
        1 AS use_pk_data_to_route,
        0 AS reload_flag,
        0 AS file_sync_flag,
        0 AS contains_big_lob,
        'default' AS batch_algorithm,
        'default' AS data_loader_type,
        'vehicles data from lane' AS description,
        'default' AS queue,
        0.000 AS max_network_kbps,
        null AS data_event_action,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time
    FROM dual
) s
ON (
    t.channel_id = s.channel_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.processing_order = s.processing_order,
        t.max_batch_size = s.max_batch_size,
        t.max_batch_to_send = s.max_batch_to_send,
        t.max_data_to_route = s.max_data_to_route,
        t.extract_period_millis = s.extract_period_millis,
        t.enabled = s.enabled,
        t.use_old_data_to_route = s.use_old_data_to_route,
        t.use_row_data_to_route = s.use_row_data_to_route,
        t.use_pk_data_to_route = s.use_pk_data_to_route,
        t.reload_flag = s.reload_flag,
        t.file_sync_flag = s.file_sync_flag,
        t.contains_big_lob = s.contains_big_lob,
        t.batch_algorithm = s.batch_algorithm,
        t.data_loader_type = s.data_loader_type,
        t.description = s.description,
        t.queue = s.queue,
        t.max_network_kbps = s.max_network_kbps,
        t.data_event_action = s.data_event_action,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time
WHEN NOT MATCHED THEN
    INSERT (channel_id, processing_order, max_batch_size, max_batch_to_send, max_data_to_route, extract_period_millis, enabled, use_old_data_to_route, use_row_data_to_route, use_pk_data_to_route, reload_flag, file_sync_flag, contains_big_lob, batch_algorithm, data_loader_type, description, queue, max_network_kbps, data_event_action, create_time, last_update_by, last_update_time)
    VALUES (s.channel_id, s.processing_order, s.max_batch_size, s.max_batch_to_send, s.max_data_to_route, s.extract_period_millis, s.enabled, s.use_old_data_to_route, s.use_row_data_to_route, s.use_pk_data_to_route, s.reload_flag, s.file_sync_flag, s.contains_big_lob, s.batch_algorithm, s.data_loader_type, s.description, s.queue, s.max_network_kbps, s.data_event_action, s.create_time, s.last_update_by, s.last_update_time);

MERGE INTO sym_trigger t
USING (
    SELECT
        'ETS_providers' AS trigger_id,
        null AS source_catalog_name,
        null AS source_schema_name,
        'ETS_providers' AS source_table_name,
        'roaming_lists' AS channel_id,
        'reload' AS reload_channel_id,
        1 AS sync_on_update,
        1 AS sync_on_insert,
        1 AS sync_on_delete,
        0 AS sync_on_incoming_batch,
        null AS name_for_update_trigger,
        null AS name_for_insert_trigger,
        null AS name_for_delete_trigger,
        null AS sync_on_update_condition,
        null AS sync_on_insert_condition,
        null AS sync_on_delete_condition,
        null AS custom_before_update_text,
        null AS custom_before_insert_text,
        null AS custom_before_delete_text,
        null AS custom_on_update_text,
        null AS custom_on_insert_text,
        null AS custom_on_delete_text,
        null AS external_select,
        null AS tx_id_expression,
        null AS channel_expression,
        null AS excluded_column_names,
        null AS included_column_names,
        null AS sync_key_names,
        0 AS use_stream_lobs,
        0 AS use_capture_lobs,
        1 AS use_capture_old_data,
        0 AS use_handle_key_updates,
        0 AS stream_row,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_catalog_name = s.source_catalog_name,
        t.source_schema_name = s.source_schema_name,
        t.source_table_name = s.source_table_name,
        t.channel_id = s.channel_id,
        t.reload_channel_id = s.reload_channel_id,
        t.sync_on_update = s.sync_on_update,
        t.sync_on_insert = s.sync_on_insert,
        t.sync_on_delete = s.sync_on_delete,
        t.sync_on_incoming_batch = s.sync_on_incoming_batch,
        t.name_for_update_trigger = s.name_for_update_trigger,
        t.name_for_insert_trigger = s.name_for_insert_trigger,
        t.name_for_delete_trigger = s.name_for_delete_trigger,
        t.sync_on_update_condition = s.sync_on_update_condition,
        t.sync_on_insert_condition = s.sync_on_insert_condition,
        t.sync_on_delete_condition = s.sync_on_delete_condition,
        t.custom_before_update_text = s.custom_before_update_text,
        t.custom_before_insert_text = s.custom_before_insert_text,
        t.custom_before_delete_text = s.custom_before_delete_text,
        t.custom_on_update_text = s.custom_on_update_text,
        t.custom_on_insert_text = s.custom_on_insert_text,
        t.custom_on_delete_text = s.custom_on_delete_text,
        t.external_select = s.external_select,
        t.tx_id_expression = s.tx_id_expression,
        t.channel_expression = s.channel_expression,
        t.excluded_column_names = s.excluded_column_names,
        t.included_column_names = s.included_column_names,
        t.sync_key_names = s.sync_key_names,
        t.use_stream_lobs = s.use_stream_lobs,
        t.use_capture_lobs = s.use_capture_lobs,
        t.use_capture_old_data = s.use_capture_old_data,
        t.use_handle_key_updates = s.use_handle_key_updates,
        t.stream_row = s.stream_row,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.source_catalog_name, s.source_schema_name, s.source_table_name, s.channel_id, s.reload_channel_id, s.sync_on_update, s.sync_on_insert, s.sync_on_delete, s.sync_on_incoming_batch, s.name_for_update_trigger, s.name_for_insert_trigger, s.name_for_delete_trigger, s.sync_on_update_condition, s.sync_on_insert_condition, s.sync_on_delete_condition, s.custom_before_update_text, s.custom_before_insert_text, s.custom_before_delete_text, s.custom_on_update_text, s.custom_on_insert_text, s.custom_on_delete_text, s.external_select, s.tx_id_expression, s.channel_expression, s.excluded_column_names, s.included_column_names, s.sync_key_names, s.use_stream_lobs, s.use_capture_lobs, s.use_capture_old_data, s.use_handle_key_updates, s.stream_row, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger t
USING (
    SELECT
        'alarms' AS trigger_id,
        null AS source_catalog_name,
        null AS source_schema_name,
        'alarms' AS source_table_name,
        'alarms' AS channel_id,
        'reload' AS reload_channel_id,
        1 AS sync_on_update,
        1 AS sync_on_insert,
        0 AS sync_on_delete,
        0 AS sync_on_incoming_batch,
        null AS name_for_update_trigger,
        null AS name_for_insert_trigger,
        null AS name_for_delete_trigger,
        null AS sync_on_update_condition,
        null AS sync_on_insert_condition,
        null AS sync_on_delete_condition,
        null AS custom_before_update_text,
        null AS custom_before_insert_text,
        null AS custom_before_delete_text,
        null AS custom_on_update_text,
        null AS custom_on_insert_text,
        null AS custom_on_delete_text,
        null AS external_select,
        null AS tx_id_expression,
        null AS channel_expression,
        null AS excluded_column_names,
        null AS included_column_names,
        null AS sync_key_names,
        0 AS use_stream_lobs,
        0 AS use_capture_lobs,
        1 AS use_capture_old_data,
        0 AS use_handle_key_updates,
        0 AS stream_row,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_catalog_name = s.source_catalog_name,
        t.source_schema_name = s.source_schema_name,
        t.source_table_name = s.source_table_name,
        t.channel_id = s.channel_id,
        t.reload_channel_id = s.reload_channel_id,
        t.sync_on_update = s.sync_on_update,
        t.sync_on_insert = s.sync_on_insert,
        t.sync_on_delete = s.sync_on_delete,
        t.sync_on_incoming_batch = s.sync_on_incoming_batch,
        t.name_for_update_trigger = s.name_for_update_trigger,
        t.name_for_insert_trigger = s.name_for_insert_trigger,
        t.name_for_delete_trigger = s.name_for_delete_trigger,
        t.sync_on_update_condition = s.sync_on_update_condition,
        t.sync_on_insert_condition = s.sync_on_insert_condition,
        t.sync_on_delete_condition = s.sync_on_delete_condition,
        t.custom_before_update_text = s.custom_before_update_text,
        t.custom_before_insert_text = s.custom_before_insert_text,
        t.custom_before_delete_text = s.custom_before_delete_text,
        t.custom_on_update_text = s.custom_on_update_text,
        t.custom_on_insert_text = s.custom_on_insert_text,
        t.custom_on_delete_text = s.custom_on_delete_text,
        t.external_select = s.external_select,
        t.tx_id_expression = s.tx_id_expression,
        t.channel_expression = s.channel_expression,
        t.excluded_column_names = s.excluded_column_names,
        t.included_column_names = s.included_column_names,
        t.sync_key_names = s.sync_key_names,
        t.use_stream_lobs = s.use_stream_lobs,
        t.use_capture_lobs = s.use_capture_lobs,
        t.use_capture_old_data = s.use_capture_old_data,
        t.use_handle_key_updates = s.use_handle_key_updates,
        t.stream_row = s.stream_row,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.source_catalog_name, s.source_schema_name, s.source_table_name, s.channel_id, s.reload_channel_id, s.sync_on_update, s.sync_on_insert, s.sync_on_delete, s.sync_on_incoming_batch, s.name_for_update_trigger, s.name_for_insert_trigger, s.name_for_delete_trigger, s.sync_on_update_condition, s.sync_on_insert_condition, s.sync_on_delete_condition, s.custom_before_update_text, s.custom_before_insert_text, s.custom_before_delete_text, s.custom_on_update_text, s.custom_on_insert_text, s.custom_on_delete_text, s.external_select, s.tx_id_expression, s.channel_expression, s.excluded_column_names, s.included_column_names, s.sync_key_names, s.use_stream_lobs, s.use_capture_lobs, s.use_capture_old_data, s.use_handle_key_updates, s.stream_row, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger t
USING (
    SELECT
        'blacklisted_plates' AS trigger_id,
        null AS source_catalog_name,
        null AS source_schema_name,
        'blacklisted_plates' AS source_table_name,
        'plates' AS channel_id,
        'reload' AS reload_channel_id,
        1 AS sync_on_update,
        1 AS sync_on_insert,
        1 AS sync_on_delete,
        1 AS sync_on_incoming_batch,
        null AS name_for_update_trigger,
        null AS name_for_insert_trigger,
        null AS name_for_delete_trigger,
        null AS sync_on_update_condition,
        null AS sync_on_insert_condition,
        null AS sync_on_delete_condition,
        null AS custom_before_update_text,
        null AS custom_before_insert_text,
        null AS custom_before_delete_text,
        null AS custom_on_update_text,
        null AS custom_on_insert_text,
        null AS custom_on_delete_text,
        null AS external_select,
        null AS tx_id_expression,
        null AS channel_expression,
        null AS excluded_column_names,
        null AS included_column_names,
        null AS sync_key_names,
        0 AS use_stream_lobs,
        0 AS use_capture_lobs,
        1 AS use_capture_old_data,
        0 AS use_handle_key_updates,
        0 AS stream_row,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_catalog_name = s.source_catalog_name,
        t.source_schema_name = s.source_schema_name,
        t.source_table_name = s.source_table_name,
        t.channel_id = s.channel_id,
        t.reload_channel_id = s.reload_channel_id,
        t.sync_on_update = s.sync_on_update,
        t.sync_on_insert = s.sync_on_insert,
        t.sync_on_delete = s.sync_on_delete,
        t.sync_on_incoming_batch = s.sync_on_incoming_batch,
        t.name_for_update_trigger = s.name_for_update_trigger,
        t.name_for_insert_trigger = s.name_for_insert_trigger,
        t.name_for_delete_trigger = s.name_for_delete_trigger,
        t.sync_on_update_condition = s.sync_on_update_condition,
        t.sync_on_insert_condition = s.sync_on_insert_condition,
        t.sync_on_delete_condition = s.sync_on_delete_condition,
        t.custom_before_update_text = s.custom_before_update_text,
        t.custom_before_insert_text = s.custom_before_insert_text,
        t.custom_before_delete_text = s.custom_before_delete_text,
        t.custom_on_update_text = s.custom_on_update_text,
        t.custom_on_insert_text = s.custom_on_insert_text,
        t.custom_on_delete_text = s.custom_on_delete_text,
        t.external_select = s.external_select,
        t.tx_id_expression = s.tx_id_expression,
        t.channel_expression = s.channel_expression,
        t.excluded_column_names = s.excluded_column_names,
        t.included_column_names = s.included_column_names,
        t.sync_key_names = s.sync_key_names,
        t.use_stream_lobs = s.use_stream_lobs,
        t.use_capture_lobs = s.use_capture_lobs,
        t.use_capture_old_data = s.use_capture_old_data,
        t.use_handle_key_updates = s.use_handle_key_updates,
        t.stream_row = s.stream_row,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.source_catalog_name, s.source_schema_name, s.source_table_name, s.channel_id, s.reload_channel_id, s.sync_on_update, s.sync_on_insert, s.sync_on_delete, s.sync_on_incoming_batch, s.name_for_update_trigger, s.name_for_insert_trigger, s.name_for_delete_trigger, s.sync_on_update_condition, s.sync_on_insert_condition, s.sync_on_delete_condition, s.custom_before_update_text, s.custom_before_insert_text, s.custom_before_delete_text, s.custom_on_update_text, s.custom_on_insert_text, s.custom_on_delete_text, s.external_select, s.tx_id_expression, s.channel_expression, s.excluded_column_names, s.included_column_names, s.sync_key_names, s.use_stream_lobs, s.use_capture_lobs, s.use_capture_old_data, s.use_handle_key_updates, s.stream_row, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger t
USING (
    SELECT
        'class_counters' AS trigger_id,
        null AS source_catalog_name,
        null AS source_schema_name,
        'class_counters' AS source_table_name,
        'counters' AS channel_id,
        'reload' AS reload_channel_id,
        1 AS sync_on_update,
        1 AS sync_on_insert,
        0 AS sync_on_delete,
        0 AS sync_on_incoming_batch,
        null AS name_for_update_trigger,
        null AS name_for_insert_trigger,
        null AS name_for_delete_trigger,
        null AS sync_on_update_condition,
        null AS sync_on_insert_condition,
        null AS sync_on_delete_condition,
        null AS custom_before_update_text,
        null AS custom_before_insert_text,
        null AS custom_before_delete_text,
        null AS custom_on_update_text,
        null AS custom_on_insert_text,
        null AS custom_on_delete_text,
        null AS external_select,
        null AS tx_id_expression,
        null AS channel_expression,
        null AS excluded_column_names,
        null AS included_column_names,
        null AS sync_key_names,
        0 AS use_stream_lobs,
        0 AS use_capture_lobs,
        1 AS use_capture_old_data,
        0 AS use_handle_key_updates,
        0 AS stream_row,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_catalog_name = s.source_catalog_name,
        t.source_schema_name = s.source_schema_name,
        t.source_table_name = s.source_table_name,
        t.channel_id = s.channel_id,
        t.reload_channel_id = s.reload_channel_id,
        t.sync_on_update = s.sync_on_update,
        t.sync_on_insert = s.sync_on_insert,
        t.sync_on_delete = s.sync_on_delete,
        t.sync_on_incoming_batch = s.sync_on_incoming_batch,
        t.name_for_update_trigger = s.name_for_update_trigger,
        t.name_for_insert_trigger = s.name_for_insert_trigger,
        t.name_for_delete_trigger = s.name_for_delete_trigger,
        t.sync_on_update_condition = s.sync_on_update_condition,
        t.sync_on_insert_condition = s.sync_on_insert_condition,
        t.sync_on_delete_condition = s.sync_on_delete_condition,
        t.custom_before_update_text = s.custom_before_update_text,
        t.custom_before_insert_text = s.custom_before_insert_text,
        t.custom_before_delete_text = s.custom_before_delete_text,
        t.custom_on_update_text = s.custom_on_update_text,
        t.custom_on_insert_text = s.custom_on_insert_text,
        t.custom_on_delete_text = s.custom_on_delete_text,
        t.external_select = s.external_select,
        t.tx_id_expression = s.tx_id_expression,
        t.channel_expression = s.channel_expression,
        t.excluded_column_names = s.excluded_column_names,
        t.included_column_names = s.included_column_names,
        t.sync_key_names = s.sync_key_names,
        t.use_stream_lobs = s.use_stream_lobs,
        t.use_capture_lobs = s.use_capture_lobs,
        t.use_capture_old_data = s.use_capture_old_data,
        t.use_handle_key_updates = s.use_handle_key_updates,
        t.stream_row = s.stream_row,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.source_catalog_name, s.source_schema_name, s.source_table_name, s.channel_id, s.reload_channel_id, s.sync_on_update, s.sync_on_insert, s.sync_on_delete, s.sync_on_incoming_batch, s.name_for_update_trigger, s.name_for_insert_trigger, s.name_for_delete_trigger, s.sync_on_update_condition, s.sync_on_insert_condition, s.sync_on_delete_condition, s.custom_before_update_text, s.custom_before_insert_text, s.custom_before_delete_text, s.custom_on_update_text, s.custom_on_insert_text, s.custom_on_delete_text, s.external_select, s.tx_id_expression, s.channel_expression, s.excluded_column_names, s.included_column_names, s.sync_key_names, s.use_stream_lobs, s.use_capture_lobs, s.use_capture_old_data, s.use_handle_key_updates, s.stream_row, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger t
USING (
    SELECT
        'documentinfo' AS trigger_id,
        null AS source_catalog_name,
        null AS source_schema_name,
        'documentinfo' AS source_table_name,
        'codes' AS channel_id,
        'reload' AS reload_channel_id,
        1 AS sync_on_update,
        1 AS sync_on_insert,
        1 AS sync_on_delete,
        1 AS sync_on_incoming_batch,
        null AS name_for_update_trigger,
        null AS name_for_insert_trigger,
        null AS name_for_delete_trigger,
        null AS sync_on_update_condition,
        null AS sync_on_insert_condition,
        null AS sync_on_delete_condition,
        null AS custom_before_update_text,
        null AS custom_before_insert_text,
        null AS custom_before_delete_text,
        null AS custom_on_update_text,
        null AS custom_on_insert_text,
        null AS custom_on_delete_text,
        null AS external_select,
        null AS tx_id_expression,
        null AS channel_expression,
        null AS excluded_column_names,
        null AS included_column_names,
        null AS sync_key_names,
        0 AS use_stream_lobs,
        0 AS use_capture_lobs,
        1 AS use_capture_old_data,
        0 AS use_handle_key_updates,
        0 AS stream_row,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_catalog_name = s.source_catalog_name,
        t.source_schema_name = s.source_schema_name,
        t.source_table_name = s.source_table_name,
        t.channel_id = s.channel_id,
        t.reload_channel_id = s.reload_channel_id,
        t.sync_on_update = s.sync_on_update,
        t.sync_on_insert = s.sync_on_insert,
        t.sync_on_delete = s.sync_on_delete,
        t.sync_on_incoming_batch = s.sync_on_incoming_batch,
        t.name_for_update_trigger = s.name_for_update_trigger,
        t.name_for_insert_trigger = s.name_for_insert_trigger,
        t.name_for_delete_trigger = s.name_for_delete_trigger,
        t.sync_on_update_condition = s.sync_on_update_condition,
        t.sync_on_insert_condition = s.sync_on_insert_condition,
        t.sync_on_delete_condition = s.sync_on_delete_condition,
        t.custom_before_update_text = s.custom_before_update_text,
        t.custom_before_insert_text = s.custom_before_insert_text,
        t.custom_before_delete_text = s.custom_before_delete_text,
        t.custom_on_update_text = s.custom_on_update_text,
        t.custom_on_insert_text = s.custom_on_insert_text,
        t.custom_on_delete_text = s.custom_on_delete_text,
        t.external_select = s.external_select,
        t.tx_id_expression = s.tx_id_expression,
        t.channel_expression = s.channel_expression,
        t.excluded_column_names = s.excluded_column_names,
        t.included_column_names = s.included_column_names,
        t.sync_key_names = s.sync_key_names,
        t.use_stream_lobs = s.use_stream_lobs,
        t.use_capture_lobs = s.use_capture_lobs,
        t.use_capture_old_data = s.use_capture_old_data,
        t.use_handle_key_updates = s.use_handle_key_updates,
        t.stream_row = s.stream_row,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.source_catalog_name, s.source_schema_name, s.source_table_name, s.channel_id, s.reload_channel_id, s.sync_on_update, s.sync_on_insert, s.sync_on_delete, s.sync_on_incoming_batch, s.name_for_update_trigger, s.name_for_insert_trigger, s.name_for_delete_trigger, s.sync_on_update_condition, s.sync_on_insert_condition, s.sync_on_delete_condition, s.custom_before_update_text, s.custom_before_insert_text, s.custom_before_delete_text, s.custom_on_update_text, s.custom_on_insert_text, s.custom_on_delete_text, s.external_select, s.tx_id_expression, s.channel_expression, s.excluded_column_names, s.included_column_names, s.sync_key_names, s.use_stream_lobs, s.use_capture_lobs, s.use_capture_old_data, s.use_handle_key_updates, s.stream_row, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger t
USING (
    SELECT
        'emergency_passages' AS trigger_id,
        null AS source_catalog_name,
        null AS source_schema_name,
        'emergency_passages' AS source_table_name,
        'reports' AS channel_id,
        'reload' AS reload_channel_id,
        1 AS sync_on_update,
        1 AS sync_on_insert,
        0 AS sync_on_delete,
        0 AS sync_on_incoming_batch,
        null AS name_for_update_trigger,
        null AS name_for_insert_trigger,
        null AS name_for_delete_trigger,
        null AS sync_on_update_condition,
        null AS sync_on_insert_condition,
        null AS sync_on_delete_condition,
        null AS custom_before_update_text,
        null AS custom_before_insert_text,
        null AS custom_before_delete_text,
        null AS custom_on_update_text,
        null AS custom_on_insert_text,
        null AS custom_on_delete_text,
        null AS external_select,
        null AS tx_id_expression,
        null AS channel_expression,
        null AS excluded_column_names,
        null AS included_column_names,
        null AS sync_key_names,
        0 AS use_stream_lobs,
        0 AS use_capture_lobs,
        1 AS use_capture_old_data,
        0 AS use_handle_key_updates,
        0 AS stream_row,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_catalog_name = s.source_catalog_name,
        t.source_schema_name = s.source_schema_name,
        t.source_table_name = s.source_table_name,
        t.channel_id = s.channel_id,
        t.reload_channel_id = s.reload_channel_id,
        t.sync_on_update = s.sync_on_update,
        t.sync_on_insert = s.sync_on_insert,
        t.sync_on_delete = s.sync_on_delete,
        t.sync_on_incoming_batch = s.sync_on_incoming_batch,
        t.name_for_update_trigger = s.name_for_update_trigger,
        t.name_for_insert_trigger = s.name_for_insert_trigger,
        t.name_for_delete_trigger = s.name_for_delete_trigger,
        t.sync_on_update_condition = s.sync_on_update_condition,
        t.sync_on_insert_condition = s.sync_on_insert_condition,
        t.sync_on_delete_condition = s.sync_on_delete_condition,
        t.custom_before_update_text = s.custom_before_update_text,
        t.custom_before_insert_text = s.custom_before_insert_text,
        t.custom_before_delete_text = s.custom_before_delete_text,
        t.custom_on_update_text = s.custom_on_update_text,
        t.custom_on_insert_text = s.custom_on_insert_text,
        t.custom_on_delete_text = s.custom_on_delete_text,
        t.external_select = s.external_select,
        t.tx_id_expression = s.tx_id_expression,
        t.channel_expression = s.channel_expression,
        t.excluded_column_names = s.excluded_column_names,
        t.included_column_names = s.included_column_names,
        t.sync_key_names = s.sync_key_names,
        t.use_stream_lobs = s.use_stream_lobs,
        t.use_capture_lobs = s.use_capture_lobs,
        t.use_capture_old_data = s.use_capture_old_data,
        t.use_handle_key_updates = s.use_handle_key_updates,
        t.stream_row = s.stream_row,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.source_catalog_name, s.source_schema_name, s.source_table_name, s.channel_id, s.reload_channel_id, s.sync_on_update, s.sync_on_insert, s.sync_on_delete, s.sync_on_incoming_batch, s.name_for_update_trigger, s.name_for_insert_trigger, s.name_for_delete_trigger, s.sync_on_update_condition, s.sync_on_insert_condition, s.sync_on_delete_condition, s.custom_before_update_text, s.custom_before_insert_text, s.custom_before_delete_text, s.custom_on_update_text, s.custom_on_insert_text, s.custom_on_delete_text, s.external_select, s.tx_id_expression, s.channel_expression, s.excluded_column_names, s.included_column_names, s.sync_key_names, s.use_stream_lobs, s.use_capture_lobs, s.use_capture_old_data, s.use_handle_key_updates, s.stream_row, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger t
USING (
    SELECT
        'emergency_types' AS trigger_id,
        null AS source_catalog_name,
        null AS source_schema_name,
        'emergency_types' AS source_table_name,
        'parameters' AS channel_id,
        'reload' AS reload_channel_id,
        1 AS sync_on_update,
        1 AS sync_on_insert,
        1 AS sync_on_delete,
        1 AS sync_on_incoming_batch,
        null AS name_for_update_trigger,
        null AS name_for_insert_trigger,
        null AS name_for_delete_trigger,
        null AS sync_on_update_condition,
        null AS sync_on_insert_condition,
        null AS sync_on_delete_condition,
        null AS custom_before_update_text,
        null AS custom_before_insert_text,
        null AS custom_before_delete_text,
        null AS custom_on_update_text,
        null AS custom_on_insert_text,
        null AS custom_on_delete_text,
        null AS external_select,
        null AS tx_id_expression,
        null AS channel_expression,
        null AS excluded_column_names,
        null AS included_column_names,
        null AS sync_key_names,
        0 AS use_stream_lobs,
        0 AS use_capture_lobs,
        1 AS use_capture_old_data,
        0 AS use_handle_key_updates,
        0 AS stream_row,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_catalog_name = s.source_catalog_name,
        t.source_schema_name = s.source_schema_name,
        t.source_table_name = s.source_table_name,
        t.channel_id = s.channel_id,
        t.reload_channel_id = s.reload_channel_id,
        t.sync_on_update = s.sync_on_update,
        t.sync_on_insert = s.sync_on_insert,
        t.sync_on_delete = s.sync_on_delete,
        t.sync_on_incoming_batch = s.sync_on_incoming_batch,
        t.name_for_update_trigger = s.name_for_update_trigger,
        t.name_for_insert_trigger = s.name_for_insert_trigger,
        t.name_for_delete_trigger = s.name_for_delete_trigger,
        t.sync_on_update_condition = s.sync_on_update_condition,
        t.sync_on_insert_condition = s.sync_on_insert_condition,
        t.sync_on_delete_condition = s.sync_on_delete_condition,
        t.custom_before_update_text = s.custom_before_update_text,
        t.custom_before_insert_text = s.custom_before_insert_text,
        t.custom_before_delete_text = s.custom_before_delete_text,
        t.custom_on_update_text = s.custom_on_update_text,
        t.custom_on_insert_text = s.custom_on_insert_text,
        t.custom_on_delete_text = s.custom_on_delete_text,
        t.external_select = s.external_select,
        t.tx_id_expression = s.tx_id_expression,
        t.channel_expression = s.channel_expression,
        t.excluded_column_names = s.excluded_column_names,
        t.included_column_names = s.included_column_names,
        t.sync_key_names = s.sync_key_names,
        t.use_stream_lobs = s.use_stream_lobs,
        t.use_capture_lobs = s.use_capture_lobs,
        t.use_capture_old_data = s.use_capture_old_data,
        t.use_handle_key_updates = s.use_handle_key_updates,
        t.stream_row = s.stream_row,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.source_catalog_name, s.source_schema_name, s.source_table_name, s.channel_id, s.reload_channel_id, s.sync_on_update, s.sync_on_insert, s.sync_on_delete, s.sync_on_incoming_batch, s.name_for_update_trigger, s.name_for_insert_trigger, s.name_for_delete_trigger, s.sync_on_update_condition, s.sync_on_insert_condition, s.sync_on_delete_condition, s.custom_before_update_text, s.custom_before_insert_text, s.custom_before_delete_text, s.custom_on_update_text, s.custom_on_insert_text, s.custom_on_delete_text, s.external_select, s.tx_id_expression, s.channel_expression, s.excluded_column_names, s.included_column_names, s.sync_key_names, s.use_stream_lobs, s.use_capture_lobs, s.use_capture_old_data, s.use_handle_key_updates, s.stream_row, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger t
USING (
    SELECT
        'farecodes' AS trigger_id,
        null AS source_catalog_name,
        null AS source_schema_name,
        'farecodes' AS source_table_name,
        'tariffs' AS channel_id,
        'reload' AS reload_channel_id,
        1 AS sync_on_update,
        1 AS sync_on_insert,
        1 AS sync_on_delete,
        1 AS sync_on_incoming_batch,
        null AS name_for_update_trigger,
        null AS name_for_insert_trigger,
        null AS name_for_delete_trigger,
        null AS sync_on_update_condition,
        null AS sync_on_insert_condition,
        null AS sync_on_delete_condition,
        null AS custom_before_update_text,
        null AS custom_before_insert_text,
        null AS custom_before_delete_text,
        null AS custom_on_update_text,
        null AS custom_on_insert_text,
        null AS custom_on_delete_text,
        null AS external_select,
        null AS tx_id_expression,
        null AS channel_expression,
        null AS excluded_column_names,
        null AS included_column_names,
        null AS sync_key_names,
        0 AS use_stream_lobs,
        0 AS use_capture_lobs,
        1 AS use_capture_old_data,
        0 AS use_handle_key_updates,
        0 AS stream_row,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_catalog_name = s.source_catalog_name,
        t.source_schema_name = s.source_schema_name,
        t.source_table_name = s.source_table_name,
        t.channel_id = s.channel_id,
        t.reload_channel_id = s.reload_channel_id,
        t.sync_on_update = s.sync_on_update,
        t.sync_on_insert = s.sync_on_insert,
        t.sync_on_delete = s.sync_on_delete,
        t.sync_on_incoming_batch = s.sync_on_incoming_batch,
        t.name_for_update_trigger = s.name_for_update_trigger,
        t.name_for_insert_trigger = s.name_for_insert_trigger,
        t.name_for_delete_trigger = s.name_for_delete_trigger,
        t.sync_on_update_condition = s.sync_on_update_condition,
        t.sync_on_insert_condition = s.sync_on_insert_condition,
        t.sync_on_delete_condition = s.sync_on_delete_condition,
        t.custom_before_update_text = s.custom_before_update_text,
        t.custom_before_insert_text = s.custom_before_insert_text,
        t.custom_before_delete_text = s.custom_before_delete_text,
        t.custom_on_update_text = s.custom_on_update_text,
        t.custom_on_insert_text = s.custom_on_insert_text,
        t.custom_on_delete_text = s.custom_on_delete_text,
        t.external_select = s.external_select,
        t.tx_id_expression = s.tx_id_expression,
        t.channel_expression = s.channel_expression,
        t.excluded_column_names = s.excluded_column_names,
        t.included_column_names = s.included_column_names,
        t.sync_key_names = s.sync_key_names,
        t.use_stream_lobs = s.use_stream_lobs,
        t.use_capture_lobs = s.use_capture_lobs,
        t.use_capture_old_data = s.use_capture_old_data,
        t.use_handle_key_updates = s.use_handle_key_updates,
        t.stream_row = s.stream_row,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.source_catalog_name, s.source_schema_name, s.source_table_name, s.channel_id, s.reload_channel_id, s.sync_on_update, s.sync_on_insert, s.sync_on_delete, s.sync_on_incoming_batch, s.name_for_update_trigger, s.name_for_insert_trigger, s.name_for_delete_trigger, s.sync_on_update_condition, s.sync_on_insert_condition, s.sync_on_delete_condition, s.custom_before_update_text, s.custom_before_insert_text, s.custom_before_delete_text, s.custom_on_update_text, s.custom_on_insert_text, s.custom_on_delete_text, s.external_select, s.tx_id_expression, s.channel_expression, s.excluded_column_names, s.included_column_names, s.sync_key_names, s.use_stream_lobs, s.use_capture_lobs, s.use_capture_old_data, s.use_handle_key_updates, s.stream_row, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger t
USING (
    SELECT
        'fareinfo' AS trigger_id,
        null AS source_catalog_name,
        null AS source_schema_name,
        'fareinfo' AS source_table_name,
        'tariffs' AS channel_id,
        'reload' AS reload_channel_id,
        1 AS sync_on_update,
        1 AS sync_on_insert,
        1 AS sync_on_delete,
        1 AS sync_on_incoming_batch,
        null AS name_for_update_trigger,
        null AS name_for_insert_trigger,
        null AS name_for_delete_trigger,
        null AS sync_on_update_condition,
        null AS sync_on_insert_condition,
        null AS sync_on_delete_condition,
        null AS custom_before_update_text,
        null AS custom_before_insert_text,
        null AS custom_before_delete_text,
        null AS custom_on_update_text,
        null AS custom_on_insert_text,
        null AS custom_on_delete_text,
        null AS external_select,
        null AS tx_id_expression,
        null AS channel_expression,
        null AS excluded_column_names,
        null AS included_column_names,
        null AS sync_key_names,
        0 AS use_stream_lobs,
        0 AS use_capture_lobs,
        1 AS use_capture_old_data,
        0 AS use_handle_key_updates,
        0 AS stream_row,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_catalog_name = s.source_catalog_name,
        t.source_schema_name = s.source_schema_name,
        t.source_table_name = s.source_table_name,
        t.channel_id = s.channel_id,
        t.reload_channel_id = s.reload_channel_id,
        t.sync_on_update = s.sync_on_update,
        t.sync_on_insert = s.sync_on_insert,
        t.sync_on_delete = s.sync_on_delete,
        t.sync_on_incoming_batch = s.sync_on_incoming_batch,
        t.name_for_update_trigger = s.name_for_update_trigger,
        t.name_for_insert_trigger = s.name_for_insert_trigger,
        t.name_for_delete_trigger = s.name_for_delete_trigger,
        t.sync_on_update_condition = s.sync_on_update_condition,
        t.sync_on_insert_condition = s.sync_on_insert_condition,
        t.sync_on_delete_condition = s.sync_on_delete_condition,
        t.custom_before_update_text = s.custom_before_update_text,
        t.custom_before_insert_text = s.custom_before_insert_text,
        t.custom_before_delete_text = s.custom_before_delete_text,
        t.custom_on_update_text = s.custom_on_update_text,
        t.custom_on_insert_text = s.custom_on_insert_text,
        t.custom_on_delete_text = s.custom_on_delete_text,
        t.external_select = s.external_select,
        t.tx_id_expression = s.tx_id_expression,
        t.channel_expression = s.channel_expression,
        t.excluded_column_names = s.excluded_column_names,
        t.included_column_names = s.included_column_names,
        t.sync_key_names = s.sync_key_names,
        t.use_stream_lobs = s.use_stream_lobs,
        t.use_capture_lobs = s.use_capture_lobs,
        t.use_capture_old_data = s.use_capture_old_data,
        t.use_handle_key_updates = s.use_handle_key_updates,
        t.stream_row = s.stream_row,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.source_catalog_name, s.source_schema_name, s.source_table_name, s.channel_id, s.reload_channel_id, s.sync_on_update, s.sync_on_insert, s.sync_on_delete, s.sync_on_incoming_batch, s.name_for_update_trigger, s.name_for_insert_trigger, s.name_for_delete_trigger, s.sync_on_update_condition, s.sync_on_insert_condition, s.sync_on_delete_condition, s.custom_before_update_text, s.custom_before_insert_text, s.custom_before_delete_text, s.custom_on_update_text, s.custom_on_insert_text, s.custom_on_delete_text, s.external_select, s.tx_id_expression, s.channel_expression, s.excluded_column_names, s.included_column_names, s.sync_key_names, s.use_stream_lobs, s.use_capture_lobs, s.use_capture_old_data, s.use_handle_key_updates, s.stream_row, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger t
USING (
    SELECT
        'fares' AS trigger_id,
        null AS source_catalog_name,
        null AS source_schema_name,
        'fares' AS source_table_name,
        'tariffs' AS channel_id,
        'reload' AS reload_channel_id,
        1 AS sync_on_update,
        1 AS sync_on_insert,
        1 AS sync_on_delete,
        1 AS sync_on_incoming_batch,
        null AS name_for_update_trigger,
        null AS name_for_insert_trigger,
        null AS name_for_delete_trigger,
        null AS sync_on_update_condition,
        null AS sync_on_insert_condition,
        null AS sync_on_delete_condition,
        null AS custom_before_update_text,
        null AS custom_before_insert_text,
        null AS custom_before_delete_text,
        null AS custom_on_update_text,
        null AS custom_on_insert_text,
        null AS custom_on_delete_text,
        null AS external_select,
        null AS tx_id_expression,
        null AS channel_expression,
        null AS excluded_column_names,
        null AS included_column_names,
        null AS sync_key_names,
        0 AS use_stream_lobs,
        0 AS use_capture_lobs,
        1 AS use_capture_old_data,
        0 AS use_handle_key_updates,
        0 AS stream_row,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_catalog_name = s.source_catalog_name,
        t.source_schema_name = s.source_schema_name,
        t.source_table_name = s.source_table_name,
        t.channel_id = s.channel_id,
        t.reload_channel_id = s.reload_channel_id,
        t.sync_on_update = s.sync_on_update,
        t.sync_on_insert = s.sync_on_insert,
        t.sync_on_delete = s.sync_on_delete,
        t.sync_on_incoming_batch = s.sync_on_incoming_batch,
        t.name_for_update_trigger = s.name_for_update_trigger,
        t.name_for_insert_trigger = s.name_for_insert_trigger,
        t.name_for_delete_trigger = s.name_for_delete_trigger,
        t.sync_on_update_condition = s.sync_on_update_condition,
        t.sync_on_insert_condition = s.sync_on_insert_condition,
        t.sync_on_delete_condition = s.sync_on_delete_condition,
        t.custom_before_update_text = s.custom_before_update_text,
        t.custom_before_insert_text = s.custom_before_insert_text,
        t.custom_before_delete_text = s.custom_before_delete_text,
        t.custom_on_update_text = s.custom_on_update_text,
        t.custom_on_insert_text = s.custom_on_insert_text,
        t.custom_on_delete_text = s.custom_on_delete_text,
        t.external_select = s.external_select,
        t.tx_id_expression = s.tx_id_expression,
        t.channel_expression = s.channel_expression,
        t.excluded_column_names = s.excluded_column_names,
        t.included_column_names = s.included_column_names,
        t.sync_key_names = s.sync_key_names,
        t.use_stream_lobs = s.use_stream_lobs,
        t.use_capture_lobs = s.use_capture_lobs,
        t.use_capture_old_data = s.use_capture_old_data,
        t.use_handle_key_updates = s.use_handle_key_updates,
        t.stream_row = s.stream_row,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.source_catalog_name, s.source_schema_name, s.source_table_name, s.channel_id, s.reload_channel_id, s.sync_on_update, s.sync_on_insert, s.sync_on_delete, s.sync_on_incoming_batch, s.name_for_update_trigger, s.name_for_insert_trigger, s.name_for_delete_trigger, s.sync_on_update_condition, s.sync_on_insert_condition, s.sync_on_delete_condition, s.custom_before_update_text, s.custom_before_insert_text, s.custom_before_delete_text, s.custom_on_update_text, s.custom_on_insert_text, s.custom_on_delete_text, s.external_select, s.tx_id_expression, s.channel_expression, s.excluded_column_names, s.included_column_names, s.sync_key_names, s.use_stream_lobs, s.use_capture_lobs, s.use_capture_old_data, s.use_handle_key_updates, s.stream_row, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger t
USING (
    SELECT
        'fiscaloperations' AS trigger_id,
        null AS source_catalog_name,
        null AS source_schema_name,
        'fiscaloperations' AS source_table_name,
        'transactions' AS channel_id,
        'reload' AS reload_channel_id,
        1 AS sync_on_update,
        1 AS sync_on_insert,
        0 AS sync_on_delete,
        0 AS sync_on_incoming_batch,
        null AS name_for_update_trigger,
        null AS name_for_insert_trigger,
        null AS name_for_delete_trigger,
        null AS sync_on_update_condition,
        null AS sync_on_insert_condition,
        null AS sync_on_delete_condition,
        null AS custom_before_update_text,
        null AS custom_before_insert_text,
        null AS custom_before_delete_text,
        null AS custom_on_update_text,
        null AS custom_on_insert_text,
        null AS custom_on_delete_text,
        null AS external_select,
        null AS tx_id_expression,
        null AS channel_expression,
        null AS excluded_column_names,
        null AS included_column_names,
        null AS sync_key_names,
        0 AS use_stream_lobs,
        0 AS use_capture_lobs,
        1 AS use_capture_old_data,
        0 AS use_handle_key_updates,
        0 AS stream_row,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_catalog_name = s.source_catalog_name,
        t.source_schema_name = s.source_schema_name,
        t.source_table_name = s.source_table_name,
        t.channel_id = s.channel_id,
        t.reload_channel_id = s.reload_channel_id,
        t.sync_on_update = s.sync_on_update,
        t.sync_on_insert = s.sync_on_insert,
        t.sync_on_delete = s.sync_on_delete,
        t.sync_on_incoming_batch = s.sync_on_incoming_batch,
        t.name_for_update_trigger = s.name_for_update_trigger,
        t.name_for_insert_trigger = s.name_for_insert_trigger,
        t.name_for_delete_trigger = s.name_for_delete_trigger,
        t.sync_on_update_condition = s.sync_on_update_condition,
        t.sync_on_insert_condition = s.sync_on_insert_condition,
        t.sync_on_delete_condition = s.sync_on_delete_condition,
        t.custom_before_update_text = s.custom_before_update_text,
        t.custom_before_insert_text = s.custom_before_insert_text,
        t.custom_before_delete_text = s.custom_before_delete_text,
        t.custom_on_update_text = s.custom_on_update_text,
        t.custom_on_insert_text = s.custom_on_insert_text,
        t.custom_on_delete_text = s.custom_on_delete_text,
        t.external_select = s.external_select,
        t.tx_id_expression = s.tx_id_expression,
        t.channel_expression = s.channel_expression,
        t.excluded_column_names = s.excluded_column_names,
        t.included_column_names = s.included_column_names,
        t.sync_key_names = s.sync_key_names,
        t.use_stream_lobs = s.use_stream_lobs,
        t.use_capture_lobs = s.use_capture_lobs,
        t.use_capture_old_data = s.use_capture_old_data,
        t.use_handle_key_updates = s.use_handle_key_updates,
        t.stream_row = s.stream_row,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.source_catalog_name, s.source_schema_name, s.source_table_name, s.channel_id, s.reload_channel_id, s.sync_on_update, s.sync_on_insert, s.sync_on_delete, s.sync_on_incoming_batch, s.name_for_update_trigger, s.name_for_insert_trigger, s.name_for_delete_trigger, s.sync_on_update_condition, s.sync_on_insert_condition, s.sync_on_delete_condition, s.custom_before_update_text, s.custom_before_insert_text, s.custom_before_delete_text, s.custom_on_update_text, s.custom_on_insert_text, s.custom_on_delete_text, s.external_select, s.tx_id_expression, s.channel_expression, s.excluded_column_names, s.included_column_names, s.sync_key_names, s.use_stream_lobs, s.use_capture_lobs, s.use_capture_old_data, s.use_handle_key_updates, s.stream_row, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger t
USING (
    SELECT
        'grnz' AS trigger_id,
        null AS source_catalog_name,
        null AS source_schema_name,
        'grnz' AS source_table_name,
        'vehicles' AS channel_id,
        'reload' AS reload_channel_id,
        1 AS sync_on_update,
        1 AS sync_on_insert,
        0 AS sync_on_delete,
        0 AS sync_on_incoming_batch,
        null AS name_for_update_trigger,
        null AS name_for_insert_trigger,
        null AS name_for_delete_trigger,
        null AS sync_on_update_condition,
        null AS sync_on_insert_condition,
        null AS sync_on_delete_condition,
        null AS custom_before_update_text,
        null AS custom_before_insert_text,
        null AS custom_before_delete_text,
        null AS custom_on_update_text,
        null AS custom_on_insert_text,
        null AS custom_on_delete_text,
        null AS external_select,
        null AS tx_id_expression,
        null AS channel_expression,
        null AS excluded_column_names,
        null AS included_column_names,
        null AS sync_key_names,
        0 AS use_stream_lobs,
        0 AS use_capture_lobs,
        1 AS use_capture_old_data,
        0 AS use_handle_key_updates,
        0 AS stream_row,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_catalog_name = s.source_catalog_name,
        t.source_schema_name = s.source_schema_name,
        t.source_table_name = s.source_table_name,
        t.channel_id = s.channel_id,
        t.reload_channel_id = s.reload_channel_id,
        t.sync_on_update = s.sync_on_update,
        t.sync_on_insert = s.sync_on_insert,
        t.sync_on_delete = s.sync_on_delete,
        t.sync_on_incoming_batch = s.sync_on_incoming_batch,
        t.name_for_update_trigger = s.name_for_update_trigger,
        t.name_for_insert_trigger = s.name_for_insert_trigger,
        t.name_for_delete_trigger = s.name_for_delete_trigger,
        t.sync_on_update_condition = s.sync_on_update_condition,
        t.sync_on_insert_condition = s.sync_on_insert_condition,
        t.sync_on_delete_condition = s.sync_on_delete_condition,
        t.custom_before_update_text = s.custom_before_update_text,
        t.custom_before_insert_text = s.custom_before_insert_text,
        t.custom_before_delete_text = s.custom_before_delete_text,
        t.custom_on_update_text = s.custom_on_update_text,
        t.custom_on_insert_text = s.custom_on_insert_text,
        t.custom_on_delete_text = s.custom_on_delete_text,
        t.external_select = s.external_select,
        t.tx_id_expression = s.tx_id_expression,
        t.channel_expression = s.channel_expression,
        t.excluded_column_names = s.excluded_column_names,
        t.included_column_names = s.included_column_names,
        t.sync_key_names = s.sync_key_names,
        t.use_stream_lobs = s.use_stream_lobs,
        t.use_capture_lobs = s.use_capture_lobs,
        t.use_capture_old_data = s.use_capture_old_data,
        t.use_handle_key_updates = s.use_handle_key_updates,
        t.stream_row = s.stream_row,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.source_catalog_name, s.source_schema_name, s.source_table_name, s.channel_id, s.reload_channel_id, s.sync_on_update, s.sync_on_insert, s.sync_on_delete, s.sync_on_incoming_batch, s.name_for_update_trigger, s.name_for_insert_trigger, s.name_for_delete_trigger, s.sync_on_update_condition, s.sync_on_insert_condition, s.sync_on_delete_condition, s.custom_before_update_text, s.custom_before_insert_text, s.custom_before_delete_text, s.custom_on_update_text, s.custom_on_insert_text, s.custom_on_delete_text, s.external_select, s.tx_id_expression, s.channel_expression, s.excluded_column_names, s.included_column_names, s.sync_key_names, s.use_stream_lobs, s.use_capture_lobs, s.use_capture_old_data, s.use_handle_key_updates, s.stream_row, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger t
USING (
    SELECT
        'ious' AS trigger_id,
        null AS source_catalog_name,
        null AS source_schema_name,
        'ious' AS source_table_name,
        'reports' AS channel_id,
        'reload' AS reload_channel_id,
        1 AS sync_on_update,
        1 AS sync_on_insert,
        0 AS sync_on_delete,
        0 AS sync_on_incoming_batch,
        null AS name_for_update_trigger,
        null AS name_for_insert_trigger,
        null AS name_for_delete_trigger,
        null AS sync_on_update_condition,
        null AS sync_on_insert_condition,
        null AS sync_on_delete_condition,
        null AS custom_before_update_text,
        null AS custom_before_insert_text,
        null AS custom_before_delete_text,
        null AS custom_on_update_text,
        null AS custom_on_insert_text,
        null AS custom_on_delete_text,
        null AS external_select,
        null AS tx_id_expression,
        null AS channel_expression,
        null AS excluded_column_names,
        null AS included_column_names,
        null AS sync_key_names,
        0 AS use_stream_lobs,
        0 AS use_capture_lobs,
        1 AS use_capture_old_data,
        0 AS use_handle_key_updates,
        0 AS stream_row,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_catalog_name = s.source_catalog_name,
        t.source_schema_name = s.source_schema_name,
        t.source_table_name = s.source_table_name,
        t.channel_id = s.channel_id,
        t.reload_channel_id = s.reload_channel_id,
        t.sync_on_update = s.sync_on_update,
        t.sync_on_insert = s.sync_on_insert,
        t.sync_on_delete = s.sync_on_delete,
        t.sync_on_incoming_batch = s.sync_on_incoming_batch,
        t.name_for_update_trigger = s.name_for_update_trigger,
        t.name_for_insert_trigger = s.name_for_insert_trigger,
        t.name_for_delete_trigger = s.name_for_delete_trigger,
        t.sync_on_update_condition = s.sync_on_update_condition,
        t.sync_on_insert_condition = s.sync_on_insert_condition,
        t.sync_on_delete_condition = s.sync_on_delete_condition,
        t.custom_before_update_text = s.custom_before_update_text,
        t.custom_before_insert_text = s.custom_before_insert_text,
        t.custom_before_delete_text = s.custom_before_delete_text,
        t.custom_on_update_text = s.custom_on_update_text,
        t.custom_on_insert_text = s.custom_on_insert_text,
        t.custom_on_delete_text = s.custom_on_delete_text,
        t.external_select = s.external_select,
        t.tx_id_expression = s.tx_id_expression,
        t.channel_expression = s.channel_expression,
        t.excluded_column_names = s.excluded_column_names,
        t.included_column_names = s.included_column_names,
        t.sync_key_names = s.sync_key_names,
        t.use_stream_lobs = s.use_stream_lobs,
        t.use_capture_lobs = s.use_capture_lobs,
        t.use_capture_old_data = s.use_capture_old_data,
        t.use_handle_key_updates = s.use_handle_key_updates,
        t.stream_row = s.stream_row,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.source_catalog_name, s.source_schema_name, s.source_table_name, s.channel_id, s.reload_channel_id, s.sync_on_update, s.sync_on_insert, s.sync_on_delete, s.sync_on_incoming_batch, s.name_for_update_trigger, s.name_for_insert_trigger, s.name_for_delete_trigger, s.sync_on_update_condition, s.sync_on_insert_condition, s.sync_on_delete_condition, s.custom_before_update_text, s.custom_before_insert_text, s.custom_before_delete_text, s.custom_on_update_text, s.custom_on_insert_text, s.custom_on_delete_text, s.external_select, s.tx_id_expression, s.channel_expression, s.excluded_column_names, s.included_column_names, s.sync_key_names, s.use_stream_lobs, s.use_capture_lobs, s.use_capture_old_data, s.use_handle_key_updates, s.stream_row, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger t
USING (
    SELECT
        'journeyinfo' AS trigger_id,
        null AS source_catalog_name,
        null AS source_schema_name,
        'journeyinfo' AS source_table_name,
        'journeys' AS channel_id,
        'reload' AS reload_channel_id,
        1 AS sync_on_update,
        1 AS sync_on_insert,
        1 AS sync_on_delete,
        1 AS sync_on_incoming_batch,
        null AS name_for_update_trigger,
        null AS name_for_insert_trigger,
        null AS name_for_delete_trigger,
        null AS sync_on_update_condition,
        null AS sync_on_insert_condition,
        null AS sync_on_delete_condition,
        null AS custom_before_update_text,
        null AS custom_before_insert_text,
        null AS custom_before_delete_text,
        null AS custom_on_update_text,
        null AS custom_on_insert_text,
        null AS custom_on_delete_text,
        null AS external_select,
        null AS tx_id_expression,
        null AS channel_expression,
        null AS excluded_column_names,
        null AS included_column_names,
        null AS sync_key_names,
        0 AS use_stream_lobs,
        0 AS use_capture_lobs,
        1 AS use_capture_old_data,
        0 AS use_handle_key_updates,
        0 AS stream_row,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_catalog_name = s.source_catalog_name,
        t.source_schema_name = s.source_schema_name,
        t.source_table_name = s.source_table_name,
        t.channel_id = s.channel_id,
        t.reload_channel_id = s.reload_channel_id,
        t.sync_on_update = s.sync_on_update,
        t.sync_on_insert = s.sync_on_insert,
        t.sync_on_delete = s.sync_on_delete,
        t.sync_on_incoming_batch = s.sync_on_incoming_batch,
        t.name_for_update_trigger = s.name_for_update_trigger,
        t.name_for_insert_trigger = s.name_for_insert_trigger,
        t.name_for_delete_trigger = s.name_for_delete_trigger,
        t.sync_on_update_condition = s.sync_on_update_condition,
        t.sync_on_insert_condition = s.sync_on_insert_condition,
        t.sync_on_delete_condition = s.sync_on_delete_condition,
        t.custom_before_update_text = s.custom_before_update_text,
        t.custom_before_insert_text = s.custom_before_insert_text,
        t.custom_before_delete_text = s.custom_before_delete_text,
        t.custom_on_update_text = s.custom_on_update_text,
        t.custom_on_insert_text = s.custom_on_insert_text,
        t.custom_on_delete_text = s.custom_on_delete_text,
        t.external_select = s.external_select,
        t.tx_id_expression = s.tx_id_expression,
        t.channel_expression = s.channel_expression,
        t.excluded_column_names = s.excluded_column_names,
        t.included_column_names = s.included_column_names,
        t.sync_key_names = s.sync_key_names,
        t.use_stream_lobs = s.use_stream_lobs,
        t.use_capture_lobs = s.use_capture_lobs,
        t.use_capture_old_data = s.use_capture_old_data,
        t.use_handle_key_updates = s.use_handle_key_updates,
        t.stream_row = s.stream_row,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.source_catalog_name, s.source_schema_name, s.source_table_name, s.channel_id, s.reload_channel_id, s.sync_on_update, s.sync_on_insert, s.sync_on_delete, s.sync_on_incoming_batch, s.name_for_update_trigger, s.name_for_insert_trigger, s.name_for_delete_trigger, s.sync_on_update_condition, s.sync_on_insert_condition, s.sync_on_delete_condition, s.custom_before_update_text, s.custom_before_insert_text, s.custom_before_delete_text, s.custom_on_update_text, s.custom_on_insert_text, s.custom_on_delete_text, s.external_select, s.tx_id_expression, s.channel_expression, s.excluded_column_names, s.included_column_names, s.sync_key_names, s.use_stream_lobs, s.use_capture_lobs, s.use_capture_old_data, s.use_handle_key_updates, s.stream_row, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger t
USING (
    SELECT
        'journeys' AS trigger_id,
        null AS source_catalog_name,
        null AS source_schema_name,
        'journeys' AS source_table_name,
        'journeys' AS channel_id,
        'reload' AS reload_channel_id,
        1 AS sync_on_update,
        1 AS sync_on_insert,
        1 AS sync_on_delete,
        1 AS sync_on_incoming_batch,
        null AS name_for_update_trigger,
        null AS name_for_insert_trigger,
        null AS name_for_delete_trigger,
        null AS sync_on_update_condition,
        null AS sync_on_insert_condition,
        null AS sync_on_delete_condition,
        null AS custom_before_update_text,
        null AS custom_before_insert_text,
        null AS custom_before_delete_text,
        null AS custom_on_update_text,
        null AS custom_on_insert_text,
        null AS custom_on_delete_text,
        null AS external_select,
        null AS tx_id_expression,
        null AS channel_expression,
        null AS excluded_column_names,
        null AS included_column_names,
        null AS sync_key_names,
        0 AS use_stream_lobs,
        0 AS use_capture_lobs,
        1 AS use_capture_old_data,
        0 AS use_handle_key_updates,
        0 AS stream_row,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_catalog_name = s.source_catalog_name,
        t.source_schema_name = s.source_schema_name,
        t.source_table_name = s.source_table_name,
        t.channel_id = s.channel_id,
        t.reload_channel_id = s.reload_channel_id,
        t.sync_on_update = s.sync_on_update,
        t.sync_on_insert = s.sync_on_insert,
        t.sync_on_delete = s.sync_on_delete,
        t.sync_on_incoming_batch = s.sync_on_incoming_batch,
        t.name_for_update_trigger = s.name_for_update_trigger,
        t.name_for_insert_trigger = s.name_for_insert_trigger,
        t.name_for_delete_trigger = s.name_for_delete_trigger,
        t.sync_on_update_condition = s.sync_on_update_condition,
        t.sync_on_insert_condition = s.sync_on_insert_condition,
        t.sync_on_delete_condition = s.sync_on_delete_condition,
        t.custom_before_update_text = s.custom_before_update_text,
        t.custom_before_insert_text = s.custom_before_insert_text,
        t.custom_before_delete_text = s.custom_before_delete_text,
        t.custom_on_update_text = s.custom_on_update_text,
        t.custom_on_insert_text = s.custom_on_insert_text,
        t.custom_on_delete_text = s.custom_on_delete_text,
        t.external_select = s.external_select,
        t.tx_id_expression = s.tx_id_expression,
        t.channel_expression = s.channel_expression,
        t.excluded_column_names = s.excluded_column_names,
        t.included_column_names = s.included_column_names,
        t.sync_key_names = s.sync_key_names,
        t.use_stream_lobs = s.use_stream_lobs,
        t.use_capture_lobs = s.use_capture_lobs,
        t.use_capture_old_data = s.use_capture_old_data,
        t.use_handle_key_updates = s.use_handle_key_updates,
        t.stream_row = s.stream_row,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.source_catalog_name, s.source_schema_name, s.source_table_name, s.channel_id, s.reload_channel_id, s.sync_on_update, s.sync_on_insert, s.sync_on_delete, s.sync_on_incoming_batch, s.name_for_update_trigger, s.name_for_insert_trigger, s.name_for_delete_trigger, s.sync_on_update_condition, s.sync_on_insert_condition, s.sync_on_delete_condition, s.custom_before_update_text, s.custom_before_insert_text, s.custom_before_delete_text, s.custom_on_update_text, s.custom_on_insert_text, s.custom_on_delete_text, s.external_select, s.tx_id_expression, s.channel_expression, s.excluded_column_names, s.included_column_names, s.sync_key_names, s.use_stream_lobs, s.use_capture_lobs, s.use_capture_old_data, s.use_handle_key_updates, s.stream_row, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger t
USING (
    SELECT
        'lane_ids' AS trigger_id,
        null AS source_catalog_name,
        null AS source_schema_name,
        'lane_ids' AS source_table_name,
        'parameters' AS channel_id,
        'reload' AS reload_channel_id,
        0 AS sync_on_update,
        0 AS sync_on_insert,
        0 AS sync_on_delete,
        1 AS sync_on_incoming_batch,
        null AS name_for_update_trigger,
        null AS name_for_insert_trigger,
        null AS name_for_delete_trigger,
        null AS sync_on_update_condition,
        null AS sync_on_insert_condition,
        null AS sync_on_delete_condition,
        null AS custom_before_update_text,
        null AS custom_before_insert_text,
        null AS custom_before_delete_text,
        null AS custom_on_update_text,
        null AS custom_on_insert_text,
        null AS custom_on_delete_text,
        null AS external_select,
        null AS tx_id_expression,
        null AS channel_expression,
        null AS excluded_column_names,
        null AS included_column_names,
        null AS sync_key_names,
        0 AS use_stream_lobs,
        0 AS use_capture_lobs,
        1 AS use_capture_old_data,
        0 AS use_handle_key_updates,
        0 AS stream_row,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_catalog_name = s.source_catalog_name,
        t.source_schema_name = s.source_schema_name,
        t.source_table_name = s.source_table_name,
        t.channel_id = s.channel_id,
        t.reload_channel_id = s.reload_channel_id,
        t.sync_on_update = s.sync_on_update,
        t.sync_on_insert = s.sync_on_insert,
        t.sync_on_delete = s.sync_on_delete,
        t.sync_on_incoming_batch = s.sync_on_incoming_batch,
        t.name_for_update_trigger = s.name_for_update_trigger,
        t.name_for_insert_trigger = s.name_for_insert_trigger,
        t.name_for_delete_trigger = s.name_for_delete_trigger,
        t.sync_on_update_condition = s.sync_on_update_condition,
        t.sync_on_insert_condition = s.sync_on_insert_condition,
        t.sync_on_delete_condition = s.sync_on_delete_condition,
        t.custom_before_update_text = s.custom_before_update_text,
        t.custom_before_insert_text = s.custom_before_insert_text,
        t.custom_before_delete_text = s.custom_before_delete_text,
        t.custom_on_update_text = s.custom_on_update_text,
        t.custom_on_insert_text = s.custom_on_insert_text,
        t.custom_on_delete_text = s.custom_on_delete_text,
        t.external_select = s.external_select,
        t.tx_id_expression = s.tx_id_expression,
        t.channel_expression = s.channel_expression,
        t.excluded_column_names = s.excluded_column_names,
        t.included_column_names = s.included_column_names,
        t.sync_key_names = s.sync_key_names,
        t.use_stream_lobs = s.use_stream_lobs,
        t.use_capture_lobs = s.use_capture_lobs,
        t.use_capture_old_data = s.use_capture_old_data,
        t.use_handle_key_updates = s.use_handle_key_updates,
        t.stream_row = s.stream_row,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.source_catalog_name, s.source_schema_name, s.source_table_name, s.channel_id, s.reload_channel_id, s.sync_on_update, s.sync_on_insert, s.sync_on_delete, s.sync_on_incoming_batch, s.name_for_update_trigger, s.name_for_insert_trigger, s.name_for_delete_trigger, s.sync_on_update_condition, s.sync_on_insert_condition, s.sync_on_delete_condition, s.custom_before_update_text, s.custom_before_insert_text, s.custom_before_delete_text, s.custom_on_update_text, s.custom_on_insert_text, s.custom_on_delete_text, s.external_select, s.tx_id_expression, s.channel_expression, s.excluded_column_names, s.included_column_names, s.sync_key_names, s.use_stream_lobs, s.use_capture_lobs, s.use_capture_old_data, s.use_handle_key_updates, s.stream_row, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger t
USING (
    SELECT
        'listinfo' AS trigger_id,
        null AS source_catalog_name,
        null AS source_schema_name,
        'listinfo' AS source_table_name,
        'parameters' AS channel_id,
        'reload' AS reload_channel_id,
        1 AS sync_on_update,
        1 AS sync_on_insert,
        1 AS sync_on_delete,
        1 AS sync_on_incoming_batch,
        null AS name_for_update_trigger,
        null AS name_for_insert_trigger,
        null AS name_for_delete_trigger,
        null AS sync_on_update_condition,
        null AS sync_on_insert_condition,
        null AS sync_on_delete_condition,
        null AS custom_before_update_text,
        null AS custom_before_insert_text,
        null AS custom_before_delete_text,
        null AS custom_on_update_text,
        null AS custom_on_insert_text,
        null AS custom_on_delete_text,
        null AS external_select,
        null AS tx_id_expression,
        null AS channel_expression,
        null AS excluded_column_names,
        null AS included_column_names,
        null AS sync_key_names,
        0 AS use_stream_lobs,
        0 AS use_capture_lobs,
        1 AS use_capture_old_data,
        0 AS use_handle_key_updates,
        0 AS stream_row,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_catalog_name = s.source_catalog_name,
        t.source_schema_name = s.source_schema_name,
        t.source_table_name = s.source_table_name,
        t.channel_id = s.channel_id,
        t.reload_channel_id = s.reload_channel_id,
        t.sync_on_update = s.sync_on_update,
        t.sync_on_insert = s.sync_on_insert,
        t.sync_on_delete = s.sync_on_delete,
        t.sync_on_incoming_batch = s.sync_on_incoming_batch,
        t.name_for_update_trigger = s.name_for_update_trigger,
        t.name_for_insert_trigger = s.name_for_insert_trigger,
        t.name_for_delete_trigger = s.name_for_delete_trigger,
        t.sync_on_update_condition = s.sync_on_update_condition,
        t.sync_on_insert_condition = s.sync_on_insert_condition,
        t.sync_on_delete_condition = s.sync_on_delete_condition,
        t.custom_before_update_text = s.custom_before_update_text,
        t.custom_before_insert_text = s.custom_before_insert_text,
        t.custom_before_delete_text = s.custom_before_delete_text,
        t.custom_on_update_text = s.custom_on_update_text,
        t.custom_on_insert_text = s.custom_on_insert_text,
        t.custom_on_delete_text = s.custom_on_delete_text,
        t.external_select = s.external_select,
        t.tx_id_expression = s.tx_id_expression,
        t.channel_expression = s.channel_expression,
        t.excluded_column_names = s.excluded_column_names,
        t.included_column_names = s.included_column_names,
        t.sync_key_names = s.sync_key_names,
        t.use_stream_lobs = s.use_stream_lobs,
        t.use_capture_lobs = s.use_capture_lobs,
        t.use_capture_old_data = s.use_capture_old_data,
        t.use_handle_key_updates = s.use_handle_key_updates,
        t.stream_row = s.stream_row,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.source_catalog_name, s.source_schema_name, s.source_table_name, s.channel_id, s.reload_channel_id, s.sync_on_update, s.sync_on_insert, s.sync_on_delete, s.sync_on_incoming_batch, s.name_for_update_trigger, s.name_for_insert_trigger, s.name_for_delete_trigger, s.sync_on_update_condition, s.sync_on_insert_condition, s.sync_on_delete_condition, s.custom_before_update_text, s.custom_before_insert_text, s.custom_before_delete_text, s.custom_on_update_text, s.custom_on_insert_text, s.custom_on_delete_text, s.external_select, s.tx_id_expression, s.channel_expression, s.excluded_column_names, s.included_column_names, s.sync_key_names, s.use_stream_lobs, s.use_capture_lobs, s.use_capture_old_data, s.use_handle_key_updates, s.stream_row, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger t
USING (
    SELECT
        'modulation' AS trigger_id,
        null AS source_catalog_name,
        null AS source_schema_name,
        'modulation' AS source_table_name,
        'tariffs' AS channel_id,
        'reload' AS reload_channel_id,
        1 AS sync_on_update,
        1 AS sync_on_insert,
        1 AS sync_on_delete,
        1 AS sync_on_incoming_batch,
        null AS name_for_update_trigger,
        null AS name_for_insert_trigger,
        null AS name_for_delete_trigger,
        null AS sync_on_update_condition,
        null AS sync_on_insert_condition,
        null AS sync_on_delete_condition,
        null AS custom_before_update_text,
        null AS custom_before_insert_text,
        null AS custom_before_delete_text,
        null AS custom_on_update_text,
        null AS custom_on_insert_text,
        null AS custom_on_delete_text,
        null AS external_select,
        null AS tx_id_expression,
        null AS channel_expression,
        null AS excluded_column_names,
        null AS included_column_names,
        null AS sync_key_names,
        0 AS use_stream_lobs,
        0 AS use_capture_lobs,
        1 AS use_capture_old_data,
        0 AS use_handle_key_updates,
        0 AS stream_row,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_catalog_name = s.source_catalog_name,
        t.source_schema_name = s.source_schema_name,
        t.source_table_name = s.source_table_name,
        t.channel_id = s.channel_id,
        t.reload_channel_id = s.reload_channel_id,
        t.sync_on_update = s.sync_on_update,
        t.sync_on_insert = s.sync_on_insert,
        t.sync_on_delete = s.sync_on_delete,
        t.sync_on_incoming_batch = s.sync_on_incoming_batch,
        t.name_for_update_trigger = s.name_for_update_trigger,
        t.name_for_insert_trigger = s.name_for_insert_trigger,
        t.name_for_delete_trigger = s.name_for_delete_trigger,
        t.sync_on_update_condition = s.sync_on_update_condition,
        t.sync_on_insert_condition = s.sync_on_insert_condition,
        t.sync_on_delete_condition = s.sync_on_delete_condition,
        t.custom_before_update_text = s.custom_before_update_text,
        t.custom_before_insert_text = s.custom_before_insert_text,
        t.custom_before_delete_text = s.custom_before_delete_text,
        t.custom_on_update_text = s.custom_on_update_text,
        t.custom_on_insert_text = s.custom_on_insert_text,
        t.custom_on_delete_text = s.custom_on_delete_text,
        t.external_select = s.external_select,
        t.tx_id_expression = s.tx_id_expression,
        t.channel_expression = s.channel_expression,
        t.excluded_column_names = s.excluded_column_names,
        t.included_column_names = s.included_column_names,
        t.sync_key_names = s.sync_key_names,
        t.use_stream_lobs = s.use_stream_lobs,
        t.use_capture_lobs = s.use_capture_lobs,
        t.use_capture_old_data = s.use_capture_old_data,
        t.use_handle_key_updates = s.use_handle_key_updates,
        t.stream_row = s.stream_row,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.source_catalog_name, s.source_schema_name, s.source_table_name, s.channel_id, s.reload_channel_id, s.sync_on_update, s.sync_on_insert, s.sync_on_delete, s.sync_on_incoming_batch, s.name_for_update_trigger, s.name_for_insert_trigger, s.name_for_delete_trigger, s.sync_on_update_condition, s.sync_on_insert_condition, s.sync_on_delete_condition, s.custom_before_update_text, s.custom_before_insert_text, s.custom_before_delete_text, s.custom_on_update_text, s.custom_on_insert_text, s.custom_on_delete_text, s.external_select, s.tx_id_expression, s.channel_expression, s.excluded_column_names, s.included_column_names, s.sync_key_names, s.use_stream_lobs, s.use_capture_lobs, s.use_capture_old_data, s.use_handle_key_updates, s.stream_row, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger t
USING (
    SELECT
        'modulationcodes' AS trigger_id,
        null AS source_catalog_name,
        null AS source_schema_name,
        'modulationcodes' AS source_table_name,
        'tariffs' AS channel_id,
        'reload' AS reload_channel_id,
        1 AS sync_on_update,
        1 AS sync_on_insert,
        1 AS sync_on_delete,
        1 AS sync_on_incoming_batch,
        null AS name_for_update_trigger,
        null AS name_for_insert_trigger,
        null AS name_for_delete_trigger,
        null AS sync_on_update_condition,
        null AS sync_on_insert_condition,
        null AS sync_on_delete_condition,
        null AS custom_before_update_text,
        null AS custom_before_insert_text,
        null AS custom_before_delete_text,
        null AS custom_on_update_text,
        null AS custom_on_insert_text,
        null AS custom_on_delete_text,
        null AS external_select,
        null AS tx_id_expression,
        null AS channel_expression,
        null AS excluded_column_names,
        null AS included_column_names,
        null AS sync_key_names,
        0 AS use_stream_lobs,
        0 AS use_capture_lobs,
        1 AS use_capture_old_data,
        0 AS use_handle_key_updates,
        0 AS stream_row,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_catalog_name = s.source_catalog_name,
        t.source_schema_name = s.source_schema_name,
        t.source_table_name = s.source_table_name,
        t.channel_id = s.channel_id,
        t.reload_channel_id = s.reload_channel_id,
        t.sync_on_update = s.sync_on_update,
        t.sync_on_insert = s.sync_on_insert,
        t.sync_on_delete = s.sync_on_delete,
        t.sync_on_incoming_batch = s.sync_on_incoming_batch,
        t.name_for_update_trigger = s.name_for_update_trigger,
        t.name_for_insert_trigger = s.name_for_insert_trigger,
        t.name_for_delete_trigger = s.name_for_delete_trigger,
        t.sync_on_update_condition = s.sync_on_update_condition,
        t.sync_on_insert_condition = s.sync_on_insert_condition,
        t.sync_on_delete_condition = s.sync_on_delete_condition,
        t.custom_before_update_text = s.custom_before_update_text,
        t.custom_before_insert_text = s.custom_before_insert_text,
        t.custom_before_delete_text = s.custom_before_delete_text,
        t.custom_on_update_text = s.custom_on_update_text,
        t.custom_on_insert_text = s.custom_on_insert_text,
        t.custom_on_delete_text = s.custom_on_delete_text,
        t.external_select = s.external_select,
        t.tx_id_expression = s.tx_id_expression,
        t.channel_expression = s.channel_expression,
        t.excluded_column_names = s.excluded_column_names,
        t.included_column_names = s.included_column_names,
        t.sync_key_names = s.sync_key_names,
        t.use_stream_lobs = s.use_stream_lobs,
        t.use_capture_lobs = s.use_capture_lobs,
        t.use_capture_old_data = s.use_capture_old_data,
        t.use_handle_key_updates = s.use_handle_key_updates,
        t.stream_row = s.stream_row,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.source_catalog_name, s.source_schema_name, s.source_table_name, s.channel_id, s.reload_channel_id, s.sync_on_update, s.sync_on_insert, s.sync_on_delete, s.sync_on_incoming_batch, s.name_for_update_trigger, s.name_for_insert_trigger, s.name_for_delete_trigger, s.sync_on_update_condition, s.sync_on_insert_condition, s.sync_on_delete_condition, s.custom_before_update_text, s.custom_before_insert_text, s.custom_before_delete_text, s.custom_on_update_text, s.custom_on_insert_text, s.custom_on_delete_text, s.external_select, s.tx_id_expression, s.channel_expression, s.excluded_column_names, s.included_column_names, s.sync_key_names, s.use_stream_lobs, s.use_capture_lobs, s.use_capture_old_data, s.use_handle_key_updates, s.stream_row, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger t
USING (
    SELECT
        'modulationinfo' AS trigger_id,
        null AS source_catalog_name,
        null AS source_schema_name,
        'modulationinfo' AS source_table_name,
        'tariffs' AS channel_id,
        'reload' AS reload_channel_id,
        1 AS sync_on_update,
        1 AS sync_on_insert,
        1 AS sync_on_delete,
        1 AS sync_on_incoming_batch,
        null AS name_for_update_trigger,
        null AS name_for_insert_trigger,
        null AS name_for_delete_trigger,
        null AS sync_on_update_condition,
        null AS sync_on_insert_condition,
        null AS sync_on_delete_condition,
        null AS custom_before_update_text,
        null AS custom_before_insert_text,
        null AS custom_before_delete_text,
        null AS custom_on_update_text,
        null AS custom_on_insert_text,
        null AS custom_on_delete_text,
        null AS external_select,
        null AS tx_id_expression,
        null AS channel_expression,
        null AS excluded_column_names,
        null AS included_column_names,
        null AS sync_key_names,
        0 AS use_stream_lobs,
        0 AS use_capture_lobs,
        1 AS use_capture_old_data,
        0 AS use_handle_key_updates,
        0 AS stream_row,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_catalog_name = s.source_catalog_name,
        t.source_schema_name = s.source_schema_name,
        t.source_table_name = s.source_table_name,
        t.channel_id = s.channel_id,
        t.reload_channel_id = s.reload_channel_id,
        t.sync_on_update = s.sync_on_update,
        t.sync_on_insert = s.sync_on_insert,
        t.sync_on_delete = s.sync_on_delete,
        t.sync_on_incoming_batch = s.sync_on_incoming_batch,
        t.name_for_update_trigger = s.name_for_update_trigger,
        t.name_for_insert_trigger = s.name_for_insert_trigger,
        t.name_for_delete_trigger = s.name_for_delete_trigger,
        t.sync_on_update_condition = s.sync_on_update_condition,
        t.sync_on_insert_condition = s.sync_on_insert_condition,
        t.sync_on_delete_condition = s.sync_on_delete_condition,
        t.custom_before_update_text = s.custom_before_update_text,
        t.custom_before_insert_text = s.custom_before_insert_text,
        t.custom_before_delete_text = s.custom_before_delete_text,
        t.custom_on_update_text = s.custom_on_update_text,
        t.custom_on_insert_text = s.custom_on_insert_text,
        t.custom_on_delete_text = s.custom_on_delete_text,
        t.external_select = s.external_select,
        t.tx_id_expression = s.tx_id_expression,
        t.channel_expression = s.channel_expression,
        t.excluded_column_names = s.excluded_column_names,
        t.included_column_names = s.included_column_names,
        t.sync_key_names = s.sync_key_names,
        t.use_stream_lobs = s.use_stream_lobs,
        t.use_capture_lobs = s.use_capture_lobs,
        t.use_capture_old_data = s.use_capture_old_data,
        t.use_handle_key_updates = s.use_handle_key_updates,
        t.stream_row = s.stream_row,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.source_catalog_name, s.source_schema_name, s.source_table_name, s.channel_id, s.reload_channel_id, s.sync_on_update, s.sync_on_insert, s.sync_on_delete, s.sync_on_incoming_batch, s.name_for_update_trigger, s.name_for_insert_trigger, s.name_for_delete_trigger, s.sync_on_update_condition, s.sync_on_insert_condition, s.sync_on_delete_condition, s.custom_before_update_text, s.custom_before_insert_text, s.custom_before_delete_text, s.custom_on_update_text, s.custom_on_insert_text, s.custom_on_delete_text, s.external_select, s.tx_id_expression, s.channel_expression, s.excluded_column_names, s.included_column_names, s.sync_key_names, s.use_stream_lobs, s.use_capture_lobs, s.use_capture_old_data, s.use_handle_key_updates, s.stream_row, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger t
USING (
    SELECT
        'mop_counters' AS trigger_id,
        null AS source_catalog_name,
        null AS source_schema_name,
        'mop_counters' AS source_table_name,
        'counters' AS channel_id,
        'reload' AS reload_channel_id,
        1 AS sync_on_update,
        1 AS sync_on_insert,
        0 AS sync_on_delete,
        0 AS sync_on_incoming_batch,
        null AS name_for_update_trigger,
        null AS name_for_insert_trigger,
        null AS name_for_delete_trigger,
        null AS sync_on_update_condition,
        null AS sync_on_insert_condition,
        null AS sync_on_delete_condition,
        null AS custom_before_update_text,
        null AS custom_before_insert_text,
        null AS custom_before_delete_text,
        null AS custom_on_update_text,
        null AS custom_on_insert_text,
        null AS custom_on_delete_text,
        null AS external_select,
        null AS tx_id_expression,
        null AS channel_expression,
        null AS excluded_column_names,
        null AS included_column_names,
        null AS sync_key_names,
        0 AS use_stream_lobs,
        0 AS use_capture_lobs,
        1 AS use_capture_old_data,
        0 AS use_handle_key_updates,
        0 AS stream_row,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_catalog_name = s.source_catalog_name,
        t.source_schema_name = s.source_schema_name,
        t.source_table_name = s.source_table_name,
        t.channel_id = s.channel_id,
        t.reload_channel_id = s.reload_channel_id,
        t.sync_on_update = s.sync_on_update,
        t.sync_on_insert = s.sync_on_insert,
        t.sync_on_delete = s.sync_on_delete,
        t.sync_on_incoming_batch = s.sync_on_incoming_batch,
        t.name_for_update_trigger = s.name_for_update_trigger,
        t.name_for_insert_trigger = s.name_for_insert_trigger,
        t.name_for_delete_trigger = s.name_for_delete_trigger,
        t.sync_on_update_condition = s.sync_on_update_condition,
        t.sync_on_insert_condition = s.sync_on_insert_condition,
        t.sync_on_delete_condition = s.sync_on_delete_condition,
        t.custom_before_update_text = s.custom_before_update_text,
        t.custom_before_insert_text = s.custom_before_insert_text,
        t.custom_before_delete_text = s.custom_before_delete_text,
        t.custom_on_update_text = s.custom_on_update_text,
        t.custom_on_insert_text = s.custom_on_insert_text,
        t.custom_on_delete_text = s.custom_on_delete_text,
        t.external_select = s.external_select,
        t.tx_id_expression = s.tx_id_expression,
        t.channel_expression = s.channel_expression,
        t.excluded_column_names = s.excluded_column_names,
        t.included_column_names = s.included_column_names,
        t.sync_key_names = s.sync_key_names,
        t.use_stream_lobs = s.use_stream_lobs,
        t.use_capture_lobs = s.use_capture_lobs,
        t.use_capture_old_data = s.use_capture_old_data,
        t.use_handle_key_updates = s.use_handle_key_updates,
        t.stream_row = s.stream_row,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.source_catalog_name, s.source_schema_name, s.source_table_name, s.channel_id, s.reload_channel_id, s.sync_on_update, s.sync_on_insert, s.sync_on_delete, s.sync_on_incoming_batch, s.name_for_update_trigger, s.name_for_insert_trigger, s.name_for_delete_trigger, s.sync_on_update_condition, s.sync_on_insert_condition, s.sync_on_delete_condition, s.custom_before_update_text, s.custom_before_insert_text, s.custom_before_delete_text, s.custom_on_update_text, s.custom_on_insert_text, s.custom_on_delete_text, s.external_select, s.tx_id_expression, s.channel_expression, s.excluded_column_names, s.included_column_names, s.sync_key_names, s.use_stream_lobs, s.use_capture_lobs, s.use_capture_old_data, s.use_handle_key_updates, s.stream_row, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger t
USING (
    SELECT
        'mopobservation_counters' AS trigger_id,
        null AS source_catalog_name,
        null AS source_schema_name,
        'mopobservation_counters' AS source_table_name,
        'counters' AS channel_id,
        'reload' AS reload_channel_id,
        1 AS sync_on_update,
        1 AS sync_on_insert,
        0 AS sync_on_delete,
        0 AS sync_on_incoming_batch,
        null AS name_for_update_trigger,
        null AS name_for_insert_trigger,
        null AS name_for_delete_trigger,
        null AS sync_on_update_condition,
        null AS sync_on_insert_condition,
        null AS sync_on_delete_condition,
        null AS custom_before_update_text,
        null AS custom_before_insert_text,
        null AS custom_before_delete_text,
        null AS custom_on_update_text,
        null AS custom_on_insert_text,
        null AS custom_on_delete_text,
        null AS external_select,
        null AS tx_id_expression,
        null AS channel_expression,
        null AS excluded_column_names,
        null AS included_column_names,
        null AS sync_key_names,
        0 AS use_stream_lobs,
        0 AS use_capture_lobs,
        1 AS use_capture_old_data,
        0 AS use_handle_key_updates,
        0 AS stream_row,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_catalog_name = s.source_catalog_name,
        t.source_schema_name = s.source_schema_name,
        t.source_table_name = s.source_table_name,
        t.channel_id = s.channel_id,
        t.reload_channel_id = s.reload_channel_id,
        t.sync_on_update = s.sync_on_update,
        t.sync_on_insert = s.sync_on_insert,
        t.sync_on_delete = s.sync_on_delete,
        t.sync_on_incoming_batch = s.sync_on_incoming_batch,
        t.name_for_update_trigger = s.name_for_update_trigger,
        t.name_for_insert_trigger = s.name_for_insert_trigger,
        t.name_for_delete_trigger = s.name_for_delete_trigger,
        t.sync_on_update_condition = s.sync_on_update_condition,
        t.sync_on_insert_condition = s.sync_on_insert_condition,
        t.sync_on_delete_condition = s.sync_on_delete_condition,
        t.custom_before_update_text = s.custom_before_update_text,
        t.custom_before_insert_text = s.custom_before_insert_text,
        t.custom_before_delete_text = s.custom_before_delete_text,
        t.custom_on_update_text = s.custom_on_update_text,
        t.custom_on_insert_text = s.custom_on_insert_text,
        t.custom_on_delete_text = s.custom_on_delete_text,
        t.external_select = s.external_select,
        t.tx_id_expression = s.tx_id_expression,
        t.channel_expression = s.channel_expression,
        t.excluded_column_names = s.excluded_column_names,
        t.included_column_names = s.included_column_names,
        t.sync_key_names = s.sync_key_names,
        t.use_stream_lobs = s.use_stream_lobs,
        t.use_capture_lobs = s.use_capture_lobs,
        t.use_capture_old_data = s.use_capture_old_data,
        t.use_handle_key_updates = s.use_handle_key_updates,
        t.stream_row = s.stream_row,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.source_catalog_name, s.source_schema_name, s.source_table_name, s.channel_id, s.reload_channel_id, s.sync_on_update, s.sync_on_insert, s.sync_on_delete, s.sync_on_incoming_batch, s.name_for_update_trigger, s.name_for_insert_trigger, s.name_for_delete_trigger, s.sync_on_update_condition, s.sync_on_insert_condition, s.sync_on_delete_condition, s.custom_before_update_text, s.custom_before_insert_text, s.custom_before_delete_text, s.custom_on_update_text, s.custom_on_insert_text, s.custom_on_delete_text, s.external_select, s.tx_id_expression, s.channel_expression, s.excluded_column_names, s.included_column_names, s.sync_key_names, s.use_stream_lobs, s.use_capture_lobs, s.use_capture_old_data, s.use_handle_key_updates, s.stream_row, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger t
USING (
    SELECT
        'mopobservationcodes' AS trigger_id,
        null AS source_catalog_name,
        null AS source_schema_name,
        'mopobservationcodes' AS source_table_name,
        'codes' AS channel_id,
        'reload' AS reload_channel_id,
        1 AS sync_on_update,
        1 AS sync_on_insert,
        1 AS sync_on_delete,
        1 AS sync_on_incoming_batch,
        null AS name_for_update_trigger,
        null AS name_for_insert_trigger,
        null AS name_for_delete_trigger,
        null AS sync_on_update_condition,
        null AS sync_on_insert_condition,
        null AS sync_on_delete_condition,
        null AS custom_before_update_text,
        null AS custom_before_insert_text,
        null AS custom_before_delete_text,
        null AS custom_on_update_text,
        null AS custom_on_insert_text,
        null AS custom_on_delete_text,
        null AS external_select,
        null AS tx_id_expression,
        null AS channel_expression,
        null AS excluded_column_names,
        null AS included_column_names,
        null AS sync_key_names,
        0 AS use_stream_lobs,
        0 AS use_capture_lobs,
        1 AS use_capture_old_data,
        0 AS use_handle_key_updates,
        0 AS stream_row,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_catalog_name = s.source_catalog_name,
        t.source_schema_name = s.source_schema_name,
        t.source_table_name = s.source_table_name,
        t.channel_id = s.channel_id,
        t.reload_channel_id = s.reload_channel_id,
        t.sync_on_update = s.sync_on_update,
        t.sync_on_insert = s.sync_on_insert,
        t.sync_on_delete = s.sync_on_delete,
        t.sync_on_incoming_batch = s.sync_on_incoming_batch,
        t.name_for_update_trigger = s.name_for_update_trigger,
        t.name_for_insert_trigger = s.name_for_insert_trigger,
        t.name_for_delete_trigger = s.name_for_delete_trigger,
        t.sync_on_update_condition = s.sync_on_update_condition,
        t.sync_on_insert_condition = s.sync_on_insert_condition,
        t.sync_on_delete_condition = s.sync_on_delete_condition,
        t.custom_before_update_text = s.custom_before_update_text,
        t.custom_before_insert_text = s.custom_before_insert_text,
        t.custom_before_delete_text = s.custom_before_delete_text,
        t.custom_on_update_text = s.custom_on_update_text,
        t.custom_on_insert_text = s.custom_on_insert_text,
        t.custom_on_delete_text = s.custom_on_delete_text,
        t.external_select = s.external_select,
        t.tx_id_expression = s.tx_id_expression,
        t.channel_expression = s.channel_expression,
        t.excluded_column_names = s.excluded_column_names,
        t.included_column_names = s.included_column_names,
        t.sync_key_names = s.sync_key_names,
        t.use_stream_lobs = s.use_stream_lobs,
        t.use_capture_lobs = s.use_capture_lobs,
        t.use_capture_old_data = s.use_capture_old_data,
        t.use_handle_key_updates = s.use_handle_key_updates,
        t.stream_row = s.stream_row,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.source_catalog_name, s.source_schema_name, s.source_table_name, s.channel_id, s.reload_channel_id, s.sync_on_update, s.sync_on_insert, s.sync_on_delete, s.sync_on_incoming_batch, s.name_for_update_trigger, s.name_for_insert_trigger, s.name_for_delete_trigger, s.sync_on_update_condition, s.sync_on_insert_condition, s.sync_on_delete_condition, s.custom_before_update_text, s.custom_before_insert_text, s.custom_before_delete_text, s.custom_on_update_text, s.custom_on_insert_text, s.custom_on_delete_text, s.external_select, s.tx_id_expression, s.channel_expression, s.excluded_column_names, s.included_column_names, s.sync_key_names, s.use_stream_lobs, s.use_capture_lobs, s.use_capture_old_data, s.use_handle_key_updates, s.stream_row, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger t
USING (
    SELECT
        'moptypes' AS trigger_id,
        null AS source_catalog_name,
        null AS source_schema_name,
        'moptypes' AS source_table_name,
        'codes' AS channel_id,
        'reload' AS reload_channel_id,
        1 AS sync_on_update,
        1 AS sync_on_insert,
        1 AS sync_on_delete,
        1 AS sync_on_incoming_batch,
        null AS name_for_update_trigger,
        null AS name_for_insert_trigger,
        null AS name_for_delete_trigger,
        null AS sync_on_update_condition,
        null AS sync_on_insert_condition,
        null AS sync_on_delete_condition,
        null AS custom_before_update_text,
        null AS custom_before_insert_text,
        null AS custom_before_delete_text,
        null AS custom_on_update_text,
        null AS custom_on_insert_text,
        null AS custom_on_delete_text,
        null AS external_select,
        null AS tx_id_expression,
        null AS channel_expression,
        null AS excluded_column_names,
        null AS included_column_names,
        null AS sync_key_names,
        0 AS use_stream_lobs,
        0 AS use_capture_lobs,
        1 AS use_capture_old_data,
        0 AS use_handle_key_updates,
        0 AS stream_row,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_catalog_name = s.source_catalog_name,
        t.source_schema_name = s.source_schema_name,
        t.source_table_name = s.source_table_name,
        t.channel_id = s.channel_id,
        t.reload_channel_id = s.reload_channel_id,
        t.sync_on_update = s.sync_on_update,
        t.sync_on_insert = s.sync_on_insert,
        t.sync_on_delete = s.sync_on_delete,
        t.sync_on_incoming_batch = s.sync_on_incoming_batch,
        t.name_for_update_trigger = s.name_for_update_trigger,
        t.name_for_insert_trigger = s.name_for_insert_trigger,
        t.name_for_delete_trigger = s.name_for_delete_trigger,
        t.sync_on_update_condition = s.sync_on_update_condition,
        t.sync_on_insert_condition = s.sync_on_insert_condition,
        t.sync_on_delete_condition = s.sync_on_delete_condition,
        t.custom_before_update_text = s.custom_before_update_text,
        t.custom_before_insert_text = s.custom_before_insert_text,
        t.custom_before_delete_text = s.custom_before_delete_text,
        t.custom_on_update_text = s.custom_on_update_text,
        t.custom_on_insert_text = s.custom_on_insert_text,
        t.custom_on_delete_text = s.custom_on_delete_text,
        t.external_select = s.external_select,
        t.tx_id_expression = s.tx_id_expression,
        t.channel_expression = s.channel_expression,
        t.excluded_column_names = s.excluded_column_names,
        t.included_column_names = s.included_column_names,
        t.sync_key_names = s.sync_key_names,
        t.use_stream_lobs = s.use_stream_lobs,
        t.use_capture_lobs = s.use_capture_lobs,
        t.use_capture_old_data = s.use_capture_old_data,
        t.use_handle_key_updates = s.use_handle_key_updates,
        t.stream_row = s.stream_row,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.source_catalog_name, s.source_schema_name, s.source_table_name, s.channel_id, s.reload_channel_id, s.sync_on_update, s.sync_on_insert, s.sync_on_delete, s.sync_on_incoming_batch, s.name_for_update_trigger, s.name_for_insert_trigger, s.name_for_delete_trigger, s.sync_on_update_condition, s.sync_on_insert_condition, s.sync_on_delete_condition, s.custom_before_update_text, s.custom_before_insert_text, s.custom_before_delete_text, s.custom_on_update_text, s.custom_on_insert_text, s.custom_on_delete_text, s.external_select, s.tx_id_expression, s.channel_expression, s.excluded_column_names, s.included_column_names, s.sync_key_names, s.use_stream_lobs, s.use_capture_lobs, s.use_capture_old_data, s.use_handle_key_updates, s.stream_row, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger t
USING (
    SELECT
        'obe_cardme' AS trigger_id,
        null AS source_catalog_name,
        null AS source_schema_name,
        'obe_cardme' AS source_table_name,
        'obe' AS channel_id,
        'reload' AS reload_channel_id,
        1 AS sync_on_update,
        1 AS sync_on_insert,
        1 AS sync_on_delete,
        1 AS sync_on_incoming_batch,
        null AS name_for_update_trigger,
        null AS name_for_insert_trigger,
        null AS name_for_delete_trigger,
        null AS sync_on_update_condition,
        null AS sync_on_insert_condition,
        null AS sync_on_delete_condition,
        null AS custom_before_update_text,
        null AS custom_before_insert_text,
        null AS custom_before_delete_text,
        null AS custom_on_update_text,
        null AS custom_on_insert_text,
        null AS custom_on_delete_text,
        null AS external_select,
        null AS tx_id_expression,
        null AS channel_expression,
        null AS excluded_column_names,
        null AS included_column_names,
        null AS sync_key_names,
        0 AS use_stream_lobs,
        0 AS use_capture_lobs,
        1 AS use_capture_old_data,
        0 AS use_handle_key_updates,
        0 AS stream_row,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_catalog_name = s.source_catalog_name,
        t.source_schema_name = s.source_schema_name,
        t.source_table_name = s.source_table_name,
        t.channel_id = s.channel_id,
        t.reload_channel_id = s.reload_channel_id,
        t.sync_on_update = s.sync_on_update,
        t.sync_on_insert = s.sync_on_insert,
        t.sync_on_delete = s.sync_on_delete,
        t.sync_on_incoming_batch = s.sync_on_incoming_batch,
        t.name_for_update_trigger = s.name_for_update_trigger,
        t.name_for_insert_trigger = s.name_for_insert_trigger,
        t.name_for_delete_trigger = s.name_for_delete_trigger,
        t.sync_on_update_condition = s.sync_on_update_condition,
        t.sync_on_insert_condition = s.sync_on_insert_condition,
        t.sync_on_delete_condition = s.sync_on_delete_condition,
        t.custom_before_update_text = s.custom_before_update_text,
        t.custom_before_insert_text = s.custom_before_insert_text,
        t.custom_before_delete_text = s.custom_before_delete_text,
        t.custom_on_update_text = s.custom_on_update_text,
        t.custom_on_insert_text = s.custom_on_insert_text,
        t.custom_on_delete_text = s.custom_on_delete_text,
        t.external_select = s.external_select,
        t.tx_id_expression = s.tx_id_expression,
        t.channel_expression = s.channel_expression,
        t.excluded_column_names = s.excluded_column_names,
        t.included_column_names = s.included_column_names,
        t.sync_key_names = s.sync_key_names,
        t.use_stream_lobs = s.use_stream_lobs,
        t.use_capture_lobs = s.use_capture_lobs,
        t.use_capture_old_data = s.use_capture_old_data,
        t.use_handle_key_updates = s.use_handle_key_updates,
        t.stream_row = s.stream_row,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.source_catalog_name, s.source_schema_name, s.source_table_name, s.channel_id, s.reload_channel_id, s.sync_on_update, s.sync_on_insert, s.sync_on_delete, s.sync_on_incoming_batch, s.name_for_update_trigger, s.name_for_insert_trigger, s.name_for_delete_trigger, s.sync_on_update_condition, s.sync_on_insert_condition, s.sync_on_delete_condition, s.custom_before_update_text, s.custom_before_insert_text, s.custom_before_delete_text, s.custom_on_update_text, s.custom_on_insert_text, s.custom_on_delete_text, s.external_select, s.tx_id_expression, s.channel_expression, s.excluded_column_names, s.included_column_names, s.sync_key_names, s.use_stream_lobs, s.use_capture_lobs, s.use_capture_old_data, s.use_handle_key_updates, s.stream_row, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger t
USING (
    SELECT
        'obe_issuers' AS trigger_id,
        null AS source_catalog_name,
        null AS source_schema_name,
        'obe_issuers' AS source_table_name,
        'obe' AS channel_id,
        'reload' AS reload_channel_id,
        1 AS sync_on_update,
        1 AS sync_on_insert,
        1 AS sync_on_delete,
        1 AS sync_on_incoming_batch,
        null AS name_for_update_trigger,
        null AS name_for_insert_trigger,
        null AS name_for_delete_trigger,
        null AS sync_on_update_condition,
        null AS sync_on_insert_condition,
        null AS sync_on_delete_condition,
        null AS custom_before_update_text,
        null AS custom_before_insert_text,
        null AS custom_before_delete_text,
        null AS custom_on_update_text,
        null AS custom_on_insert_text,
        null AS custom_on_delete_text,
        null AS external_select,
        null AS tx_id_expression,
        null AS channel_expression,
        null AS excluded_column_names,
        null AS included_column_names,
        null AS sync_key_names,
        0 AS use_stream_lobs,
        0 AS use_capture_lobs,
        1 AS use_capture_old_data,
        0 AS use_handle_key_updates,
        0 AS stream_row,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_catalog_name = s.source_catalog_name,
        t.source_schema_name = s.source_schema_name,
        t.source_table_name = s.source_table_name,
        t.channel_id = s.channel_id,
        t.reload_channel_id = s.reload_channel_id,
        t.sync_on_update = s.sync_on_update,
        t.sync_on_insert = s.sync_on_insert,
        t.sync_on_delete = s.sync_on_delete,
        t.sync_on_incoming_batch = s.sync_on_incoming_batch,
        t.name_for_update_trigger = s.name_for_update_trigger,
        t.name_for_insert_trigger = s.name_for_insert_trigger,
        t.name_for_delete_trigger = s.name_for_delete_trigger,
        t.sync_on_update_condition = s.sync_on_update_condition,
        t.sync_on_insert_condition = s.sync_on_insert_condition,
        t.sync_on_delete_condition = s.sync_on_delete_condition,
        t.custom_before_update_text = s.custom_before_update_text,
        t.custom_before_insert_text = s.custom_before_insert_text,
        t.custom_before_delete_text = s.custom_before_delete_text,
        t.custom_on_update_text = s.custom_on_update_text,
        t.custom_on_insert_text = s.custom_on_insert_text,
        t.custom_on_delete_text = s.custom_on_delete_text,
        t.external_select = s.external_select,
        t.tx_id_expression = s.tx_id_expression,
        t.channel_expression = s.channel_expression,
        t.excluded_column_names = s.excluded_column_names,
        t.included_column_names = s.included_column_names,
        t.sync_key_names = s.sync_key_names,
        t.use_stream_lobs = s.use_stream_lobs,
        t.use_capture_lobs = s.use_capture_lobs,
        t.use_capture_old_data = s.use_capture_old_data,
        t.use_handle_key_updates = s.use_handle_key_updates,
        t.stream_row = s.stream_row,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.source_catalog_name, s.source_schema_name, s.source_table_name, s.channel_id, s.reload_channel_id, s.sync_on_update, s.sync_on_insert, s.sync_on_delete, s.sync_on_incoming_batch, s.name_for_update_trigger, s.name_for_insert_trigger, s.name_for_delete_trigger, s.sync_on_update_condition, s.sync_on_insert_condition, s.sync_on_delete_condition, s.custom_before_update_text, s.custom_before_insert_text, s.custom_before_delete_text, s.custom_on_update_text, s.custom_on_insert_text, s.custom_on_delete_text, s.external_select, s.tx_id_expression, s.channel_expression, s.excluded_column_names, s.included_column_names, s.sync_key_names, s.use_stream_lobs, s.use_capture_lobs, s.use_capture_old_data, s.use_handle_key_updates, s.stream_row, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger t
USING (
    SELECT
        'obe_models' AS trigger_id,
        null AS source_catalog_name,
        null AS source_schema_name,
        'obe_models' AS source_table_name,
        'obe' AS channel_id,
        'reload' AS reload_channel_id,
        1 AS sync_on_update,
        1 AS sync_on_insert,
        1 AS sync_on_delete,
        1 AS sync_on_incoming_batch,
        null AS name_for_update_trigger,
        null AS name_for_insert_trigger,
        null AS name_for_delete_trigger,
        null AS sync_on_update_condition,
        null AS sync_on_insert_condition,
        null AS sync_on_delete_condition,
        null AS custom_before_update_text,
        null AS custom_before_insert_text,
        null AS custom_before_delete_text,
        null AS custom_on_update_text,
        null AS custom_on_insert_text,
        null AS custom_on_delete_text,
        null AS external_select,
        null AS tx_id_expression,
        null AS channel_expression,
        null AS excluded_column_names,
        null AS included_column_names,
        null AS sync_key_names,
        0 AS use_stream_lobs,
        0 AS use_capture_lobs,
        1 AS use_capture_old_data,
        0 AS use_handle_key_updates,
        0 AS stream_row,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_catalog_name = s.source_catalog_name,
        t.source_schema_name = s.source_schema_name,
        t.source_table_name = s.source_table_name,
        t.channel_id = s.channel_id,
        t.reload_channel_id = s.reload_channel_id,
        t.sync_on_update = s.sync_on_update,
        t.sync_on_insert = s.sync_on_insert,
        t.sync_on_delete = s.sync_on_delete,
        t.sync_on_incoming_batch = s.sync_on_incoming_batch,
        t.name_for_update_trigger = s.name_for_update_trigger,
        t.name_for_insert_trigger = s.name_for_insert_trigger,
        t.name_for_delete_trigger = s.name_for_delete_trigger,
        t.sync_on_update_condition = s.sync_on_update_condition,
        t.sync_on_insert_condition = s.sync_on_insert_condition,
        t.sync_on_delete_condition = s.sync_on_delete_condition,
        t.custom_before_update_text = s.custom_before_update_text,
        t.custom_before_insert_text = s.custom_before_insert_text,
        t.custom_before_delete_text = s.custom_before_delete_text,
        t.custom_on_update_text = s.custom_on_update_text,
        t.custom_on_insert_text = s.custom_on_insert_text,
        t.custom_on_delete_text = s.custom_on_delete_text,
        t.external_select = s.external_select,
        t.tx_id_expression = s.tx_id_expression,
        t.channel_expression = s.channel_expression,
        t.excluded_column_names = s.excluded_column_names,
        t.included_column_names = s.included_column_names,
        t.sync_key_names = s.sync_key_names,
        t.use_stream_lobs = s.use_stream_lobs,
        t.use_capture_lobs = s.use_capture_lobs,
        t.use_capture_old_data = s.use_capture_old_data,
        t.use_handle_key_updates = s.use_handle_key_updates,
        t.stream_row = s.stream_row,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.source_catalog_name, s.source_schema_name, s.source_table_name, s.channel_id, s.reload_channel_id, s.sync_on_update, s.sync_on_insert, s.sync_on_delete, s.sync_on_incoming_batch, s.name_for_update_trigger, s.name_for_insert_trigger, s.name_for_delete_trigger, s.sync_on_update_condition, s.sync_on_insert_condition, s.sync_on_delete_condition, s.custom_before_update_text, s.custom_before_insert_text, s.custom_before_delete_text, s.custom_on_update_text, s.custom_on_insert_text, s.custom_on_delete_text, s.external_select, s.tx_id_expression, s.channel_expression, s.excluded_column_names, s.included_column_names, s.sync_key_names, s.use_stream_lobs, s.use_capture_lobs, s.use_capture_old_data, s.use_handle_key_updates, s.stream_row, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger t
USING (
    SELECT
        'obu_data' AS trigger_id,
        null AS source_catalog_name,
        null AS source_schema_name,
        'obu_data' AS source_table_name,
        'transactions' AS channel_id,
        'reload' AS reload_channel_id,
        1 AS sync_on_update,
        1 AS sync_on_insert,
        0 AS sync_on_delete,
        0 AS sync_on_incoming_batch,
        null AS name_for_update_trigger,
        null AS name_for_insert_trigger,
        null AS name_for_delete_trigger,
        null AS sync_on_update_condition,
        null AS sync_on_insert_condition,
        null AS sync_on_delete_condition,
        null AS custom_before_update_text,
        null AS custom_before_insert_text,
        null AS custom_before_delete_text,
        null AS custom_on_update_text,
        null AS custom_on_insert_text,
        null AS custom_on_delete_text,
        null AS external_select,
        null AS tx_id_expression,
        null AS channel_expression,
        null AS excluded_column_names,
        null AS included_column_names,
        null AS sync_key_names,
        0 AS use_stream_lobs,
        0 AS use_capture_lobs,
        1 AS use_capture_old_data,
        0 AS use_handle_key_updates,
        0 AS stream_row,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_catalog_name = s.source_catalog_name,
        t.source_schema_name = s.source_schema_name,
        t.source_table_name = s.source_table_name,
        t.channel_id = s.channel_id,
        t.reload_channel_id = s.reload_channel_id,
        t.sync_on_update = s.sync_on_update,
        t.sync_on_insert = s.sync_on_insert,
        t.sync_on_delete = s.sync_on_delete,
        t.sync_on_incoming_batch = s.sync_on_incoming_batch,
        t.name_for_update_trigger = s.name_for_update_trigger,
        t.name_for_insert_trigger = s.name_for_insert_trigger,
        t.name_for_delete_trigger = s.name_for_delete_trigger,
        t.sync_on_update_condition = s.sync_on_update_condition,
        t.sync_on_insert_condition = s.sync_on_insert_condition,
        t.sync_on_delete_condition = s.sync_on_delete_condition,
        t.custom_before_update_text = s.custom_before_update_text,
        t.custom_before_insert_text = s.custom_before_insert_text,
        t.custom_before_delete_text = s.custom_before_delete_text,
        t.custom_on_update_text = s.custom_on_update_text,
        t.custom_on_insert_text = s.custom_on_insert_text,
        t.custom_on_delete_text = s.custom_on_delete_text,
        t.external_select = s.external_select,
        t.tx_id_expression = s.tx_id_expression,
        t.channel_expression = s.channel_expression,
        t.excluded_column_names = s.excluded_column_names,
        t.included_column_names = s.included_column_names,
        t.sync_key_names = s.sync_key_names,
        t.use_stream_lobs = s.use_stream_lobs,
        t.use_capture_lobs = s.use_capture_lobs,
        t.use_capture_old_data = s.use_capture_old_data,
        t.use_handle_key_updates = s.use_handle_key_updates,
        t.stream_row = s.stream_row,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.source_catalog_name, s.source_schema_name, s.source_table_name, s.channel_id, s.reload_channel_id, s.sync_on_update, s.sync_on_insert, s.sync_on_delete, s.sync_on_incoming_batch, s.name_for_update_trigger, s.name_for_insert_trigger, s.name_for_delete_trigger, s.sync_on_update_condition, s.sync_on_insert_condition, s.sync_on_delete_condition, s.custom_before_update_text, s.custom_before_insert_text, s.custom_before_delete_text, s.custom_on_update_text, s.custom_on_insert_text, s.custom_on_delete_text, s.external_select, s.tx_id_expression, s.channel_expression, s.excluded_column_names, s.included_column_names, s.sync_key_names, s.use_stream_lobs, s.use_capture_lobs, s.use_capture_old_data, s.use_handle_key_updates, s.stream_row, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger t
USING (
    SELECT
        'operation_counters' AS trigger_id,
        null AS source_catalog_name,
        null AS source_schema_name,
        'operation_counters' AS source_table_name,
        'counters' AS channel_id,
        'reload' AS reload_channel_id,
        1 AS sync_on_update,
        1 AS sync_on_insert,
        0 AS sync_on_delete,
        0 AS sync_on_incoming_batch,
        null AS name_for_update_trigger,
        null AS name_for_insert_trigger,
        null AS name_for_delete_trigger,
        null AS sync_on_update_condition,
        null AS sync_on_insert_condition,
        null AS sync_on_delete_condition,
        null AS custom_before_update_text,
        null AS custom_before_insert_text,
        null AS custom_before_delete_text,
        null AS custom_on_update_text,
        null AS custom_on_insert_text,
        null AS custom_on_delete_text,
        null AS external_select,
        null AS tx_id_expression,
        null AS channel_expression,
        null AS excluded_column_names,
        null AS included_column_names,
        null AS sync_key_names,
        0 AS use_stream_lobs,
        0 AS use_capture_lobs,
        1 AS use_capture_old_data,
        0 AS use_handle_key_updates,
        0 AS stream_row,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_catalog_name = s.source_catalog_name,
        t.source_schema_name = s.source_schema_name,
        t.source_table_name = s.source_table_name,
        t.channel_id = s.channel_id,
        t.reload_channel_id = s.reload_channel_id,
        t.sync_on_update = s.sync_on_update,
        t.sync_on_insert = s.sync_on_insert,
        t.sync_on_delete = s.sync_on_delete,
        t.sync_on_incoming_batch = s.sync_on_incoming_batch,
        t.name_for_update_trigger = s.name_for_update_trigger,
        t.name_for_insert_trigger = s.name_for_insert_trigger,
        t.name_for_delete_trigger = s.name_for_delete_trigger,
        t.sync_on_update_condition = s.sync_on_update_condition,
        t.sync_on_insert_condition = s.sync_on_insert_condition,
        t.sync_on_delete_condition = s.sync_on_delete_condition,
        t.custom_before_update_text = s.custom_before_update_text,
        t.custom_before_insert_text = s.custom_before_insert_text,
        t.custom_before_delete_text = s.custom_before_delete_text,
        t.custom_on_update_text = s.custom_on_update_text,
        t.custom_on_insert_text = s.custom_on_insert_text,
        t.custom_on_delete_text = s.custom_on_delete_text,
        t.external_select = s.external_select,
        t.tx_id_expression = s.tx_id_expression,
        t.channel_expression = s.channel_expression,
        t.excluded_column_names = s.excluded_column_names,
        t.included_column_names = s.included_column_names,
        t.sync_key_names = s.sync_key_names,
        t.use_stream_lobs = s.use_stream_lobs,
        t.use_capture_lobs = s.use_capture_lobs,
        t.use_capture_old_data = s.use_capture_old_data,
        t.use_handle_key_updates = s.use_handle_key_updates,
        t.stream_row = s.stream_row,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.source_catalog_name, s.source_schema_name, s.source_table_name, s.channel_id, s.reload_channel_id, s.sync_on_update, s.sync_on_insert, s.sync_on_delete, s.sync_on_incoming_batch, s.name_for_update_trigger, s.name_for_insert_trigger, s.name_for_delete_trigger, s.sync_on_update_condition, s.sync_on_insert_condition, s.sync_on_delete_condition, s.custom_before_update_text, s.custom_before_insert_text, s.custom_before_delete_text, s.custom_on_update_text, s.custom_on_insert_text, s.custom_on_delete_text, s.external_select, s.tx_id_expression, s.channel_expression, s.excluded_column_names, s.included_column_names, s.sync_key_names, s.use_stream_lobs, s.use_capture_lobs, s.use_capture_old_data, s.use_handle_key_updates, s.stream_row, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger t
USING (
    SELECT
        'operationcodes' AS trigger_id,
        null AS source_catalog_name,
        null AS source_schema_name,
        'operationcodes' AS source_table_name,
        'codes' AS channel_id,
        'reload' AS reload_channel_id,
        1 AS sync_on_update,
        1 AS sync_on_insert,
        1 AS sync_on_delete,
        1 AS sync_on_incoming_batch,
        null AS name_for_update_trigger,
        null AS name_for_insert_trigger,
        null AS name_for_delete_trigger,
        null AS sync_on_update_condition,
        null AS sync_on_insert_condition,
        null AS sync_on_delete_condition,
        null AS custom_before_update_text,
        null AS custom_before_insert_text,
        null AS custom_before_delete_text,
        null AS custom_on_update_text,
        null AS custom_on_insert_text,
        null AS custom_on_delete_text,
        null AS external_select,
        null AS tx_id_expression,
        null AS channel_expression,
        null AS excluded_column_names,
        null AS included_column_names,
        null AS sync_key_names,
        0 AS use_stream_lobs,
        0 AS use_capture_lobs,
        1 AS use_capture_old_data,
        0 AS use_handle_key_updates,
        0 AS stream_row,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_catalog_name = s.source_catalog_name,
        t.source_schema_name = s.source_schema_name,
        t.source_table_name = s.source_table_name,
        t.channel_id = s.channel_id,
        t.reload_channel_id = s.reload_channel_id,
        t.sync_on_update = s.sync_on_update,
        t.sync_on_insert = s.sync_on_insert,
        t.sync_on_delete = s.sync_on_delete,
        t.sync_on_incoming_batch = s.sync_on_incoming_batch,
        t.name_for_update_trigger = s.name_for_update_trigger,
        t.name_for_insert_trigger = s.name_for_insert_trigger,
        t.name_for_delete_trigger = s.name_for_delete_trigger,
        t.sync_on_update_condition = s.sync_on_update_condition,
        t.sync_on_insert_condition = s.sync_on_insert_condition,
        t.sync_on_delete_condition = s.sync_on_delete_condition,
        t.custom_before_update_text = s.custom_before_update_text,
        t.custom_before_insert_text = s.custom_before_insert_text,
        t.custom_before_delete_text = s.custom_before_delete_text,
        t.custom_on_update_text = s.custom_on_update_text,
        t.custom_on_insert_text = s.custom_on_insert_text,
        t.custom_on_delete_text = s.custom_on_delete_text,
        t.external_select = s.external_select,
        t.tx_id_expression = s.tx_id_expression,
        t.channel_expression = s.channel_expression,
        t.excluded_column_names = s.excluded_column_names,
        t.included_column_names = s.included_column_names,
        t.sync_key_names = s.sync_key_names,
        t.use_stream_lobs = s.use_stream_lobs,
        t.use_capture_lobs = s.use_capture_lobs,
        t.use_capture_old_data = s.use_capture_old_data,
        t.use_handle_key_updates = s.use_handle_key_updates,
        t.stream_row = s.stream_row,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.source_catalog_name, s.source_schema_name, s.source_table_name, s.channel_id, s.reload_channel_id, s.sync_on_update, s.sync_on_insert, s.sync_on_delete, s.sync_on_incoming_batch, s.name_for_update_trigger, s.name_for_insert_trigger, s.name_for_delete_trigger, s.sync_on_update_condition, s.sync_on_insert_condition, s.sync_on_delete_condition, s.custom_before_update_text, s.custom_before_insert_text, s.custom_before_delete_text, s.custom_on_update_text, s.custom_on_insert_text, s.custom_on_delete_text, s.external_select, s.tx_id_expression, s.channel_expression, s.excluded_column_names, s.included_column_names, s.sync_key_names, s.use_stream_lobs, s.use_capture_lobs, s.use_capture_old_data, s.use_handle_key_updates, s.stream_row, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger t
USING (
    SELECT
        'parameterinfo' AS trigger_id,
        null AS source_catalog_name,
        null AS source_schema_name,
        'parameterinfo' AS source_table_name,
        'parameters' AS channel_id,
        'reload' AS reload_channel_id,
        1 AS sync_on_update,
        1 AS sync_on_insert,
        1 AS sync_on_delete,
        1 AS sync_on_incoming_batch,
        null AS name_for_update_trigger,
        null AS name_for_insert_trigger,
        null AS name_for_delete_trigger,
        null AS sync_on_update_condition,
        null AS sync_on_insert_condition,
        null AS sync_on_delete_condition,
        null AS custom_before_update_text,
        null AS custom_before_insert_text,
        null AS custom_before_delete_text,
        null AS custom_on_update_text,
        null AS custom_on_insert_text,
        null AS custom_on_delete_text,
        null AS external_select,
        null AS tx_id_expression,
        null AS channel_expression,
        null AS excluded_column_names,
        null AS included_column_names,
        null AS sync_key_names,
        0 AS use_stream_lobs,
        0 AS use_capture_lobs,
        1 AS use_capture_old_data,
        0 AS use_handle_key_updates,
        0 AS stream_row,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_catalog_name = s.source_catalog_name,
        t.source_schema_name = s.source_schema_name,
        t.source_table_name = s.source_table_name,
        t.channel_id = s.channel_id,
        t.reload_channel_id = s.reload_channel_id,
        t.sync_on_update = s.sync_on_update,
        t.sync_on_insert = s.sync_on_insert,
        t.sync_on_delete = s.sync_on_delete,
        t.sync_on_incoming_batch = s.sync_on_incoming_batch,
        t.name_for_update_trigger = s.name_for_update_trigger,
        t.name_for_insert_trigger = s.name_for_insert_trigger,
        t.name_for_delete_trigger = s.name_for_delete_trigger,
        t.sync_on_update_condition = s.sync_on_update_condition,
        t.sync_on_insert_condition = s.sync_on_insert_condition,
        t.sync_on_delete_condition = s.sync_on_delete_condition,
        t.custom_before_update_text = s.custom_before_update_text,
        t.custom_before_insert_text = s.custom_before_insert_text,
        t.custom_before_delete_text = s.custom_before_delete_text,
        t.custom_on_update_text = s.custom_on_update_text,
        t.custom_on_insert_text = s.custom_on_insert_text,
        t.custom_on_delete_text = s.custom_on_delete_text,
        t.external_select = s.external_select,
        t.tx_id_expression = s.tx_id_expression,
        t.channel_expression = s.channel_expression,
        t.excluded_column_names = s.excluded_column_names,
        t.included_column_names = s.included_column_names,
        t.sync_key_names = s.sync_key_names,
        t.use_stream_lobs = s.use_stream_lobs,
        t.use_capture_lobs = s.use_capture_lobs,
        t.use_capture_old_data = s.use_capture_old_data,
        t.use_handle_key_updates = s.use_handle_key_updates,
        t.stream_row = s.stream_row,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.source_catalog_name, s.source_schema_name, s.source_table_name, s.channel_id, s.reload_channel_id, s.sync_on_update, s.sync_on_insert, s.sync_on_delete, s.sync_on_incoming_batch, s.name_for_update_trigger, s.name_for_insert_trigger, s.name_for_delete_trigger, s.sync_on_update_condition, s.sync_on_insert_condition, s.sync_on_delete_condition, s.custom_before_update_text, s.custom_before_insert_text, s.custom_before_delete_text, s.custom_on_update_text, s.custom_on_insert_text, s.custom_on_delete_text, s.external_select, s.tx_id_expression, s.channel_expression, s.excluded_column_names, s.included_column_names, s.sync_key_names, s.use_stream_lobs, s.use_capture_lobs, s.use_capture_old_data, s.use_handle_key_updates, s.stream_row, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger t
USING (
    SELECT
        'parameters' AS trigger_id,
        null AS source_catalog_name,
        null AS source_schema_name,
        'parameters' AS source_table_name,
        'parameters' AS channel_id,
        'reload' AS reload_channel_id,
        1 AS sync_on_update,
        1 AS sync_on_insert,
        1 AS sync_on_delete,
        1 AS sync_on_incoming_batch,
        null AS name_for_update_trigger,
        null AS name_for_insert_trigger,
        null AS name_for_delete_trigger,
        null AS sync_on_update_condition,
        null AS sync_on_insert_condition,
        null AS sync_on_delete_condition,
        null AS custom_before_update_text,
        null AS custom_before_insert_text,
        null AS custom_before_delete_text,
        null AS custom_on_update_text,
        null AS custom_on_insert_text,
        null AS custom_on_delete_text,
        null AS external_select,
        null AS tx_id_expression,
        null AS channel_expression,
        null AS excluded_column_names,
        null AS included_column_names,
        null AS sync_key_names,
        0 AS use_stream_lobs,
        0 AS use_capture_lobs,
        1 AS use_capture_old_data,
        0 AS use_handle_key_updates,
        0 AS stream_row,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_catalog_name = s.source_catalog_name,
        t.source_schema_name = s.source_schema_name,
        t.source_table_name = s.source_table_name,
        t.channel_id = s.channel_id,
        t.reload_channel_id = s.reload_channel_id,
        t.sync_on_update = s.sync_on_update,
        t.sync_on_insert = s.sync_on_insert,
        t.sync_on_delete = s.sync_on_delete,
        t.sync_on_incoming_batch = s.sync_on_incoming_batch,
        t.name_for_update_trigger = s.name_for_update_trigger,
        t.name_for_insert_trigger = s.name_for_insert_trigger,
        t.name_for_delete_trigger = s.name_for_delete_trigger,
        t.sync_on_update_condition = s.sync_on_update_condition,
        t.sync_on_insert_condition = s.sync_on_insert_condition,
        t.sync_on_delete_condition = s.sync_on_delete_condition,
        t.custom_before_update_text = s.custom_before_update_text,
        t.custom_before_insert_text = s.custom_before_insert_text,
        t.custom_before_delete_text = s.custom_before_delete_text,
        t.custom_on_update_text = s.custom_on_update_text,
        t.custom_on_insert_text = s.custom_on_insert_text,
        t.custom_on_delete_text = s.custom_on_delete_text,
        t.external_select = s.external_select,
        t.tx_id_expression = s.tx_id_expression,
        t.channel_expression = s.channel_expression,
        t.excluded_column_names = s.excluded_column_names,
        t.included_column_names = s.included_column_names,
        t.sync_key_names = s.sync_key_names,
        t.use_stream_lobs = s.use_stream_lobs,
        t.use_capture_lobs = s.use_capture_lobs,
        t.use_capture_old_data = s.use_capture_old_data,
        t.use_handle_key_updates = s.use_handle_key_updates,
        t.stream_row = s.stream_row,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.source_catalog_name, s.source_schema_name, s.source_table_name, s.channel_id, s.reload_channel_id, s.sync_on_update, s.sync_on_insert, s.sync_on_delete, s.sync_on_incoming_batch, s.name_for_update_trigger, s.name_for_insert_trigger, s.name_for_delete_trigger, s.sync_on_update_condition, s.sync_on_insert_condition, s.sync_on_delete_condition, s.custom_before_update_text, s.custom_before_insert_text, s.custom_before_delete_text, s.custom_on_update_text, s.custom_on_insert_text, s.custom_on_delete_text, s.external_select, s.tx_id_expression, s.channel_expression, s.excluded_column_names, s.included_column_names, s.sync_key_names, s.use_stream_lobs, s.use_capture_lobs, s.use_capture_old_data, s.use_handle_key_updates, s.stream_row, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger t
USING (
    SELECT
        'passageobservation_counters' AS trigger_id,
        null AS source_catalog_name,
        null AS source_schema_name,
        'passageobservation_counters' AS source_table_name,
        'counters' AS channel_id,
        'reload' AS reload_channel_id,
        1 AS sync_on_update,
        1 AS sync_on_insert,
        0 AS sync_on_delete,
        0 AS sync_on_incoming_batch,
        null AS name_for_update_trigger,
        null AS name_for_insert_trigger,
        null AS name_for_delete_trigger,
        null AS sync_on_update_condition,
        null AS sync_on_insert_condition,
        null AS sync_on_delete_condition,
        null AS custom_before_update_text,
        null AS custom_before_insert_text,
        null AS custom_before_delete_text,
        null AS custom_on_update_text,
        null AS custom_on_insert_text,
        null AS custom_on_delete_text,
        null AS external_select,
        null AS tx_id_expression,
        null AS channel_expression,
        null AS excluded_column_names,
        null AS included_column_names,
        null AS sync_key_names,
        0 AS use_stream_lobs,
        0 AS use_capture_lobs,
        1 AS use_capture_old_data,
        0 AS use_handle_key_updates,
        0 AS stream_row,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_catalog_name = s.source_catalog_name,
        t.source_schema_name = s.source_schema_name,
        t.source_table_name = s.source_table_name,
        t.channel_id = s.channel_id,
        t.reload_channel_id = s.reload_channel_id,
        t.sync_on_update = s.sync_on_update,
        t.sync_on_insert = s.sync_on_insert,
        t.sync_on_delete = s.sync_on_delete,
        t.sync_on_incoming_batch = s.sync_on_incoming_batch,
        t.name_for_update_trigger = s.name_for_update_trigger,
        t.name_for_insert_trigger = s.name_for_insert_trigger,
        t.name_for_delete_trigger = s.name_for_delete_trigger,
        t.sync_on_update_condition = s.sync_on_update_condition,
        t.sync_on_insert_condition = s.sync_on_insert_condition,
        t.sync_on_delete_condition = s.sync_on_delete_condition,
        t.custom_before_update_text = s.custom_before_update_text,
        t.custom_before_insert_text = s.custom_before_insert_text,
        t.custom_before_delete_text = s.custom_before_delete_text,
        t.custom_on_update_text = s.custom_on_update_text,
        t.custom_on_insert_text = s.custom_on_insert_text,
        t.custom_on_delete_text = s.custom_on_delete_text,
        t.external_select = s.external_select,
        t.tx_id_expression = s.tx_id_expression,
        t.channel_expression = s.channel_expression,
        t.excluded_column_names = s.excluded_column_names,
        t.included_column_names = s.included_column_names,
        t.sync_key_names = s.sync_key_names,
        t.use_stream_lobs = s.use_stream_lobs,
        t.use_capture_lobs = s.use_capture_lobs,
        t.use_capture_old_data = s.use_capture_old_data,
        t.use_handle_key_updates = s.use_handle_key_updates,
        t.stream_row = s.stream_row,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.source_catalog_name, s.source_schema_name, s.source_table_name, s.channel_id, s.reload_channel_id, s.sync_on_update, s.sync_on_insert, s.sync_on_delete, s.sync_on_incoming_batch, s.name_for_update_trigger, s.name_for_insert_trigger, s.name_for_delete_trigger, s.sync_on_update_condition, s.sync_on_insert_condition, s.sync_on_delete_condition, s.custom_before_update_text, s.custom_before_insert_text, s.custom_before_delete_text, s.custom_on_update_text, s.custom_on_insert_text, s.custom_on_delete_text, s.external_select, s.tx_id_expression, s.channel_expression, s.excluded_column_names, s.included_column_names, s.sync_key_names, s.use_stream_lobs, s.use_capture_lobs, s.use_capture_old_data, s.use_handle_key_updates, s.stream_row, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger t
USING (
    SELECT
        'passageobservationcodes' AS trigger_id,
        null AS source_catalog_name,
        null AS source_schema_name,
        'passageobservationcodes' AS source_table_name,
        'codes' AS channel_id,
        'reload' AS reload_channel_id,
        1 AS sync_on_update,
        1 AS sync_on_insert,
        1 AS sync_on_delete,
        1 AS sync_on_incoming_batch,
        null AS name_for_update_trigger,
        null AS name_for_insert_trigger,
        null AS name_for_delete_trigger,
        null AS sync_on_update_condition,
        null AS sync_on_insert_condition,
        null AS sync_on_delete_condition,
        null AS custom_before_update_text,
        null AS custom_before_insert_text,
        null AS custom_before_delete_text,
        null AS custom_on_update_text,
        null AS custom_on_insert_text,
        null AS custom_on_delete_text,
        null AS external_select,
        null AS tx_id_expression,
        null AS channel_expression,
        null AS excluded_column_names,
        null AS included_column_names,
        null AS sync_key_names,
        0 AS use_stream_lobs,
        0 AS use_capture_lobs,
        1 AS use_capture_old_data,
        0 AS use_handle_key_updates,
        0 AS stream_row,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_catalog_name = s.source_catalog_name,
        t.source_schema_name = s.source_schema_name,
        t.source_table_name = s.source_table_name,
        t.channel_id = s.channel_id,
        t.reload_channel_id = s.reload_channel_id,
        t.sync_on_update = s.sync_on_update,
        t.sync_on_insert = s.sync_on_insert,
        t.sync_on_delete = s.sync_on_delete,
        t.sync_on_incoming_batch = s.sync_on_incoming_batch,
        t.name_for_update_trigger = s.name_for_update_trigger,
        t.name_for_insert_trigger = s.name_for_insert_trigger,
        t.name_for_delete_trigger = s.name_for_delete_trigger,
        t.sync_on_update_condition = s.sync_on_update_condition,
        t.sync_on_insert_condition = s.sync_on_insert_condition,
        t.sync_on_delete_condition = s.sync_on_delete_condition,
        t.custom_before_update_text = s.custom_before_update_text,
        t.custom_before_insert_text = s.custom_before_insert_text,
        t.custom_before_delete_text = s.custom_before_delete_text,
        t.custom_on_update_text = s.custom_on_update_text,
        t.custom_on_insert_text = s.custom_on_insert_text,
        t.custom_on_delete_text = s.custom_on_delete_text,
        t.external_select = s.external_select,
        t.tx_id_expression = s.tx_id_expression,
        t.channel_expression = s.channel_expression,
        t.excluded_column_names = s.excluded_column_names,
        t.included_column_names = s.included_column_names,
        t.sync_key_names = s.sync_key_names,
        t.use_stream_lobs = s.use_stream_lobs,
        t.use_capture_lobs = s.use_capture_lobs,
        t.use_capture_old_data = s.use_capture_old_data,
        t.use_handle_key_updates = s.use_handle_key_updates,
        t.stream_row = s.stream_row,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.source_catalog_name, s.source_schema_name, s.source_table_name, s.channel_id, s.reload_channel_id, s.sync_on_update, s.sync_on_insert, s.sync_on_delete, s.sync_on_incoming_batch, s.name_for_update_trigger, s.name_for_insert_trigger, s.name_for_delete_trigger, s.sync_on_update_condition, s.sync_on_insert_condition, s.sync_on_delete_condition, s.custom_before_update_text, s.custom_before_insert_text, s.custom_before_delete_text, s.custom_on_update_text, s.custom_on_insert_text, s.custom_on_delete_text, s.external_select, s.tx_id_expression, s.channel_expression, s.excluded_column_names, s.included_column_names, s.sync_key_names, s.use_stream_lobs, s.use_capture_lobs, s.use_capture_old_data, s.use_handle_key_updates, s.stream_row, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger t
USING (
    SELECT
        'productinfo' AS trigger_id,
        null AS source_catalog_name,
        null AS source_schema_name,
        'productinfo' AS source_table_name,
        'codes' AS channel_id,
        'reload' AS reload_channel_id,
        1 AS sync_on_update,
        1 AS sync_on_insert,
        1 AS sync_on_delete,
        1 AS sync_on_incoming_batch,
        null AS name_for_update_trigger,
        null AS name_for_insert_trigger,
        null AS name_for_delete_trigger,
        null AS sync_on_update_condition,
        null AS sync_on_insert_condition,
        null AS sync_on_delete_condition,
        null AS custom_before_update_text,
        null AS custom_before_insert_text,
        null AS custom_before_delete_text,
        null AS custom_on_update_text,
        null AS custom_on_insert_text,
        null AS custom_on_delete_text,
        null AS external_select,
        null AS tx_id_expression,
        null AS channel_expression,
        null AS excluded_column_names,
        null AS included_column_names,
        null AS sync_key_names,
        0 AS use_stream_lobs,
        0 AS use_capture_lobs,
        1 AS use_capture_old_data,
        0 AS use_handle_key_updates,
        0 AS stream_row,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_catalog_name = s.source_catalog_name,
        t.source_schema_name = s.source_schema_name,
        t.source_table_name = s.source_table_name,
        t.channel_id = s.channel_id,
        t.reload_channel_id = s.reload_channel_id,
        t.sync_on_update = s.sync_on_update,
        t.sync_on_insert = s.sync_on_insert,
        t.sync_on_delete = s.sync_on_delete,
        t.sync_on_incoming_batch = s.sync_on_incoming_batch,
        t.name_for_update_trigger = s.name_for_update_trigger,
        t.name_for_insert_trigger = s.name_for_insert_trigger,
        t.name_for_delete_trigger = s.name_for_delete_trigger,
        t.sync_on_update_condition = s.sync_on_update_condition,
        t.sync_on_insert_condition = s.sync_on_insert_condition,
        t.sync_on_delete_condition = s.sync_on_delete_condition,
        t.custom_before_update_text = s.custom_before_update_text,
        t.custom_before_insert_text = s.custom_before_insert_text,
        t.custom_before_delete_text = s.custom_before_delete_text,
        t.custom_on_update_text = s.custom_on_update_text,
        t.custom_on_insert_text = s.custom_on_insert_text,
        t.custom_on_delete_text = s.custom_on_delete_text,
        t.external_select = s.external_select,
        t.tx_id_expression = s.tx_id_expression,
        t.channel_expression = s.channel_expression,
        t.excluded_column_names = s.excluded_column_names,
        t.included_column_names = s.included_column_names,
        t.sync_key_names = s.sync_key_names,
        t.use_stream_lobs = s.use_stream_lobs,
        t.use_capture_lobs = s.use_capture_lobs,
        t.use_capture_old_data = s.use_capture_old_data,
        t.use_handle_key_updates = s.use_handle_key_updates,
        t.stream_row = s.stream_row,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.source_catalog_name, s.source_schema_name, s.source_table_name, s.channel_id, s.reload_channel_id, s.sync_on_update, s.sync_on_insert, s.sync_on_delete, s.sync_on_incoming_batch, s.name_for_update_trigger, s.name_for_insert_trigger, s.name_for_delete_trigger, s.sync_on_update_condition, s.sync_on_insert_condition, s.sync_on_delete_condition, s.custom_before_update_text, s.custom_before_insert_text, s.custom_before_delete_text, s.custom_on_update_text, s.custom_on_insert_text, s.custom_on_delete_text, s.external_select, s.tx_id_expression, s.channel_expression, s.excluded_column_names, s.included_column_names, s.sync_key_names, s.use_stream_lobs, s.use_capture_lobs, s.use_capture_old_data, s.use_handle_key_updates, s.stream_row, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger t
USING (
    SELECT
        'receipt_params' AS trigger_id,
        null AS source_catalog_name,
        null AS source_schema_name,
        'receipt_params' AS source_table_name,
        'parameters' AS channel_id,
        'reload' AS reload_channel_id,
        1 AS sync_on_update,
        1 AS sync_on_insert,
        1 AS sync_on_delete,
        1 AS sync_on_incoming_batch,
        null AS name_for_update_trigger,
        null AS name_for_insert_trigger,
        null AS name_for_delete_trigger,
        null AS sync_on_update_condition,
        null AS sync_on_insert_condition,
        null AS sync_on_delete_condition,
        null AS custom_before_update_text,
        null AS custom_before_insert_text,
        null AS custom_before_delete_text,
        null AS custom_on_update_text,
        null AS custom_on_insert_text,
        null AS custom_on_delete_text,
        null AS external_select,
        null AS tx_id_expression,
        null AS channel_expression,
        null AS excluded_column_names,
        null AS included_column_names,
        null AS sync_key_names,
        0 AS use_stream_lobs,
        0 AS use_capture_lobs,
        1 AS use_capture_old_data,
        0 AS use_handle_key_updates,
        0 AS stream_row,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_catalog_name = s.source_catalog_name,
        t.source_schema_name = s.source_schema_name,
        t.source_table_name = s.source_table_name,
        t.channel_id = s.channel_id,
        t.reload_channel_id = s.reload_channel_id,
        t.sync_on_update = s.sync_on_update,
        t.sync_on_insert = s.sync_on_insert,
        t.sync_on_delete = s.sync_on_delete,
        t.sync_on_incoming_batch = s.sync_on_incoming_batch,
        t.name_for_update_trigger = s.name_for_update_trigger,
        t.name_for_insert_trigger = s.name_for_insert_trigger,
        t.name_for_delete_trigger = s.name_for_delete_trigger,
        t.sync_on_update_condition = s.sync_on_update_condition,
        t.sync_on_insert_condition = s.sync_on_insert_condition,
        t.sync_on_delete_condition = s.sync_on_delete_condition,
        t.custom_before_update_text = s.custom_before_update_text,
        t.custom_before_insert_text = s.custom_before_insert_text,
        t.custom_before_delete_text = s.custom_before_delete_text,
        t.custom_on_update_text = s.custom_on_update_text,
        t.custom_on_insert_text = s.custom_on_insert_text,
        t.custom_on_delete_text = s.custom_on_delete_text,
        t.external_select = s.external_select,
        t.tx_id_expression = s.tx_id_expression,
        t.channel_expression = s.channel_expression,
        t.excluded_column_names = s.excluded_column_names,
        t.included_column_names = s.included_column_names,
        t.sync_key_names = s.sync_key_names,
        t.use_stream_lobs = s.use_stream_lobs,
        t.use_capture_lobs = s.use_capture_lobs,
        t.use_capture_old_data = s.use_capture_old_data,
        t.use_handle_key_updates = s.use_handle_key_updates,
        t.stream_row = s.stream_row,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.source_catalog_name, s.source_schema_name, s.source_table_name, s.channel_id, s.reload_channel_id, s.sync_on_update, s.sync_on_insert, s.sync_on_delete, s.sync_on_incoming_batch, s.name_for_update_trigger, s.name_for_insert_trigger, s.name_for_delete_trigger, s.sync_on_update_condition, s.sync_on_insert_condition, s.sync_on_delete_condition, s.custom_before_update_text, s.custom_before_insert_text, s.custom_before_delete_text, s.custom_on_update_text, s.custom_on_insert_text, s.custom_on_delete_text, s.external_select, s.tx_id_expression, s.channel_expression, s.excluded_column_names, s.included_column_names, s.sync_key_names, s.use_stream_lobs, s.use_capture_lobs, s.use_capture_old_data, s.use_handle_key_updates, s.stream_row, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger t
USING (
    SELECT
        'removedvehicles' AS trigger_id,
        null AS source_catalog_name,
        null AS source_schema_name,
        'removedvehicles' AS source_table_name,
        'vehicles' AS channel_id,
        'reload' AS reload_channel_id,
        1 AS sync_on_update,
        1 AS sync_on_insert,
        0 AS sync_on_delete,
        0 AS sync_on_incoming_batch,
        null AS name_for_update_trigger,
        null AS name_for_insert_trigger,
        null AS name_for_delete_trigger,
        null AS sync_on_update_condition,
        null AS sync_on_insert_condition,
        null AS sync_on_delete_condition,
        null AS custom_before_update_text,
        null AS custom_before_insert_text,
        null AS custom_before_delete_text,
        null AS custom_on_update_text,
        null AS custom_on_insert_text,
        null AS custom_on_delete_text,
        null AS external_select,
        null AS tx_id_expression,
        null AS channel_expression,
        null AS excluded_column_names,
        null AS included_column_names,
        null AS sync_key_names,
        0 AS use_stream_lobs,
        0 AS use_capture_lobs,
        1 AS use_capture_old_data,
        0 AS use_handle_key_updates,
        0 AS stream_row,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_catalog_name = s.source_catalog_name,
        t.source_schema_name = s.source_schema_name,
        t.source_table_name = s.source_table_name,
        t.channel_id = s.channel_id,
        t.reload_channel_id = s.reload_channel_id,
        t.sync_on_update = s.sync_on_update,
        t.sync_on_insert = s.sync_on_insert,
        t.sync_on_delete = s.sync_on_delete,
        t.sync_on_incoming_batch = s.sync_on_incoming_batch,
        t.name_for_update_trigger = s.name_for_update_trigger,
        t.name_for_insert_trigger = s.name_for_insert_trigger,
        t.name_for_delete_trigger = s.name_for_delete_trigger,
        t.sync_on_update_condition = s.sync_on_update_condition,
        t.sync_on_insert_condition = s.sync_on_insert_condition,
        t.sync_on_delete_condition = s.sync_on_delete_condition,
        t.custom_before_update_text = s.custom_before_update_text,
        t.custom_before_insert_text = s.custom_before_insert_text,
        t.custom_before_delete_text = s.custom_before_delete_text,
        t.custom_on_update_text = s.custom_on_update_text,
        t.custom_on_insert_text = s.custom_on_insert_text,
        t.custom_on_delete_text = s.custom_on_delete_text,
        t.external_select = s.external_select,
        t.tx_id_expression = s.tx_id_expression,
        t.channel_expression = s.channel_expression,
        t.excluded_column_names = s.excluded_column_names,
        t.included_column_names = s.included_column_names,
        t.sync_key_names = s.sync_key_names,
        t.use_stream_lobs = s.use_stream_lobs,
        t.use_capture_lobs = s.use_capture_lobs,
        t.use_capture_old_data = s.use_capture_old_data,
        t.use_handle_key_updates = s.use_handle_key_updates,
        t.stream_row = s.stream_row,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.source_catalog_name, s.source_schema_name, s.source_table_name, s.channel_id, s.reload_channel_id, s.sync_on_update, s.sync_on_insert, s.sync_on_delete, s.sync_on_incoming_batch, s.name_for_update_trigger, s.name_for_insert_trigger, s.name_for_delete_trigger, s.sync_on_update_condition, s.sync_on_insert_condition, s.sync_on_delete_condition, s.custom_before_update_text, s.custom_before_insert_text, s.custom_before_delete_text, s.custom_on_update_text, s.custom_on_insert_text, s.custom_on_delete_text, s.external_select, s.tx_id_expression, s.channel_expression, s.excluded_column_names, s.included_column_names, s.sync_key_names, s.use_stream_lobs, s.use_capture_lobs, s.use_capture_old_data, s.use_handle_key_updates, s.stream_row, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger t
USING (
    SELECT
        'roaming_subscribers' AS trigger_id,
        null AS source_catalog_name,
        null AS source_schema_name,
        'roaming_subscribers' AS source_table_name,
        'roaming_lists' AS channel_id,
        'reload' AS reload_channel_id,
        1 AS sync_on_update,
        1 AS sync_on_insert,
        1 AS sync_on_delete,
        0 AS sync_on_incoming_batch,
        null AS name_for_update_trigger,
        null AS name_for_insert_trigger,
        null AS name_for_delete_trigger,
        null AS sync_on_update_condition,
        null AS sync_on_insert_condition,
        null AS sync_on_delete_condition,
        null AS custom_before_update_text,
        null AS custom_before_insert_text,
        null AS custom_before_delete_text,
        null AS custom_on_update_text,
        null AS custom_on_insert_text,
        null AS custom_on_delete_text,
        null AS external_select,
        null AS tx_id_expression,
        null AS channel_expression,
        null AS excluded_column_names,
        null AS included_column_names,
        null AS sync_key_names,
        0 AS use_stream_lobs,
        0 AS use_capture_lobs,
        1 AS use_capture_old_data,
        0 AS use_handle_key_updates,
        0 AS stream_row,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_catalog_name = s.source_catalog_name,
        t.source_schema_name = s.source_schema_name,
        t.source_table_name = s.source_table_name,
        t.channel_id = s.channel_id,
        t.reload_channel_id = s.reload_channel_id,
        t.sync_on_update = s.sync_on_update,
        t.sync_on_insert = s.sync_on_insert,
        t.sync_on_delete = s.sync_on_delete,
        t.sync_on_incoming_batch = s.sync_on_incoming_batch,
        t.name_for_update_trigger = s.name_for_update_trigger,
        t.name_for_insert_trigger = s.name_for_insert_trigger,
        t.name_for_delete_trigger = s.name_for_delete_trigger,
        t.sync_on_update_condition = s.sync_on_update_condition,
        t.sync_on_insert_condition = s.sync_on_insert_condition,
        t.sync_on_delete_condition = s.sync_on_delete_condition,
        t.custom_before_update_text = s.custom_before_update_text,
        t.custom_before_insert_text = s.custom_before_insert_text,
        t.custom_before_delete_text = s.custom_before_delete_text,
        t.custom_on_update_text = s.custom_on_update_text,
        t.custom_on_insert_text = s.custom_on_insert_text,
        t.custom_on_delete_text = s.custom_on_delete_text,
        t.external_select = s.external_select,
        t.tx_id_expression = s.tx_id_expression,
        t.channel_expression = s.channel_expression,
        t.excluded_column_names = s.excluded_column_names,
        t.included_column_names = s.included_column_names,
        t.sync_key_names = s.sync_key_names,
        t.use_stream_lobs = s.use_stream_lobs,
        t.use_capture_lobs = s.use_capture_lobs,
        t.use_capture_old_data = s.use_capture_old_data,
        t.use_handle_key_updates = s.use_handle_key_updates,
        t.stream_row = s.stream_row,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.source_catalog_name, s.source_schema_name, s.source_table_name, s.channel_id, s.reload_channel_id, s.sync_on_update, s.sync_on_insert, s.sync_on_delete, s.sync_on_incoming_batch, s.name_for_update_trigger, s.name_for_insert_trigger, s.name_for_delete_trigger, s.sync_on_update_condition, s.sync_on_insert_condition, s.sync_on_delete_condition, s.custom_before_update_text, s.custom_before_insert_text, s.custom_before_delete_text, s.custom_on_update_text, s.custom_on_insert_text, s.custom_on_delete_text, s.external_select, s.tx_id_expression, s.channel_expression, s.excluded_column_names, s.included_column_names, s.sync_key_names, s.use_stream_lobs, s.use_capture_lobs, s.use_capture_old_data, s.use_handle_key_updates, s.stream_row, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger t
USING (
    SELECT
        'roaming_transactions' AS trigger_id,
        null AS source_catalog_name,
        null AS source_schema_name,
        'roaming_transactions' AS source_table_name,
        'roaming_trans' AS channel_id,
        'reload' AS reload_channel_id,
        1 AS sync_on_update,
        1 AS sync_on_insert,
        0 AS sync_on_delete,
        0 AS sync_on_incoming_batch,
        null AS name_for_update_trigger,
        null AS name_for_insert_trigger,
        null AS name_for_delete_trigger,
        null AS sync_on_update_condition,
        null AS sync_on_insert_condition,
        null AS sync_on_delete_condition,
        null AS custom_before_update_text,
        null AS custom_before_insert_text,
        null AS custom_before_delete_text,
        null AS custom_on_update_text,
        null AS custom_on_insert_text,
        null AS custom_on_delete_text,
        null AS external_select,
        null AS tx_id_expression,
        null AS channel_expression,
        null AS excluded_column_names,
        null AS included_column_names,
        null AS sync_key_names,
        0 AS use_stream_lobs,
        0 AS use_capture_lobs,
        1 AS use_capture_old_data,
        0 AS use_handle_key_updates,
        0 AS stream_row,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_catalog_name = s.source_catalog_name,
        t.source_schema_name = s.source_schema_name,
        t.source_table_name = s.source_table_name,
        t.channel_id = s.channel_id,
        t.reload_channel_id = s.reload_channel_id,
        t.sync_on_update = s.sync_on_update,
        t.sync_on_insert = s.sync_on_insert,
        t.sync_on_delete = s.sync_on_delete,
        t.sync_on_incoming_batch = s.sync_on_incoming_batch,
        t.name_for_update_trigger = s.name_for_update_trigger,
        t.name_for_insert_trigger = s.name_for_insert_trigger,
        t.name_for_delete_trigger = s.name_for_delete_trigger,
        t.sync_on_update_condition = s.sync_on_update_condition,
        t.sync_on_insert_condition = s.sync_on_insert_condition,
        t.sync_on_delete_condition = s.sync_on_delete_condition,
        t.custom_before_update_text = s.custom_before_update_text,
        t.custom_before_insert_text = s.custom_before_insert_text,
        t.custom_before_delete_text = s.custom_before_delete_text,
        t.custom_on_update_text = s.custom_on_update_text,
        t.custom_on_insert_text = s.custom_on_insert_text,
        t.custom_on_delete_text = s.custom_on_delete_text,
        t.external_select = s.external_select,
        t.tx_id_expression = s.tx_id_expression,
        t.channel_expression = s.channel_expression,
        t.excluded_column_names = s.excluded_column_names,
        t.included_column_names = s.included_column_names,
        t.sync_key_names = s.sync_key_names,
        t.use_stream_lobs = s.use_stream_lobs,
        t.use_capture_lobs = s.use_capture_lobs,
        t.use_capture_old_data = s.use_capture_old_data,
        t.use_handle_key_updates = s.use_handle_key_updates,
        t.stream_row = s.stream_row,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.source_catalog_name, s.source_schema_name, s.source_table_name, s.channel_id, s.reload_channel_id, s.sync_on_update, s.sync_on_insert, s.sync_on_delete, s.sync_on_incoming_batch, s.name_for_update_trigger, s.name_for_insert_trigger, s.name_for_delete_trigger, s.sync_on_update_condition, s.sync_on_insert_condition, s.sync_on_delete_condition, s.custom_before_update_text, s.custom_before_insert_text, s.custom_before_delete_text, s.custom_on_update_text, s.custom_on_insert_text, s.custom_on_delete_text, s.external_select, s.tx_id_expression, s.channel_expression, s.excluded_column_names, s.included_column_names, s.sync_key_names, s.use_stream_lobs, s.use_capture_lobs, s.use_capture_old_data, s.use_handle_key_updates, s.stream_row, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger t
USING (
    SELECT
        'roaming_versions' AS trigger_id,
        null AS source_catalog_name,
        null AS source_schema_name,
        'roaming_versions' AS source_table_name,
        'roaming_lists' AS channel_id,
        'reload' AS reload_channel_id,
        1 AS sync_on_update,
        1 AS sync_on_insert,
        1 AS sync_on_delete,
        0 AS sync_on_incoming_batch,
        null AS name_for_update_trigger,
        null AS name_for_insert_trigger,
        null AS name_for_delete_trigger,
        null AS sync_on_update_condition,
        null AS sync_on_insert_condition,
        null AS sync_on_delete_condition,
        null AS custom_before_update_text,
        null AS custom_before_insert_text,
        null AS custom_before_delete_text,
        null AS custom_on_update_text,
        null AS custom_on_insert_text,
        null AS custom_on_delete_text,
        null AS external_select,
        null AS tx_id_expression,
        null AS channel_expression,
        null AS excluded_column_names,
        null AS included_column_names,
        null AS sync_key_names,
        0 AS use_stream_lobs,
        0 AS use_capture_lobs,
        1 AS use_capture_old_data,
        0 AS use_handle_key_updates,
        0 AS stream_row,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_catalog_name = s.source_catalog_name,
        t.source_schema_name = s.source_schema_name,
        t.source_table_name = s.source_table_name,
        t.channel_id = s.channel_id,
        t.reload_channel_id = s.reload_channel_id,
        t.sync_on_update = s.sync_on_update,
        t.sync_on_insert = s.sync_on_insert,
        t.sync_on_delete = s.sync_on_delete,
        t.sync_on_incoming_batch = s.sync_on_incoming_batch,
        t.name_for_update_trigger = s.name_for_update_trigger,
        t.name_for_insert_trigger = s.name_for_insert_trigger,
        t.name_for_delete_trigger = s.name_for_delete_trigger,
        t.sync_on_update_condition = s.sync_on_update_condition,
        t.sync_on_insert_condition = s.sync_on_insert_condition,
        t.sync_on_delete_condition = s.sync_on_delete_condition,
        t.custom_before_update_text = s.custom_before_update_text,
        t.custom_before_insert_text = s.custom_before_insert_text,
        t.custom_before_delete_text = s.custom_before_delete_text,
        t.custom_on_update_text = s.custom_on_update_text,
        t.custom_on_insert_text = s.custom_on_insert_text,
        t.custom_on_delete_text = s.custom_on_delete_text,
        t.external_select = s.external_select,
        t.tx_id_expression = s.tx_id_expression,
        t.channel_expression = s.channel_expression,
        t.excluded_column_names = s.excluded_column_names,
        t.included_column_names = s.included_column_names,
        t.sync_key_names = s.sync_key_names,
        t.use_stream_lobs = s.use_stream_lobs,
        t.use_capture_lobs = s.use_capture_lobs,
        t.use_capture_old_data = s.use_capture_old_data,
        t.use_handle_key_updates = s.use_handle_key_updates,
        t.stream_row = s.stream_row,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.source_catalog_name, s.source_schema_name, s.source_table_name, s.channel_id, s.reload_channel_id, s.sync_on_update, s.sync_on_insert, s.sync_on_delete, s.sync_on_incoming_batch, s.name_for_update_trigger, s.name_for_insert_trigger, s.name_for_delete_trigger, s.sync_on_update_condition, s.sync_on_insert_condition, s.sync_on_delete_condition, s.custom_before_update_text, s.custom_before_insert_text, s.custom_before_delete_text, s.custom_on_update_text, s.custom_on_insert_text, s.custom_on_delete_text, s.external_select, s.tx_id_expression, s.channel_expression, s.excluded_column_names, s.included_column_names, s.sync_key_names, s.use_stream_lobs, s.use_capture_lobs, s.use_capture_old_data, s.use_handle_key_updates, s.stream_row, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger t
USING (
    SELECT
        'rutoll_costs' AS trigger_id,
        null AS source_catalog_name,
        null AS source_schema_name,
        'rutoll_costs' AS source_table_name,
        'tariffs' AS channel_id,
        'reload' AS reload_channel_id,
        1 AS sync_on_update,
        1 AS sync_on_insert,
        1 AS sync_on_delete,
        0 AS sync_on_incoming_batch,
        null AS name_for_update_trigger,
        null AS name_for_insert_trigger,
        null AS name_for_delete_trigger,
        null AS sync_on_update_condition,
        null AS sync_on_insert_condition,
        null AS sync_on_delete_condition,
        null AS custom_before_update_text,
        null AS custom_before_insert_text,
        null AS custom_before_delete_text,
        null AS custom_on_update_text,
        null AS custom_on_insert_text,
        null AS custom_on_delete_text,
        null AS external_select,
        null AS tx_id_expression,
        null AS channel_expression,
        null AS excluded_column_names,
        null AS included_column_names,
        null AS sync_key_names,
        0 AS use_stream_lobs,
        0 AS use_capture_lobs,
        1 AS use_capture_old_data,
        0 AS use_handle_key_updates,
        0 AS stream_row,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_catalog_name = s.source_catalog_name,
        t.source_schema_name = s.source_schema_name,
        t.source_table_name = s.source_table_name,
        t.channel_id = s.channel_id,
        t.reload_channel_id = s.reload_channel_id,
        t.sync_on_update = s.sync_on_update,
        t.sync_on_insert = s.sync_on_insert,
        t.sync_on_delete = s.sync_on_delete,
        t.sync_on_incoming_batch = s.sync_on_incoming_batch,
        t.name_for_update_trigger = s.name_for_update_trigger,
        t.name_for_insert_trigger = s.name_for_insert_trigger,
        t.name_for_delete_trigger = s.name_for_delete_trigger,
        t.sync_on_update_condition = s.sync_on_update_condition,
        t.sync_on_insert_condition = s.sync_on_insert_condition,
        t.sync_on_delete_condition = s.sync_on_delete_condition,
        t.custom_before_update_text = s.custom_before_update_text,
        t.custom_before_insert_text = s.custom_before_insert_text,
        t.custom_before_delete_text = s.custom_before_delete_text,
        t.custom_on_update_text = s.custom_on_update_text,
        t.custom_on_insert_text = s.custom_on_insert_text,
        t.custom_on_delete_text = s.custom_on_delete_text,
        t.external_select = s.external_select,
        t.tx_id_expression = s.tx_id_expression,
        t.channel_expression = s.channel_expression,
        t.excluded_column_names = s.excluded_column_names,
        t.included_column_names = s.included_column_names,
        t.sync_key_names = s.sync_key_names,
        t.use_stream_lobs = s.use_stream_lobs,
        t.use_capture_lobs = s.use_capture_lobs,
        t.use_capture_old_data = s.use_capture_old_data,
        t.use_handle_key_updates = s.use_handle_key_updates,
        t.stream_row = s.stream_row,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.source_catalog_name, s.source_schema_name, s.source_table_name, s.channel_id, s.reload_channel_id, s.sync_on_update, s.sync_on_insert, s.sync_on_delete, s.sync_on_incoming_batch, s.name_for_update_trigger, s.name_for_insert_trigger, s.name_for_delete_trigger, s.sync_on_update_condition, s.sync_on_insert_condition, s.sync_on_delete_condition, s.custom_before_update_text, s.custom_before_insert_text, s.custom_before_delete_text, s.custom_on_update_text, s.custom_on_insert_text, s.custom_on_delete_text, s.external_select, s.tx_id_expression, s.channel_expression, s.excluded_column_names, s.included_column_names, s.sync_key_names, s.use_stream_lobs, s.use_capture_lobs, s.use_capture_old_data, s.use_handle_key_updates, s.stream_row, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger t
USING (
    SELECT
        'rutoll_versions' AS trigger_id,
        null AS source_catalog_name,
        null AS source_schema_name,
        'rutoll_versions' AS source_table_name,
        'tariffs' AS channel_id,
        'reload' AS reload_channel_id,
        1 AS sync_on_update,
        1 AS sync_on_insert,
        1 AS sync_on_delete,
        0 AS sync_on_incoming_batch,
        null AS name_for_update_trigger,
        null AS name_for_insert_trigger,
        null AS name_for_delete_trigger,
        null AS sync_on_update_condition,
        null AS sync_on_insert_condition,
        null AS sync_on_delete_condition,
        null AS custom_before_update_text,
        null AS custom_before_insert_text,
        null AS custom_before_delete_text,
        null AS custom_on_update_text,
        null AS custom_on_insert_text,
        null AS custom_on_delete_text,
        null AS external_select,
        null AS tx_id_expression,
        null AS channel_expression,
        null AS excluded_column_names,
        null AS included_column_names,
        null AS sync_key_names,
        0 AS use_stream_lobs,
        0 AS use_capture_lobs,
        1 AS use_capture_old_data,
        0 AS use_handle_key_updates,
        0 AS stream_row,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_catalog_name = s.source_catalog_name,
        t.source_schema_name = s.source_schema_name,
        t.source_table_name = s.source_table_name,
        t.channel_id = s.channel_id,
        t.reload_channel_id = s.reload_channel_id,
        t.sync_on_update = s.sync_on_update,
        t.sync_on_insert = s.sync_on_insert,
        t.sync_on_delete = s.sync_on_delete,
        t.sync_on_incoming_batch = s.sync_on_incoming_batch,
        t.name_for_update_trigger = s.name_for_update_trigger,
        t.name_for_insert_trigger = s.name_for_insert_trigger,
        t.name_for_delete_trigger = s.name_for_delete_trigger,
        t.sync_on_update_condition = s.sync_on_update_condition,
        t.sync_on_insert_condition = s.sync_on_insert_condition,
        t.sync_on_delete_condition = s.sync_on_delete_condition,
        t.custom_before_update_text = s.custom_before_update_text,
        t.custom_before_insert_text = s.custom_before_insert_text,
        t.custom_before_delete_text = s.custom_before_delete_text,
        t.custom_on_update_text = s.custom_on_update_text,
        t.custom_on_insert_text = s.custom_on_insert_text,
        t.custom_on_delete_text = s.custom_on_delete_text,
        t.external_select = s.external_select,
        t.tx_id_expression = s.tx_id_expression,
        t.channel_expression = s.channel_expression,
        t.excluded_column_names = s.excluded_column_names,
        t.included_column_names = s.included_column_names,
        t.sync_key_names = s.sync_key_names,
        t.use_stream_lobs = s.use_stream_lobs,
        t.use_capture_lobs = s.use_capture_lobs,
        t.use_capture_old_data = s.use_capture_old_data,
        t.use_handle_key_updates = s.use_handle_key_updates,
        t.stream_row = s.stream_row,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.source_catalog_name, s.source_schema_name, s.source_table_name, s.channel_id, s.reload_channel_id, s.sync_on_update, s.sync_on_insert, s.sync_on_delete, s.sync_on_incoming_batch, s.name_for_update_trigger, s.name_for_insert_trigger, s.name_for_delete_trigger, s.sync_on_update_condition, s.sync_on_insert_condition, s.sync_on_delete_condition, s.custom_before_update_text, s.custom_before_insert_text, s.custom_before_delete_text, s.custom_on_update_text, s.custom_on_insert_text, s.custom_on_delete_text, s.external_select, s.tx_id_expression, s.channel_expression, s.excluded_column_names, s.included_column_names, s.sync_key_names, s.use_stream_lobs, s.use_capture_lobs, s.use_capture_old_data, s.use_handle_key_updates, s.stream_row, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger t
USING (
    SELECT
        'slips' AS trigger_id,
        null AS source_catalog_name,
        null AS source_schema_name,
        'slips' AS source_table_name,
        'reports' AS channel_id,
        'reload' AS reload_channel_id,
        1 AS sync_on_update,
        1 AS sync_on_insert,
        0 AS sync_on_delete,
        0 AS sync_on_incoming_batch,
        null AS name_for_update_trigger,
        null AS name_for_insert_trigger,
        null AS name_for_delete_trigger,
        null AS sync_on_update_condition,
        null AS sync_on_insert_condition,
        null AS sync_on_delete_condition,
        null AS custom_before_update_text,
        null AS custom_before_insert_text,
        null AS custom_before_delete_text,
        null AS custom_on_update_text,
        null AS custom_on_insert_text,
        null AS custom_on_delete_text,
        null AS external_select,
        null AS tx_id_expression,
        null AS channel_expression,
        null AS excluded_column_names,
        null AS included_column_names,
        null AS sync_key_names,
        0 AS use_stream_lobs,
        0 AS use_capture_lobs,
        1 AS use_capture_old_data,
        0 AS use_handle_key_updates,
        0 AS stream_row,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_catalog_name = s.source_catalog_name,
        t.source_schema_name = s.source_schema_name,
        t.source_table_name = s.source_table_name,
        t.channel_id = s.channel_id,
        t.reload_channel_id = s.reload_channel_id,
        t.sync_on_update = s.sync_on_update,
        t.sync_on_insert = s.sync_on_insert,
        t.sync_on_delete = s.sync_on_delete,
        t.sync_on_incoming_batch = s.sync_on_incoming_batch,
        t.name_for_update_trigger = s.name_for_update_trigger,
        t.name_for_insert_trigger = s.name_for_insert_trigger,
        t.name_for_delete_trigger = s.name_for_delete_trigger,
        t.sync_on_update_condition = s.sync_on_update_condition,
        t.sync_on_insert_condition = s.sync_on_insert_condition,
        t.sync_on_delete_condition = s.sync_on_delete_condition,
        t.custom_before_update_text = s.custom_before_update_text,
        t.custom_before_insert_text = s.custom_before_insert_text,
        t.custom_before_delete_text = s.custom_before_delete_text,
        t.custom_on_update_text = s.custom_on_update_text,
        t.custom_on_insert_text = s.custom_on_insert_text,
        t.custom_on_delete_text = s.custom_on_delete_text,
        t.external_select = s.external_select,
        t.tx_id_expression = s.tx_id_expression,
        t.channel_expression = s.channel_expression,
        t.excluded_column_names = s.excluded_column_names,
        t.included_column_names = s.included_column_names,
        t.sync_key_names = s.sync_key_names,
        t.use_stream_lobs = s.use_stream_lobs,
        t.use_capture_lobs = s.use_capture_lobs,
        t.use_capture_old_data = s.use_capture_old_data,
        t.use_handle_key_updates = s.use_handle_key_updates,
        t.stream_row = s.stream_row,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.source_catalog_name, s.source_schema_name, s.source_table_name, s.channel_id, s.reload_channel_id, s.sync_on_update, s.sync_on_insert, s.sync_on_delete, s.sync_on_incoming_batch, s.name_for_update_trigger, s.name_for_insert_trigger, s.name_for_delete_trigger, s.sync_on_update_condition, s.sync_on_insert_condition, s.sync_on_delete_condition, s.custom_before_update_text, s.custom_before_insert_text, s.custom_before_delete_text, s.custom_on_update_text, s.custom_on_insert_text, s.custom_on_delete_text, s.external_select, s.tx_id_expression, s.channel_expression, s.excluded_column_names, s.included_column_names, s.sync_key_names, s.use_stream_lobs, s.use_capture_lobs, s.use_capture_old_data, s.use_handle_key_updates, s.stream_row, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger t
USING (
    SELECT
        'staff' AS trigger_id,
        null AS source_catalog_name,
        null AS source_schema_name,
        'staff' AS source_table_name,
        'staff' AS channel_id,
        'reload' AS reload_channel_id,
        1 AS sync_on_update,
        1 AS sync_on_insert,
        1 AS sync_on_delete,
        1 AS sync_on_incoming_batch,
        null AS name_for_update_trigger,
        null AS name_for_insert_trigger,
        null AS name_for_delete_trigger,
        null AS sync_on_update_condition,
        null AS sync_on_insert_condition,
        null AS sync_on_delete_condition,
        null AS custom_before_update_text,
        null AS custom_before_insert_text,
        null AS custom_before_delete_text,
        null AS custom_on_update_text,
        null AS custom_on_insert_text,
        null AS custom_on_delete_text,
        null AS external_select,
        null AS tx_id_expression,
        null AS channel_expression,
        null AS excluded_column_names,
        null AS included_column_names,
        null AS sync_key_names,
        0 AS use_stream_lobs,
        0 AS use_capture_lobs,
        1 AS use_capture_old_data,
        0 AS use_handle_key_updates,
        0 AS stream_row,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_catalog_name = s.source_catalog_name,
        t.source_schema_name = s.source_schema_name,
        t.source_table_name = s.source_table_name,
        t.channel_id = s.channel_id,
        t.reload_channel_id = s.reload_channel_id,
        t.sync_on_update = s.sync_on_update,
        t.sync_on_insert = s.sync_on_insert,
        t.sync_on_delete = s.sync_on_delete,
        t.sync_on_incoming_batch = s.sync_on_incoming_batch,
        t.name_for_update_trigger = s.name_for_update_trigger,
        t.name_for_insert_trigger = s.name_for_insert_trigger,
        t.name_for_delete_trigger = s.name_for_delete_trigger,
        t.sync_on_update_condition = s.sync_on_update_condition,
        t.sync_on_insert_condition = s.sync_on_insert_condition,
        t.sync_on_delete_condition = s.sync_on_delete_condition,
        t.custom_before_update_text = s.custom_before_update_text,
        t.custom_before_insert_text = s.custom_before_insert_text,
        t.custom_before_delete_text = s.custom_before_delete_text,
        t.custom_on_update_text = s.custom_on_update_text,
        t.custom_on_insert_text = s.custom_on_insert_text,
        t.custom_on_delete_text = s.custom_on_delete_text,
        t.external_select = s.external_select,
        t.tx_id_expression = s.tx_id_expression,
        t.channel_expression = s.channel_expression,
        t.excluded_column_names = s.excluded_column_names,
        t.included_column_names = s.included_column_names,
        t.sync_key_names = s.sync_key_names,
        t.use_stream_lobs = s.use_stream_lobs,
        t.use_capture_lobs = s.use_capture_lobs,
        t.use_capture_old_data = s.use_capture_old_data,
        t.use_handle_key_updates = s.use_handle_key_updates,
        t.stream_row = s.stream_row,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.source_catalog_name, s.source_schema_name, s.source_table_name, s.channel_id, s.reload_channel_id, s.sync_on_update, s.sync_on_insert, s.sync_on_delete, s.sync_on_incoming_batch, s.name_for_update_trigger, s.name_for_insert_trigger, s.name_for_delete_trigger, s.sync_on_update_condition, s.sync_on_insert_condition, s.sync_on_delete_condition, s.custom_before_update_text, s.custom_before_insert_text, s.custom_before_delete_text, s.custom_on_update_text, s.custom_on_insert_text, s.custom_on_delete_text, s.external_select, s.tx_id_expression, s.channel_expression, s.excluded_column_names, s.included_column_names, s.sync_key_names, s.use_stream_lobs, s.use_capture_lobs, s.use_capture_old_data, s.use_handle_key_updates, s.stream_row, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger t
USING (
    SELECT
        'staff_card' AS trigger_id,
        null AS source_catalog_name,
        null AS source_schema_name,
        'staff_card' AS source_table_name,
        'staff' AS channel_id,
        'reload' AS reload_channel_id,
        1 AS sync_on_update,
        1 AS sync_on_insert,
        1 AS sync_on_delete,
        1 AS sync_on_incoming_batch,
        null AS name_for_update_trigger,
        null AS name_for_insert_trigger,
        null AS name_for_delete_trigger,
        null AS sync_on_update_condition,
        null AS sync_on_insert_condition,
        null AS sync_on_delete_condition,
        null AS custom_before_update_text,
        null AS custom_before_insert_text,
        null AS custom_before_delete_text,
        null AS custom_on_update_text,
        null AS custom_on_insert_text,
        null AS custom_on_delete_text,
        null AS external_select,
        null AS tx_id_expression,
        null AS channel_expression,
        null AS excluded_column_names,
        null AS included_column_names,
        null AS sync_key_names,
        0 AS use_stream_lobs,
        0 AS use_capture_lobs,
        1 AS use_capture_old_data,
        0 AS use_handle_key_updates,
        0 AS stream_row,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_catalog_name = s.source_catalog_name,
        t.source_schema_name = s.source_schema_name,
        t.source_table_name = s.source_table_name,
        t.channel_id = s.channel_id,
        t.reload_channel_id = s.reload_channel_id,
        t.sync_on_update = s.sync_on_update,
        t.sync_on_insert = s.sync_on_insert,
        t.sync_on_delete = s.sync_on_delete,
        t.sync_on_incoming_batch = s.sync_on_incoming_batch,
        t.name_for_update_trigger = s.name_for_update_trigger,
        t.name_for_insert_trigger = s.name_for_insert_trigger,
        t.name_for_delete_trigger = s.name_for_delete_trigger,
        t.sync_on_update_condition = s.sync_on_update_condition,
        t.sync_on_insert_condition = s.sync_on_insert_condition,
        t.sync_on_delete_condition = s.sync_on_delete_condition,
        t.custom_before_update_text = s.custom_before_update_text,
        t.custom_before_insert_text = s.custom_before_insert_text,
        t.custom_before_delete_text = s.custom_before_delete_text,
        t.custom_on_update_text = s.custom_on_update_text,
        t.custom_on_insert_text = s.custom_on_insert_text,
        t.custom_on_delete_text = s.custom_on_delete_text,
        t.external_select = s.external_select,
        t.tx_id_expression = s.tx_id_expression,
        t.channel_expression = s.channel_expression,
        t.excluded_column_names = s.excluded_column_names,
        t.included_column_names = s.included_column_names,
        t.sync_key_names = s.sync_key_names,
        t.use_stream_lobs = s.use_stream_lobs,
        t.use_capture_lobs = s.use_capture_lobs,
        t.use_capture_old_data = s.use_capture_old_data,
        t.use_handle_key_updates = s.use_handle_key_updates,
        t.stream_row = s.stream_row,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.source_catalog_name, s.source_schema_name, s.source_table_name, s.channel_id, s.reload_channel_id, s.sync_on_update, s.sync_on_insert, s.sync_on_delete, s.sync_on_incoming_batch, s.name_for_update_trigger, s.name_for_insert_trigger, s.name_for_delete_trigger, s.sync_on_update_condition, s.sync_on_insert_condition, s.sync_on_delete_condition, s.custom_before_update_text, s.custom_before_insert_text, s.custom_before_delete_text, s.custom_on_update_text, s.custom_on_insert_text, s.custom_on_delete_text, s.external_select, s.tx_id_expression, s.channel_expression, s.excluded_column_names, s.included_column_names, s.sync_key_names, s.use_stream_lobs, s.use_capture_lobs, s.use_capture_old_data, s.use_handle_key_updates, s.stream_row, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger t
USING (
    SELECT
        'staffinfo' AS trigger_id,
        null AS source_catalog_name,
        null AS source_schema_name,
        'staffinfo' AS source_table_name,
        'staff' AS channel_id,
        'reload' AS reload_channel_id,
        0 AS sync_on_update,
        0 AS sync_on_insert,
        0 AS sync_on_delete,
        1 AS sync_on_incoming_batch,
        null AS name_for_update_trigger,
        null AS name_for_insert_trigger,
        null AS name_for_delete_trigger,
        null AS sync_on_update_condition,
        null AS sync_on_insert_condition,
        null AS sync_on_delete_condition,
        null AS custom_before_update_text,
        null AS custom_before_insert_text,
        null AS custom_before_delete_text,
        null AS custom_on_update_text,
        null AS custom_on_insert_text,
        null AS custom_on_delete_text,
        null AS external_select,
        null AS tx_id_expression,
        null AS channel_expression,
        null AS excluded_column_names,
        null AS included_column_names,
        null AS sync_key_names,
        0 AS use_stream_lobs,
        0 AS use_capture_lobs,
        1 AS use_capture_old_data,
        0 AS use_handle_key_updates,
        0 AS stream_row,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_catalog_name = s.source_catalog_name,
        t.source_schema_name = s.source_schema_name,
        t.source_table_name = s.source_table_name,
        t.channel_id = s.channel_id,
        t.reload_channel_id = s.reload_channel_id,
        t.sync_on_update = s.sync_on_update,
        t.sync_on_insert = s.sync_on_insert,
        t.sync_on_delete = s.sync_on_delete,
        t.sync_on_incoming_batch = s.sync_on_incoming_batch,
        t.name_for_update_trigger = s.name_for_update_trigger,
        t.name_for_insert_trigger = s.name_for_insert_trigger,
        t.name_for_delete_trigger = s.name_for_delete_trigger,
        t.sync_on_update_condition = s.sync_on_update_condition,
        t.sync_on_insert_condition = s.sync_on_insert_condition,
        t.sync_on_delete_condition = s.sync_on_delete_condition,
        t.custom_before_update_text = s.custom_before_update_text,
        t.custom_before_insert_text = s.custom_before_insert_text,
        t.custom_before_delete_text = s.custom_before_delete_text,
        t.custom_on_update_text = s.custom_on_update_text,
        t.custom_on_insert_text = s.custom_on_insert_text,
        t.custom_on_delete_text = s.custom_on_delete_text,
        t.external_select = s.external_select,
        t.tx_id_expression = s.tx_id_expression,
        t.channel_expression = s.channel_expression,
        t.excluded_column_names = s.excluded_column_names,
        t.included_column_names = s.included_column_names,
        t.sync_key_names = s.sync_key_names,
        t.use_stream_lobs = s.use_stream_lobs,
        t.use_capture_lobs = s.use_capture_lobs,
        t.use_capture_old_data = s.use_capture_old_data,
        t.use_handle_key_updates = s.use_handle_key_updates,
        t.stream_row = s.stream_row,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.source_catalog_name, s.source_schema_name, s.source_table_name, s.channel_id, s.reload_channel_id, s.sync_on_update, s.sync_on_insert, s.sync_on_delete, s.sync_on_incoming_batch, s.name_for_update_trigger, s.name_for_insert_trigger, s.name_for_delete_trigger, s.sync_on_update_condition, s.sync_on_insert_condition, s.sync_on_delete_condition, s.custom_before_update_text, s.custom_before_insert_text, s.custom_before_delete_text, s.custom_on_update_text, s.custom_on_insert_text, s.custom_on_delete_text, s.external_select, s.tx_id_expression, s.channel_expression, s.excluded_column_names, s.included_column_names, s.sync_key_names, s.use_stream_lobs, s.use_capture_lobs, s.use_capture_old_data, s.use_handle_key_updates, s.stream_row, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger t
USING (
    SELECT
        'subscribers' AS trigger_id,
        null AS source_catalog_name,
        null AS source_schema_name,
        'subscribers' AS source_table_name,
        'titles' AS channel_id,
        'reload' AS reload_channel_id,
        1 AS sync_on_update,
        1 AS sync_on_insert,
        1 AS sync_on_delete,
        0 AS sync_on_incoming_batch,
        null AS name_for_update_trigger,
        null AS name_for_insert_trigger,
        null AS name_for_delete_trigger,
        null AS sync_on_update_condition,
        null AS sync_on_insert_condition,
        null AS sync_on_delete_condition,
        null AS custom_before_update_text,
        null AS custom_before_insert_text,
        null AS custom_before_delete_text,
        null AS custom_on_update_text,
        null AS custom_on_insert_text,
        null AS custom_on_delete_text,
        null AS external_select,
        null AS tx_id_expression,
        null AS channel_expression,
        null AS excluded_column_names,
        null AS included_column_names,
        null AS sync_key_names,
        0 AS use_stream_lobs,
        0 AS use_capture_lobs,
        1 AS use_capture_old_data,
        0 AS use_handle_key_updates,
        0 AS stream_row,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_catalog_name = s.source_catalog_name,
        t.source_schema_name = s.source_schema_name,
        t.source_table_name = s.source_table_name,
        t.channel_id = s.channel_id,
        t.reload_channel_id = s.reload_channel_id,
        t.sync_on_update = s.sync_on_update,
        t.sync_on_insert = s.sync_on_insert,
        t.sync_on_delete = s.sync_on_delete,
        t.sync_on_incoming_batch = s.sync_on_incoming_batch,
        t.name_for_update_trigger = s.name_for_update_trigger,
        t.name_for_insert_trigger = s.name_for_insert_trigger,
        t.name_for_delete_trigger = s.name_for_delete_trigger,
        t.sync_on_update_condition = s.sync_on_update_condition,
        t.sync_on_insert_condition = s.sync_on_insert_condition,
        t.sync_on_delete_condition = s.sync_on_delete_condition,
        t.custom_before_update_text = s.custom_before_update_text,
        t.custom_before_insert_text = s.custom_before_insert_text,
        t.custom_before_delete_text = s.custom_before_delete_text,
        t.custom_on_update_text = s.custom_on_update_text,
        t.custom_on_insert_text = s.custom_on_insert_text,
        t.custom_on_delete_text = s.custom_on_delete_text,
        t.external_select = s.external_select,
        t.tx_id_expression = s.tx_id_expression,
        t.channel_expression = s.channel_expression,
        t.excluded_column_names = s.excluded_column_names,
        t.included_column_names = s.included_column_names,
        t.sync_key_names = s.sync_key_names,
        t.use_stream_lobs = s.use_stream_lobs,
        t.use_capture_lobs = s.use_capture_lobs,
        t.use_capture_old_data = s.use_capture_old_data,
        t.use_handle_key_updates = s.use_handle_key_updates,
        t.stream_row = s.stream_row,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.source_catalog_name, s.source_schema_name, s.source_table_name, s.channel_id, s.reload_channel_id, s.sync_on_update, s.sync_on_insert, s.sync_on_delete, s.sync_on_incoming_batch, s.name_for_update_trigger, s.name_for_insert_trigger, s.name_for_delete_trigger, s.sync_on_update_condition, s.sync_on_insert_condition, s.sync_on_delete_condition, s.custom_before_update_text, s.custom_before_insert_text, s.custom_before_delete_text, s.custom_on_update_text, s.custom_on_insert_text, s.custom_on_delete_text, s.external_select, s.tx_id_expression, s.channel_expression, s.excluded_column_names, s.included_column_names, s.sync_key_names, s.use_stream_lobs, s.use_capture_lobs, s.use_capture_old_data, s.use_handle_key_updates, s.stream_row, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger t
USING (
    SELECT
        'subscribers_ex' AS trigger_id,
        null AS source_catalog_name,
        null AS source_schema_name,
        'subscribers_ex' AS source_table_name,
        'titles' AS channel_id,
        'reload' AS reload_channel_id,
        1 AS sync_on_update,
        1 AS sync_on_insert,
        1 AS sync_on_delete,
        0 AS sync_on_incoming_batch,
        null AS name_for_update_trigger,
        null AS name_for_insert_trigger,
        null AS name_for_delete_trigger,
        null AS sync_on_update_condition,
        null AS sync_on_insert_condition,
        null AS sync_on_delete_condition,
        null AS custom_before_update_text,
        null AS custom_before_insert_text,
        null AS custom_before_delete_text,
        null AS custom_on_update_text,
        null AS custom_on_insert_text,
        null AS custom_on_delete_text,
        null AS external_select,
        null AS tx_id_expression,
        null AS channel_expression,
        null AS excluded_column_names,
        null AS included_column_names,
        null AS sync_key_names,
        0 AS use_stream_lobs,
        0 AS use_capture_lobs,
        1 AS use_capture_old_data,
        0 AS use_handle_key_updates,
        0 AS stream_row,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_catalog_name = s.source_catalog_name,
        t.source_schema_name = s.source_schema_name,
        t.source_table_name = s.source_table_name,
        t.channel_id = s.channel_id,
        t.reload_channel_id = s.reload_channel_id,
        t.sync_on_update = s.sync_on_update,
        t.sync_on_insert = s.sync_on_insert,
        t.sync_on_delete = s.sync_on_delete,
        t.sync_on_incoming_batch = s.sync_on_incoming_batch,
        t.name_for_update_trigger = s.name_for_update_trigger,
        t.name_for_insert_trigger = s.name_for_insert_trigger,
        t.name_for_delete_trigger = s.name_for_delete_trigger,
        t.sync_on_update_condition = s.sync_on_update_condition,
        t.sync_on_insert_condition = s.sync_on_insert_condition,
        t.sync_on_delete_condition = s.sync_on_delete_condition,
        t.custom_before_update_text = s.custom_before_update_text,
        t.custom_before_insert_text = s.custom_before_insert_text,
        t.custom_before_delete_text = s.custom_before_delete_text,
        t.custom_on_update_text = s.custom_on_update_text,
        t.custom_on_insert_text = s.custom_on_insert_text,
        t.custom_on_delete_text = s.custom_on_delete_text,
        t.external_select = s.external_select,
        t.tx_id_expression = s.tx_id_expression,
        t.channel_expression = s.channel_expression,
        t.excluded_column_names = s.excluded_column_names,
        t.included_column_names = s.included_column_names,
        t.sync_key_names = s.sync_key_names,
        t.use_stream_lobs = s.use_stream_lobs,
        t.use_capture_lobs = s.use_capture_lobs,
        t.use_capture_old_data = s.use_capture_old_data,
        t.use_handle_key_updates = s.use_handle_key_updates,
        t.stream_row = s.stream_row,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.source_catalog_name, s.source_schema_name, s.source_table_name, s.channel_id, s.reload_channel_id, s.sync_on_update, s.sync_on_insert, s.sync_on_delete, s.sync_on_incoming_batch, s.name_for_update_trigger, s.name_for_insert_trigger, s.name_for_delete_trigger, s.sync_on_update_condition, s.sync_on_insert_condition, s.sync_on_delete_condition, s.custom_before_update_text, s.custom_before_insert_text, s.custom_before_delete_text, s.custom_on_update_text, s.custom_on_insert_text, s.custom_on_delete_text, s.external_select, s.tx_id_expression, s.channel_expression, s.excluded_column_names, s.included_column_names, s.sync_key_names, s.use_stream_lobs, s.use_capture_lobs, s.use_capture_old_data, s.use_handle_key_updates, s.stream_row, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger t
USING (
    SELECT
        'transactions' AS trigger_id,
        null AS source_catalog_name,
        null AS source_schema_name,
        'transactions' AS source_table_name,
        'transactions' AS channel_id,
        'reload' AS reload_channel_id,
        1 AS sync_on_update,
        1 AS sync_on_insert,
        0 AS sync_on_delete,
        0 AS sync_on_incoming_batch,
        null AS name_for_update_trigger,
        null AS name_for_insert_trigger,
        null AS name_for_delete_trigger,
        null AS sync_on_update_condition,
        null AS sync_on_insert_condition,
        null AS sync_on_delete_condition,
        null AS custom_before_update_text,
        null AS custom_before_insert_text,
        null AS custom_before_delete_text,
        null AS custom_on_update_text,
        null AS custom_on_insert_text,
        null AS custom_on_delete_text,
        null AS external_select,
        null AS tx_id_expression,
        null AS channel_expression,
        null AS excluded_column_names,
        null AS included_column_names,
        null AS sync_key_names,
        0 AS use_stream_lobs,
        0 AS use_capture_lobs,
        1 AS use_capture_old_data,
        0 AS use_handle_key_updates,
        0 AS stream_row,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_catalog_name = s.source_catalog_name,
        t.source_schema_name = s.source_schema_name,
        t.source_table_name = s.source_table_name,
        t.channel_id = s.channel_id,
        t.reload_channel_id = s.reload_channel_id,
        t.sync_on_update = s.sync_on_update,
        t.sync_on_insert = s.sync_on_insert,
        t.sync_on_delete = s.sync_on_delete,
        t.sync_on_incoming_batch = s.sync_on_incoming_batch,
        t.name_for_update_trigger = s.name_for_update_trigger,
        t.name_for_insert_trigger = s.name_for_insert_trigger,
        t.name_for_delete_trigger = s.name_for_delete_trigger,
        t.sync_on_update_condition = s.sync_on_update_condition,
        t.sync_on_insert_condition = s.sync_on_insert_condition,
        t.sync_on_delete_condition = s.sync_on_delete_condition,
        t.custom_before_update_text = s.custom_before_update_text,
        t.custom_before_insert_text = s.custom_before_insert_text,
        t.custom_before_delete_text = s.custom_before_delete_text,
        t.custom_on_update_text = s.custom_on_update_text,
        t.custom_on_insert_text = s.custom_on_insert_text,
        t.custom_on_delete_text = s.custom_on_delete_text,
        t.external_select = s.external_select,
        t.tx_id_expression = s.tx_id_expression,
        t.channel_expression = s.channel_expression,
        t.excluded_column_names = s.excluded_column_names,
        t.included_column_names = s.included_column_names,
        t.sync_key_names = s.sync_key_names,
        t.use_stream_lobs = s.use_stream_lobs,
        t.use_capture_lobs = s.use_capture_lobs,
        t.use_capture_old_data = s.use_capture_old_data,
        t.use_handle_key_updates = s.use_handle_key_updates,
        t.stream_row = s.stream_row,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.source_catalog_name, s.source_schema_name, s.source_table_name, s.channel_id, s.reload_channel_id, s.sync_on_update, s.sync_on_insert, s.sync_on_delete, s.sync_on_incoming_batch, s.name_for_update_trigger, s.name_for_insert_trigger, s.name_for_delete_trigger, s.sync_on_update_condition, s.sync_on_insert_condition, s.sync_on_delete_condition, s.custom_before_update_text, s.custom_before_insert_text, s.custom_before_delete_text, s.custom_on_update_text, s.custom_on_insert_text, s.custom_on_delete_text, s.external_select, s.tx_id_expression, s.channel_expression, s.excluded_column_names, s.included_column_names, s.sync_key_names, s.use_stream_lobs, s.use_capture_lobs, s.use_capture_old_data, s.use_handle_key_updates, s.stream_row, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger t
USING (
    SELECT
        'transactions_ex' AS trigger_id,
        null AS source_catalog_name,
        null AS source_schema_name,
        'transactions_ex' AS source_table_name,
        'reports' AS channel_id,
        'reload' AS reload_channel_id,
        1 AS sync_on_update,
        1 AS sync_on_insert,
        0 AS sync_on_delete,
        0 AS sync_on_incoming_batch,
        null AS name_for_update_trigger,
        null AS name_for_insert_trigger,
        null AS name_for_delete_trigger,
        null AS sync_on_update_condition,
        null AS sync_on_insert_condition,
        null AS sync_on_delete_condition,
        null AS custom_before_update_text,
        null AS custom_before_insert_text,
        null AS custom_before_delete_text,
        null AS custom_on_update_text,
        null AS custom_on_insert_text,
        null AS custom_on_delete_text,
        null AS external_select,
        null AS tx_id_expression,
        null AS channel_expression,
        null AS excluded_column_names,
        null AS included_column_names,
        null AS sync_key_names,
        0 AS use_stream_lobs,
        0 AS use_capture_lobs,
        1 AS use_capture_old_data,
        0 AS use_handle_key_updates,
        0 AS stream_row,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_catalog_name = s.source_catalog_name,
        t.source_schema_name = s.source_schema_name,
        t.source_table_name = s.source_table_name,
        t.channel_id = s.channel_id,
        t.reload_channel_id = s.reload_channel_id,
        t.sync_on_update = s.sync_on_update,
        t.sync_on_insert = s.sync_on_insert,
        t.sync_on_delete = s.sync_on_delete,
        t.sync_on_incoming_batch = s.sync_on_incoming_batch,
        t.name_for_update_trigger = s.name_for_update_trigger,
        t.name_for_insert_trigger = s.name_for_insert_trigger,
        t.name_for_delete_trigger = s.name_for_delete_trigger,
        t.sync_on_update_condition = s.sync_on_update_condition,
        t.sync_on_insert_condition = s.sync_on_insert_condition,
        t.sync_on_delete_condition = s.sync_on_delete_condition,
        t.custom_before_update_text = s.custom_before_update_text,
        t.custom_before_insert_text = s.custom_before_insert_text,
        t.custom_before_delete_text = s.custom_before_delete_text,
        t.custom_on_update_text = s.custom_on_update_text,
        t.custom_on_insert_text = s.custom_on_insert_text,
        t.custom_on_delete_text = s.custom_on_delete_text,
        t.external_select = s.external_select,
        t.tx_id_expression = s.tx_id_expression,
        t.channel_expression = s.channel_expression,
        t.excluded_column_names = s.excluded_column_names,
        t.included_column_names = s.included_column_names,
        t.sync_key_names = s.sync_key_names,
        t.use_stream_lobs = s.use_stream_lobs,
        t.use_capture_lobs = s.use_capture_lobs,
        t.use_capture_old_data = s.use_capture_old_data,
        t.use_handle_key_updates = s.use_handle_key_updates,
        t.stream_row = s.stream_row,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.source_catalog_name, s.source_schema_name, s.source_table_name, s.channel_id, s.reload_channel_id, s.sync_on_update, s.sync_on_insert, s.sync_on_delete, s.sync_on_incoming_batch, s.name_for_update_trigger, s.name_for_insert_trigger, s.name_for_delete_trigger, s.sync_on_update_condition, s.sync_on_insert_condition, s.sync_on_delete_condition, s.custom_before_update_text, s.custom_before_insert_text, s.custom_before_delete_text, s.custom_on_update_text, s.custom_on_insert_text, s.custom_on_delete_text, s.external_select, s.tx_id_expression, s.channel_expression, s.excluded_column_names, s.included_column_names, s.sync_key_names, s.use_stream_lobs, s.use_capture_lobs, s.use_capture_old_data, s.use_handle_key_updates, s.stream_row, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger t
USING (
    SELECT
        'travel_times' AS trigger_id,
        null AS source_catalog_name,
        null AS source_schema_name,
        'travel_times' AS source_table_name,
        'journeys' AS channel_id,
        'reload' AS reload_channel_id,
        1 AS sync_on_update,
        1 AS sync_on_insert,
        1 AS sync_on_delete,
        1 AS sync_on_incoming_batch,
        null AS name_for_update_trigger,
        null AS name_for_insert_trigger,
        null AS name_for_delete_trigger,
        null AS sync_on_update_condition,
        null AS sync_on_insert_condition,
        null AS sync_on_delete_condition,
        null AS custom_before_update_text,
        null AS custom_before_insert_text,
        null AS custom_before_delete_text,
        null AS custom_on_update_text,
        null AS custom_on_insert_text,
        null AS custom_on_delete_text,
        null AS external_select,
        null AS tx_id_expression,
        null AS channel_expression,
        null AS excluded_column_names,
        null AS included_column_names,
        null AS sync_key_names,
        0 AS use_stream_lobs,
        0 AS use_capture_lobs,
        1 AS use_capture_old_data,
        0 AS use_handle_key_updates,
        0 AS stream_row,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_catalog_name = s.source_catalog_name,
        t.source_schema_name = s.source_schema_name,
        t.source_table_name = s.source_table_name,
        t.channel_id = s.channel_id,
        t.reload_channel_id = s.reload_channel_id,
        t.sync_on_update = s.sync_on_update,
        t.sync_on_insert = s.sync_on_insert,
        t.sync_on_delete = s.sync_on_delete,
        t.sync_on_incoming_batch = s.sync_on_incoming_batch,
        t.name_for_update_trigger = s.name_for_update_trigger,
        t.name_for_insert_trigger = s.name_for_insert_trigger,
        t.name_for_delete_trigger = s.name_for_delete_trigger,
        t.sync_on_update_condition = s.sync_on_update_condition,
        t.sync_on_insert_condition = s.sync_on_insert_condition,
        t.sync_on_delete_condition = s.sync_on_delete_condition,
        t.custom_before_update_text = s.custom_before_update_text,
        t.custom_before_insert_text = s.custom_before_insert_text,
        t.custom_before_delete_text = s.custom_before_delete_text,
        t.custom_on_update_text = s.custom_on_update_text,
        t.custom_on_insert_text = s.custom_on_insert_text,
        t.custom_on_delete_text = s.custom_on_delete_text,
        t.external_select = s.external_select,
        t.tx_id_expression = s.tx_id_expression,
        t.channel_expression = s.channel_expression,
        t.excluded_column_names = s.excluded_column_names,
        t.included_column_names = s.included_column_names,
        t.sync_key_names = s.sync_key_names,
        t.use_stream_lobs = s.use_stream_lobs,
        t.use_capture_lobs = s.use_capture_lobs,
        t.use_capture_old_data = s.use_capture_old_data,
        t.use_handle_key_updates = s.use_handle_key_updates,
        t.stream_row = s.stream_row,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.source_catalog_name, s.source_schema_name, s.source_table_name, s.channel_id, s.reload_channel_id, s.sync_on_update, s.sync_on_insert, s.sync_on_delete, s.sync_on_incoming_batch, s.name_for_update_trigger, s.name_for_insert_trigger, s.name_for_delete_trigger, s.sync_on_update_condition, s.sync_on_insert_condition, s.sync_on_delete_condition, s.custom_before_update_text, s.custom_before_insert_text, s.custom_before_delete_text, s.custom_on_update_text, s.custom_on_insert_text, s.custom_on_delete_text, s.external_select, s.tx_id_expression, s.channel_expression, s.excluded_column_names, s.included_column_names, s.sync_key_names, s.use_stream_lobs, s.use_capture_lobs, s.use_capture_old_data, s.use_handle_key_updates, s.stream_row, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger t
USING (
    SELECT
        'turn_report' AS trigger_id,
        null AS source_catalog_name,
        null AS source_schema_name,
        'turn_report' AS source_table_name,
        'reports' AS channel_id,
        'reload' AS reload_channel_id,
        1 AS sync_on_update,
        1 AS sync_on_insert,
        0 AS sync_on_delete,
        0 AS sync_on_incoming_batch,
        null AS name_for_update_trigger,
        null AS name_for_insert_trigger,
        null AS name_for_delete_trigger,
        null AS sync_on_update_condition,
        null AS sync_on_insert_condition,
        null AS sync_on_delete_condition,
        null AS custom_before_update_text,
        null AS custom_before_insert_text,
        null AS custom_before_delete_text,
        null AS custom_on_update_text,
        null AS custom_on_insert_text,
        null AS custom_on_delete_text,
        null AS external_select,
        null AS tx_id_expression,
        null AS channel_expression,
        null AS excluded_column_names,
        null AS included_column_names,
        null AS sync_key_names,
        0 AS use_stream_lobs,
        0 AS use_capture_lobs,
        1 AS use_capture_old_data,
        0 AS use_handle_key_updates,
        0 AS stream_row,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_catalog_name = s.source_catalog_name,
        t.source_schema_name = s.source_schema_name,
        t.source_table_name = s.source_table_name,
        t.channel_id = s.channel_id,
        t.reload_channel_id = s.reload_channel_id,
        t.sync_on_update = s.sync_on_update,
        t.sync_on_insert = s.sync_on_insert,
        t.sync_on_delete = s.sync_on_delete,
        t.sync_on_incoming_batch = s.sync_on_incoming_batch,
        t.name_for_update_trigger = s.name_for_update_trigger,
        t.name_for_insert_trigger = s.name_for_insert_trigger,
        t.name_for_delete_trigger = s.name_for_delete_trigger,
        t.sync_on_update_condition = s.sync_on_update_condition,
        t.sync_on_insert_condition = s.sync_on_insert_condition,
        t.sync_on_delete_condition = s.sync_on_delete_condition,
        t.custom_before_update_text = s.custom_before_update_text,
        t.custom_before_insert_text = s.custom_before_insert_text,
        t.custom_before_delete_text = s.custom_before_delete_text,
        t.custom_on_update_text = s.custom_on_update_text,
        t.custom_on_insert_text = s.custom_on_insert_text,
        t.custom_on_delete_text = s.custom_on_delete_text,
        t.external_select = s.external_select,
        t.tx_id_expression = s.tx_id_expression,
        t.channel_expression = s.channel_expression,
        t.excluded_column_names = s.excluded_column_names,
        t.included_column_names = s.included_column_names,
        t.sync_key_names = s.sync_key_names,
        t.use_stream_lobs = s.use_stream_lobs,
        t.use_capture_lobs = s.use_capture_lobs,
        t.use_capture_old_data = s.use_capture_old_data,
        t.use_handle_key_updates = s.use_handle_key_updates,
        t.stream_row = s.stream_row,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.source_catalog_name, s.source_schema_name, s.source_table_name, s.channel_id, s.reload_channel_id, s.sync_on_update, s.sync_on_insert, s.sync_on_delete, s.sync_on_incoming_batch, s.name_for_update_trigger, s.name_for_insert_trigger, s.name_for_delete_trigger, s.sync_on_update_condition, s.sync_on_insert_condition, s.sync_on_delete_condition, s.custom_before_update_text, s.custom_before_insert_text, s.custom_before_delete_text, s.custom_on_update_text, s.custom_on_insert_text, s.custom_on_delete_text, s.external_select, s.tx_id_expression, s.channel_expression, s.excluded_column_names, s.included_column_names, s.sync_key_names, s.use_stream_lobs, s.use_capture_lobs, s.use_capture_old_data, s.use_handle_key_updates, s.stream_row, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger t
USING (
    SELECT
        'turn_report_ex' AS trigger_id,
        null AS source_catalog_name,
        null AS source_schema_name,
        'turn_report_ex' AS source_table_name,
        'reports' AS channel_id,
        'reload' AS reload_channel_id,
        1 AS sync_on_update,
        1 AS sync_on_insert,
        0 AS sync_on_delete,
        0 AS sync_on_incoming_batch,
        null AS name_for_update_trigger,
        null AS name_for_insert_trigger,
        null AS name_for_delete_trigger,
        null AS sync_on_update_condition,
        null AS sync_on_insert_condition,
        null AS sync_on_delete_condition,
        null AS custom_before_update_text,
        null AS custom_before_insert_text,
        null AS custom_before_delete_text,
        null AS custom_on_update_text,
        null AS custom_on_insert_text,
        null AS custom_on_delete_text,
        null AS external_select,
        null AS tx_id_expression,
        null AS channel_expression,
        null AS excluded_column_names,
        null AS included_column_names,
        null AS sync_key_names,
        0 AS use_stream_lobs,
        0 AS use_capture_lobs,
        1 AS use_capture_old_data,
        0 AS use_handle_key_updates,
        0 AS stream_row,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_catalog_name = s.source_catalog_name,
        t.source_schema_name = s.source_schema_name,
        t.source_table_name = s.source_table_name,
        t.channel_id = s.channel_id,
        t.reload_channel_id = s.reload_channel_id,
        t.sync_on_update = s.sync_on_update,
        t.sync_on_insert = s.sync_on_insert,
        t.sync_on_delete = s.sync_on_delete,
        t.sync_on_incoming_batch = s.sync_on_incoming_batch,
        t.name_for_update_trigger = s.name_for_update_trigger,
        t.name_for_insert_trigger = s.name_for_insert_trigger,
        t.name_for_delete_trigger = s.name_for_delete_trigger,
        t.sync_on_update_condition = s.sync_on_update_condition,
        t.sync_on_insert_condition = s.sync_on_insert_condition,
        t.sync_on_delete_condition = s.sync_on_delete_condition,
        t.custom_before_update_text = s.custom_before_update_text,
        t.custom_before_insert_text = s.custom_before_insert_text,
        t.custom_before_delete_text = s.custom_before_delete_text,
        t.custom_on_update_text = s.custom_on_update_text,
        t.custom_on_insert_text = s.custom_on_insert_text,
        t.custom_on_delete_text = s.custom_on_delete_text,
        t.external_select = s.external_select,
        t.tx_id_expression = s.tx_id_expression,
        t.channel_expression = s.channel_expression,
        t.excluded_column_names = s.excluded_column_names,
        t.included_column_names = s.included_column_names,
        t.sync_key_names = s.sync_key_names,
        t.use_stream_lobs = s.use_stream_lobs,
        t.use_capture_lobs = s.use_capture_lobs,
        t.use_capture_old_data = s.use_capture_old_data,
        t.use_handle_key_updates = s.use_handle_key_updates,
        t.stream_row = s.stream_row,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.source_catalog_name, s.source_schema_name, s.source_table_name, s.channel_id, s.reload_channel_id, s.sync_on_update, s.sync_on_insert, s.sync_on_delete, s.sync_on_incoming_batch, s.name_for_update_trigger, s.name_for_insert_trigger, s.name_for_delete_trigger, s.sync_on_update_condition, s.sync_on_insert_condition, s.sync_on_delete_condition, s.custom_before_update_text, s.custom_before_insert_text, s.custom_before_delete_text, s.custom_on_update_text, s.custom_on_insert_text, s.custom_on_delete_text, s.external_select, s.tx_id_expression, s.channel_expression, s.excluded_column_names, s.included_column_names, s.sync_key_names, s.use_stream_lobs, s.use_capture_lobs, s.use_capture_old_data, s.use_handle_key_updates, s.stream_row, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger t
USING (
    SELECT
        'turns' AS trigger_id,
        null AS source_catalog_name,
        null AS source_schema_name,
        'turns' AS source_table_name,
        'reports' AS channel_id,
        'reload' AS reload_channel_id,
        1 AS sync_on_update,
        1 AS sync_on_insert,
        0 AS sync_on_delete,
        0 AS sync_on_incoming_batch,
        null AS name_for_update_trigger,
        null AS name_for_insert_trigger,
        null AS name_for_delete_trigger,
        null AS sync_on_update_condition,
        null AS sync_on_insert_condition,
        null AS sync_on_delete_condition,
        null AS custom_before_update_text,
        null AS custom_before_insert_text,
        null AS custom_before_delete_text,
        null AS custom_on_update_text,
        null AS custom_on_insert_text,
        null AS custom_on_delete_text,
        null AS external_select,
        null AS tx_id_expression,
        null AS channel_expression,
        null AS excluded_column_names,
        null AS included_column_names,
        null AS sync_key_names,
        0 AS use_stream_lobs,
        0 AS use_capture_lobs,
        1 AS use_capture_old_data,
        0 AS use_handle_key_updates,
        0 AS stream_row,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_catalog_name = s.source_catalog_name,
        t.source_schema_name = s.source_schema_name,
        t.source_table_name = s.source_table_name,
        t.channel_id = s.channel_id,
        t.reload_channel_id = s.reload_channel_id,
        t.sync_on_update = s.sync_on_update,
        t.sync_on_insert = s.sync_on_insert,
        t.sync_on_delete = s.sync_on_delete,
        t.sync_on_incoming_batch = s.sync_on_incoming_batch,
        t.name_for_update_trigger = s.name_for_update_trigger,
        t.name_for_insert_trigger = s.name_for_insert_trigger,
        t.name_for_delete_trigger = s.name_for_delete_trigger,
        t.sync_on_update_condition = s.sync_on_update_condition,
        t.sync_on_insert_condition = s.sync_on_insert_condition,
        t.sync_on_delete_condition = s.sync_on_delete_condition,
        t.custom_before_update_text = s.custom_before_update_text,
        t.custom_before_insert_text = s.custom_before_insert_text,
        t.custom_before_delete_text = s.custom_before_delete_text,
        t.custom_on_update_text = s.custom_on_update_text,
        t.custom_on_insert_text = s.custom_on_insert_text,
        t.custom_on_delete_text = s.custom_on_delete_text,
        t.external_select = s.external_select,
        t.tx_id_expression = s.tx_id_expression,
        t.channel_expression = s.channel_expression,
        t.excluded_column_names = s.excluded_column_names,
        t.included_column_names = s.included_column_names,
        t.sync_key_names = s.sync_key_names,
        t.use_stream_lobs = s.use_stream_lobs,
        t.use_capture_lobs = s.use_capture_lobs,
        t.use_capture_old_data = s.use_capture_old_data,
        t.use_handle_key_updates = s.use_handle_key_updates,
        t.stream_row = s.stream_row,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.source_catalog_name, s.source_schema_name, s.source_table_name, s.channel_id, s.reload_channel_id, s.sync_on_update, s.sync_on_insert, s.sync_on_delete, s.sync_on_incoming_batch, s.name_for_update_trigger, s.name_for_insert_trigger, s.name_for_delete_trigger, s.sync_on_update_condition, s.sync_on_insert_condition, s.sync_on_delete_condition, s.custom_before_update_text, s.custom_before_insert_text, s.custom_before_delete_text, s.custom_on_update_text, s.custom_on_insert_text, s.custom_on_delete_text, s.external_select, s.tx_id_expression, s.channel_expression, s.excluded_column_names, s.included_column_names, s.sync_key_names, s.use_stream_lobs, s.use_capture_lobs, s.use_capture_old_data, s.use_handle_key_updates, s.stream_row, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger t
USING (
    SELECT
        'photos' AS trigger_id,
        null AS source_catalog_name,
        null AS source_schema_name,
        'photos' AS source_table_name,
        'photos' AS channel_id,
        'reload' AS reload_channel_id,
        1 AS sync_on_update,
        1 AS sync_on_insert,
        0 AS sync_on_delete,
        0 AS sync_on_incoming_batch,
        null AS name_for_update_trigger,
        null AS name_for_insert_trigger,
        null AS name_for_delete_trigger,
        null AS sync_on_update_condition,
        null AS sync_on_insert_condition,
        null AS sync_on_delete_condition,
        null AS custom_before_update_text,
        null AS custom_before_insert_text,
        null AS custom_before_delete_text,
        null AS custom_on_update_text,
        null AS custom_on_insert_text,
        null AS custom_on_delete_text,
        null AS external_select,
        null AS tx_id_expression,
        null AS channel_expression,
        null AS excluded_column_names,
        null AS included_column_names,
        null AS sync_key_names,
        1 AS use_stream_lobs,
        1 AS use_capture_lobs,
        0 AS use_capture_old_data,
        0 AS use_handle_key_updates,
        0 AS stream_row,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_catalog_name = s.source_catalog_name,
        t.source_schema_name = s.source_schema_name,
        t.source_table_name = s.source_table_name,
        t.channel_id = s.channel_id,
        t.reload_channel_id = s.reload_channel_id,
        t.sync_on_update = s.sync_on_update,
        t.sync_on_insert = s.sync_on_insert,
        t.sync_on_delete = s.sync_on_delete,
        t.sync_on_incoming_batch = s.sync_on_incoming_batch,
        t.name_for_update_trigger = s.name_for_update_trigger,
        t.name_for_insert_trigger = s.name_for_insert_trigger,
        t.name_for_delete_trigger = s.name_for_delete_trigger,
        t.sync_on_update_condition = s.sync_on_update_condition,
        t.sync_on_insert_condition = s.sync_on_insert_condition,
        t.sync_on_delete_condition = s.sync_on_delete_condition,
        t.custom_before_update_text = s.custom_before_update_text,
        t.custom_before_insert_text = s.custom_before_insert_text,
        t.custom_before_delete_text = s.custom_before_delete_text,
        t.custom_on_update_text = s.custom_on_update_text,
        t.custom_on_insert_text = s.custom_on_insert_text,
        t.custom_on_delete_text = s.custom_on_delete_text,
        t.external_select = s.external_select,
        t.tx_id_expression = s.tx_id_expression,
        t.channel_expression = s.channel_expression,
        t.excluded_column_names = s.excluded_column_names,
        t.included_column_names = s.included_column_names,
        t.sync_key_names = s.sync_key_names,
        t.use_stream_lobs = s.use_stream_lobs,
        t.use_capture_lobs = s.use_capture_lobs,
        t.use_capture_old_data = s.use_capture_old_data,
        t.use_handle_key_updates = s.use_handle_key_updates,
        t.stream_row = s.stream_row,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.source_catalog_name, s.source_schema_name, s.source_table_name, s.channel_id, s.reload_channel_id, s.sync_on_update, s.sync_on_insert, s.sync_on_delete, s.sync_on_incoming_batch, s.name_for_update_trigger, s.name_for_insert_trigger, s.name_for_delete_trigger, s.sync_on_update_condition, s.sync_on_insert_condition, s.sync_on_delete_condition, s.custom_before_update_text, s.custom_before_insert_text, s.custom_before_delete_text, s.custom_on_update_text, s.custom_on_insert_text, s.custom_on_delete_text, s.external_select, s.tx_id_expression, s.channel_expression, s.excluded_column_names, s.included_column_names, s.sync_key_names, s.use_stream_lobs, s.use_capture_lobs, s.use_capture_old_data, s.use_handle_key_updates, s.stream_row, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger t
USING (
    SELECT
        'subscribers_generic' AS trigger_id,
        null AS source_catalog_name,
        null AS source_schema_name,
        'subscribers_generic' AS source_table_name,
        'titles' AS channel_id,
        'reload' AS reload_channel_id,
        1 AS sync_on_update,
        1 AS sync_on_insert,
        1 AS sync_on_delete,
        0 AS sync_on_incoming_batch,
        null AS name_for_update_trigger,
        null AS name_for_insert_trigger,
        null AS name_for_delete_trigger,
        null AS sync_on_update_condition,
        null AS sync_on_insert_condition,
        null AS sync_on_delete_condition,
        null AS custom_before_update_text,
        null AS custom_before_insert_text,
        null AS custom_before_delete_text,
        null AS custom_on_update_text,
        null AS custom_on_insert_text,
        null AS custom_on_delete_text,
        null AS external_select,
        null AS tx_id_expression,
        null AS channel_expression,
        null AS excluded_column_names,
        null AS included_column_names,
        null AS sync_key_names,
        0 AS use_stream_lobs,
        0 AS use_capture_lobs,
        1 AS use_capture_old_data,
        0 AS use_handle_key_updates,
        0 AS stream_row,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_catalog_name = s.source_catalog_name,
        t.source_schema_name = s.source_schema_name,
        t.source_table_name = s.source_table_name,
        t.channel_id = s.channel_id,
        t.reload_channel_id = s.reload_channel_id,
        t.sync_on_update = s.sync_on_update,
        t.sync_on_insert = s.sync_on_insert,
        t.sync_on_delete = s.sync_on_delete,
        t.sync_on_incoming_batch = s.sync_on_incoming_batch,
        t.name_for_update_trigger = s.name_for_update_trigger,
        t.name_for_insert_trigger = s.name_for_insert_trigger,
        t.name_for_delete_trigger = s.name_for_delete_trigger,
        t.sync_on_update_condition = s.sync_on_update_condition,
        t.sync_on_insert_condition = s.sync_on_insert_condition,
        t.sync_on_delete_condition = s.sync_on_delete_condition,
        t.custom_before_update_text = s.custom_before_update_text,
        t.custom_before_insert_text = s.custom_before_insert_text,
        t.custom_before_delete_text = s.custom_before_delete_text,
        t.custom_on_update_text = s.custom_on_update_text,
        t.custom_on_insert_text = s.custom_on_insert_text,
        t.custom_on_delete_text = s.custom_on_delete_text,
        t.external_select = s.external_select,
        t.tx_id_expression = s.tx_id_expression,
        t.channel_expression = s.channel_expression,
        t.excluded_column_names = s.excluded_column_names,
        t.included_column_names = s.included_column_names,
        t.sync_key_names = s.sync_key_names,
        t.use_stream_lobs = s.use_stream_lobs,
        t.use_capture_lobs = s.use_capture_lobs,
        t.use_capture_old_data = s.use_capture_old_data,
        t.use_handle_key_updates = s.use_handle_key_updates,
        t.stream_row = s.stream_row,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.source_catalog_name, s.source_schema_name, s.source_table_name, s.channel_id, s.reload_channel_id, s.sync_on_update, s.sync_on_insert, s.sync_on_delete, s.sync_on_incoming_batch, s.name_for_update_trigger, s.name_for_insert_trigger, s.name_for_delete_trigger, s.sync_on_update_condition, s.sync_on_insert_condition, s.sync_on_delete_condition, s.custom_before_update_text, s.custom_before_insert_text, s.custom_before_delete_text, s.custom_on_update_text, s.custom_on_insert_text, s.custom_on_delete_text, s.external_select, s.tx_id_expression, s.channel_expression, s.excluded_column_names, s.included_column_names, s.sync_key_names, s.use_stream_lobs, s.use_capture_lobs, s.use_capture_old_data, s.use_handle_key_updates, s.stream_row, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger t
USING (
    SELECT
        'transaction_items' AS trigger_id,
        null AS source_catalog_name,
        null AS source_schema_name,
        'transaction_items' AS source_table_name,
        'transactions' AS channel_id,
        'reload' AS reload_channel_id,
        1 AS sync_on_update,
        1 AS sync_on_insert,
        0 AS sync_on_delete,
        0 AS sync_on_incoming_batch,
        null AS name_for_update_trigger,
        null AS name_for_insert_trigger,
        null AS name_for_delete_trigger,
        null AS sync_on_update_condition,
        null AS sync_on_insert_condition,
        null AS sync_on_delete_condition,
        null AS custom_before_update_text,
        null AS custom_before_insert_text,
        null AS custom_before_delete_text,
        null AS custom_on_update_text,
        null AS custom_on_insert_text,
        null AS custom_on_delete_text,
        null AS external_select,
        null AS tx_id_expression,
        null AS channel_expression,
        null AS excluded_column_names,
        null AS included_column_names,
        null AS sync_key_names,
        0 AS use_stream_lobs,
        0 AS use_capture_lobs,
        1 AS use_capture_old_data,
        0 AS use_handle_key_updates,
        0 AS stream_row,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_catalog_name = s.source_catalog_name,
        t.source_schema_name = s.source_schema_name,
        t.source_table_name = s.source_table_name,
        t.channel_id = s.channel_id,
        t.reload_channel_id = s.reload_channel_id,
        t.sync_on_update = s.sync_on_update,
        t.sync_on_insert = s.sync_on_insert,
        t.sync_on_delete = s.sync_on_delete,
        t.sync_on_incoming_batch = s.sync_on_incoming_batch,
        t.name_for_update_trigger = s.name_for_update_trigger,
        t.name_for_insert_trigger = s.name_for_insert_trigger,
        t.name_for_delete_trigger = s.name_for_delete_trigger,
        t.sync_on_update_condition = s.sync_on_update_condition,
        t.sync_on_insert_condition = s.sync_on_insert_condition,
        t.sync_on_delete_condition = s.sync_on_delete_condition,
        t.custom_before_update_text = s.custom_before_update_text,
        t.custom_before_insert_text = s.custom_before_insert_text,
        t.custom_before_delete_text = s.custom_before_delete_text,
        t.custom_on_update_text = s.custom_on_update_text,
        t.custom_on_insert_text = s.custom_on_insert_text,
        t.custom_on_delete_text = s.custom_on_delete_text,
        t.external_select = s.external_select,
        t.tx_id_expression = s.tx_id_expression,
        t.channel_expression = s.channel_expression,
        t.excluded_column_names = s.excluded_column_names,
        t.included_column_names = s.included_column_names,
        t.sync_key_names = s.sync_key_names,
        t.use_stream_lobs = s.use_stream_lobs,
        t.use_capture_lobs = s.use_capture_lobs,
        t.use_capture_old_data = s.use_capture_old_data,
        t.use_handle_key_updates = s.use_handle_key_updates,
        t.stream_row = s.stream_row,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.source_catalog_name, s.source_schema_name, s.source_table_name, s.channel_id, s.reload_channel_id, s.sync_on_update, s.sync_on_insert, s.sync_on_delete, s.sync_on_incoming_batch, s.name_for_update_trigger, s.name_for_insert_trigger, s.name_for_delete_trigger, s.sync_on_update_condition, s.sync_on_insert_condition, s.sync_on_delete_condition, s.custom_before_update_text, s.custom_before_insert_text, s.custom_before_delete_text, s.custom_on_update_text, s.custom_on_insert_text, s.custom_on_delete_text, s.external_select, s.tx_id_expression, s.channel_expression, s.excluded_column_names, s.included_column_names, s.sync_key_names, s.use_stream_lobs, s.use_capture_lobs, s.use_capture_old_data, s.use_handle_key_updates, s.stream_row, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger_router t
USING (
    SELECT
        'alarms' AS trigger_id,
        '1_2_identity' AS router_id,
        1 AS enabled,
        300 AS initial_load_order,
        null AS initial_load_select,
        null AS initial_load_delete_stmt,
        0 AS ping_back_enabled,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id AND
    t.router_id = s.router_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.enabled = s.enabled,
        t.initial_load_order = s.initial_load_order,
        t.initial_load_select = s.initial_load_select,
        t.initial_load_delete_stmt = s.initial_load_delete_stmt,
        t.ping_back_enabled = s.ping_back_enabled,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.router_id, s.enabled, s.initial_load_order, s.initial_load_select, s.initial_load_delete_stmt, s.ping_back_enabled, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger_router t
USING (
    SELECT
        'blacklisted_plates' AS trigger_id,
        '2_1_identity' AS router_id,
        1 AS enabled,
        225 AS initial_load_order,
        null AS initial_load_select,
        null AS initial_load_delete_stmt,
        0 AS ping_back_enabled,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id AND
    t.router_id = s.router_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.enabled = s.enabled,
        t.initial_load_order = s.initial_load_order,
        t.initial_load_select = s.initial_load_select,
        t.initial_load_delete_stmt = s.initial_load_delete_stmt,
        t.ping_back_enabled = s.ping_back_enabled,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.router_id, s.enabled, s.initial_load_order, s.initial_load_select, s.initial_load_delete_stmt, s.ping_back_enabled, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger_router t
USING (
    SELECT
        'class_counters' AS trigger_id,
        '1_2_identity' AS router_id,
        1 AS enabled,
        300 AS initial_load_order,
        null AS initial_load_select,
        null AS initial_load_delete_stmt,
        0 AS ping_back_enabled,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id AND
    t.router_id = s.router_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.enabled = s.enabled,
        t.initial_load_order = s.initial_load_order,
        t.initial_load_select = s.initial_load_select,
        t.initial_load_delete_stmt = s.initial_load_delete_stmt,
        t.ping_back_enabled = s.ping_back_enabled,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.router_id, s.enabled, s.initial_load_order, s.initial_load_select, s.initial_load_delete_stmt, s.ping_back_enabled, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger_router t
USING (
    SELECT
        'documentinfo' AS trigger_id,
        '2_1_identity' AS router_id,
        1 AS enabled,
        210 AS initial_load_order,
        null AS initial_load_select,
        null AS initial_load_delete_stmt,
        0 AS ping_back_enabled,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id AND
    t.router_id = s.router_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.enabled = s.enabled,
        t.initial_load_order = s.initial_load_order,
        t.initial_load_select = s.initial_load_select,
        t.initial_load_delete_stmt = s.initial_load_delete_stmt,
        t.ping_back_enabled = s.ping_back_enabled,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.router_id, s.enabled, s.initial_load_order, s.initial_load_select, s.initial_load_delete_stmt, s.ping_back_enabled, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger_router t
USING (
    SELECT
        'emergency_passages' AS trigger_id,
        '1_2_identity' AS router_id,
        1 AS enabled,
        190 AS initial_load_order,
        null AS initial_load_select,
        null AS initial_load_delete_stmt,
        0 AS ping_back_enabled,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id AND
    t.router_id = s.router_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.enabled = s.enabled,
        t.initial_load_order = s.initial_load_order,
        t.initial_load_select = s.initial_load_select,
        t.initial_load_delete_stmt = s.initial_load_delete_stmt,
        t.ping_back_enabled = s.ping_back_enabled,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.router_id, s.enabled, s.initial_load_order, s.initial_load_select, s.initial_load_delete_stmt, s.ping_back_enabled, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger_router t
USING (
    SELECT
        'emergency_types' AS trigger_id,
        '2_1_identity' AS router_id,
        1 AS enabled,
        500 AS initial_load_order,
        null AS initial_load_select,
        null AS initial_load_delete_stmt,
        0 AS ping_back_enabled,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id AND
    t.router_id = s.router_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.enabled = s.enabled,
        t.initial_load_order = s.initial_load_order,
        t.initial_load_select = s.initial_load_select,
        t.initial_load_delete_stmt = s.initial_load_delete_stmt,
        t.ping_back_enabled = s.ping_back_enabled,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.router_id, s.enabled, s.initial_load_order, s.initial_load_select, s.initial_load_delete_stmt, s.ping_back_enabled, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger_router t
USING (
    SELECT
        'farecodes' AS trigger_id,
        '2_1_identity' AS router_id,
        1 AS enabled,
        105 AS initial_load_order,
        null AS initial_load_select,
        null AS initial_load_delete_stmt,
        0 AS ping_back_enabled,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id AND
    t.router_id = s.router_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.enabled = s.enabled,
        t.initial_load_order = s.initial_load_order,
        t.initial_load_select = s.initial_load_select,
        t.initial_load_delete_stmt = s.initial_load_delete_stmt,
        t.ping_back_enabled = s.ping_back_enabled,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.router_id, s.enabled, s.initial_load_order, s.initial_load_select, s.initial_load_delete_stmt, s.ping_back_enabled, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger_router t
USING (
    SELECT
        'fareinfo' AS trigger_id,
        '2_1_identity' AS router_id,
        1 AS enabled,
        105 AS initial_load_order,
        null AS initial_load_select,
        null AS initial_load_delete_stmt,
        0 AS ping_back_enabled,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id AND
    t.router_id = s.router_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.enabled = s.enabled,
        t.initial_load_order = s.initial_load_order,
        t.initial_load_select = s.initial_load_select,
        t.initial_load_delete_stmt = s.initial_load_delete_stmt,
        t.ping_back_enabled = s.ping_back_enabled,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.router_id, s.enabled, s.initial_load_order, s.initial_load_select, s.initial_load_delete_stmt, s.ping_back_enabled, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger_router t
USING (
    SELECT
        'fares' AS trigger_id,
        '2_1_identity' AS router_id,
        1 AS enabled,
        105 AS initial_load_order,
        null AS initial_load_select,
        null AS initial_load_delete_stmt,
        0 AS ping_back_enabled,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id AND
    t.router_id = s.router_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.enabled = s.enabled,
        t.initial_load_order = s.initial_load_order,
        t.initial_load_select = s.initial_load_select,
        t.initial_load_delete_stmt = s.initial_load_delete_stmt,
        t.ping_back_enabled = s.ping_back_enabled,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.router_id, s.enabled, s.initial_load_order, s.initial_load_select, s.initial_load_delete_stmt, s.ping_back_enabled, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger_router t
USING (
    SELECT
        'fiscaloperations' AS trigger_id,
        '1_2_identity' AS router_id,
        1 AS enabled,
        110 AS initial_load_order,
        null AS initial_load_select,
        null AS initial_load_delete_stmt,
        0 AS ping_back_enabled,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id AND
    t.router_id = s.router_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.enabled = s.enabled,
        t.initial_load_order = s.initial_load_order,
        t.initial_load_select = s.initial_load_select,
        t.initial_load_delete_stmt = s.initial_load_delete_stmt,
        t.ping_back_enabled = s.ping_back_enabled,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.router_id, s.enabled, s.initial_load_order, s.initial_load_select, s.initial_load_delete_stmt, s.ping_back_enabled, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger_router t
USING (
    SELECT
        'grnz' AS trigger_id,
        '1_2_identity' AS router_id,
        1 AS enabled,
        134 AS initial_load_order,
        null AS initial_load_select,
        null AS initial_load_delete_stmt,
        0 AS ping_back_enabled,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id AND
    t.router_id = s.router_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.enabled = s.enabled,
        t.initial_load_order = s.initial_load_order,
        t.initial_load_select = s.initial_load_select,
        t.initial_load_delete_stmt = s.initial_load_delete_stmt,
        t.ping_back_enabled = s.ping_back_enabled,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.router_id, s.enabled, s.initial_load_order, s.initial_load_select, s.initial_load_delete_stmt, s.ping_back_enabled, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger_router t
USING (
    SELECT
        'ious' AS trigger_id,
        '1_2_identity' AS router_id,
        1 AS enabled,
        190 AS initial_load_order,
        null AS initial_load_select,
        null AS initial_load_delete_stmt,
        0 AS ping_back_enabled,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id AND
    t.router_id = s.router_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.enabled = s.enabled,
        t.initial_load_order = s.initial_load_order,
        t.initial_load_select = s.initial_load_select,
        t.initial_load_delete_stmt = s.initial_load_delete_stmt,
        t.ping_back_enabled = s.ping_back_enabled,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.router_id, s.enabled, s.initial_load_order, s.initial_load_select, s.initial_load_delete_stmt, s.ping_back_enabled, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger_router t
USING (
    SELECT
        'journeyinfo' AS trigger_id,
        '2_1_identity' AS router_id,
        1 AS enabled,
        200 AS initial_load_order,
        null AS initial_load_select,
        null AS initial_load_delete_stmt,
        0 AS ping_back_enabled,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id AND
    t.router_id = s.router_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.enabled = s.enabled,
        t.initial_load_order = s.initial_load_order,
        t.initial_load_select = s.initial_load_select,
        t.initial_load_delete_stmt = s.initial_load_delete_stmt,
        t.ping_back_enabled = s.ping_back_enabled,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.router_id, s.enabled, s.initial_load_order, s.initial_load_select, s.initial_load_delete_stmt, s.ping_back_enabled, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger_router t
USING (
    SELECT
        'journeys' AS trigger_id,
        '2_1_identity' AS router_id,
        1 AS enabled,
        200 AS initial_load_order,
        null AS initial_load_select,
        null AS initial_load_delete_stmt,
        0 AS ping_back_enabled,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id AND
    t.router_id = s.router_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.enabled = s.enabled,
        t.initial_load_order = s.initial_load_order,
        t.initial_load_select = s.initial_load_select,
        t.initial_load_delete_stmt = s.initial_load_delete_stmt,
        t.ping_back_enabled = s.ping_back_enabled,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.router_id, s.enabled, s.initial_load_order, s.initial_load_select, s.initial_load_delete_stmt, s.ping_back_enabled, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger_router t
USING (
    SELECT
        'lane_ids' AS trigger_id,
        '2_1_identity' AS router_id,
        1 AS enabled,
        500 AS initial_load_order,
        null AS initial_load_select,
        null AS initial_load_delete_stmt,
        0 AS ping_back_enabled,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id AND
    t.router_id = s.router_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.enabled = s.enabled,
        t.initial_load_order = s.initial_load_order,
        t.initial_load_select = s.initial_load_select,
        t.initial_load_delete_stmt = s.initial_load_delete_stmt,
        t.ping_back_enabled = s.ping_back_enabled,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.router_id, s.enabled, s.initial_load_order, s.initial_load_select, s.initial_load_delete_stmt, s.ping_back_enabled, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger_router t
USING (
    SELECT
        'listinfo' AS trigger_id,
        '2_1_identity' AS router_id,
        1 AS enabled,
        500 AS initial_load_order,
        null AS initial_load_select,
        null AS initial_load_delete_stmt,
        0 AS ping_back_enabled,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id AND
    t.router_id = s.router_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.enabled = s.enabled,
        t.initial_load_order = s.initial_load_order,
        t.initial_load_select = s.initial_load_select,
        t.initial_load_delete_stmt = s.initial_load_delete_stmt,
        t.ping_back_enabled = s.ping_back_enabled,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.router_id, s.enabled, s.initial_load_order, s.initial_load_select, s.initial_load_delete_stmt, s.ping_back_enabled, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger_router t
USING (
    SELECT
        'modulation' AS trigger_id,
        '2_1_identity' AS router_id,
        1 AS enabled,
        105 AS initial_load_order,
        null AS initial_load_select,
        null AS initial_load_delete_stmt,
        0 AS ping_back_enabled,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id AND
    t.router_id = s.router_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.enabled = s.enabled,
        t.initial_load_order = s.initial_load_order,
        t.initial_load_select = s.initial_load_select,
        t.initial_load_delete_stmt = s.initial_load_delete_stmt,
        t.ping_back_enabled = s.ping_back_enabled,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.router_id, s.enabled, s.initial_load_order, s.initial_load_select, s.initial_load_delete_stmt, s.ping_back_enabled, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger_router t
USING (
    SELECT
        'modulationcodes' AS trigger_id,
        '2_1_identity' AS router_id,
        1 AS enabled,
        105 AS initial_load_order,
        null AS initial_load_select,
        null AS initial_load_delete_stmt,
        0 AS ping_back_enabled,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id AND
    t.router_id = s.router_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.enabled = s.enabled,
        t.initial_load_order = s.initial_load_order,
        t.initial_load_select = s.initial_load_select,
        t.initial_load_delete_stmt = s.initial_load_delete_stmt,
        t.ping_back_enabled = s.ping_back_enabled,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.router_id, s.enabled, s.initial_load_order, s.initial_load_select, s.initial_load_delete_stmt, s.ping_back_enabled, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger_router t
USING (
    SELECT
        'modulationinfo' AS trigger_id,
        '2_1_identity' AS router_id,
        1 AS enabled,
        105 AS initial_load_order,
        null AS initial_load_select,
        null AS initial_load_delete_stmt,
        0 AS ping_back_enabled,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id AND
    t.router_id = s.router_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.enabled = s.enabled,
        t.initial_load_order = s.initial_load_order,
        t.initial_load_select = s.initial_load_select,
        t.initial_load_delete_stmt = s.initial_load_delete_stmt,
        t.ping_back_enabled = s.ping_back_enabled,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.router_id, s.enabled, s.initial_load_order, s.initial_load_select, s.initial_load_delete_stmt, s.ping_back_enabled, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger_router t
USING (
    SELECT
        'mop_counters' AS trigger_id,
        '1_2_identity' AS router_id,
        1 AS enabled,
        300 AS initial_load_order,
        null AS initial_load_select,
        null AS initial_load_delete_stmt,
        0 AS ping_back_enabled,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id AND
    t.router_id = s.router_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.enabled = s.enabled,
        t.initial_load_order = s.initial_load_order,
        t.initial_load_select = s.initial_load_select,
        t.initial_load_delete_stmt = s.initial_load_delete_stmt,
        t.ping_back_enabled = s.ping_back_enabled,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.router_id, s.enabled, s.initial_load_order, s.initial_load_select, s.initial_load_delete_stmt, s.ping_back_enabled, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger_router t
USING (
    SELECT
        'mopobservation_counters' AS trigger_id,
        '1_2_identity' AS router_id,
        1 AS enabled,
        300 AS initial_load_order,
        null AS initial_load_select,
        null AS initial_load_delete_stmt,
        0 AS ping_back_enabled,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id AND
    t.router_id = s.router_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.enabled = s.enabled,
        t.initial_load_order = s.initial_load_order,
        t.initial_load_select = s.initial_load_select,
        t.initial_load_delete_stmt = s.initial_load_delete_stmt,
        t.ping_back_enabled = s.ping_back_enabled,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.router_id, s.enabled, s.initial_load_order, s.initial_load_select, s.initial_load_delete_stmt, s.ping_back_enabled, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger_router t
USING (
    SELECT
        'mopobservationcodes' AS trigger_id,
        '2_1_identity' AS router_id,
        1 AS enabled,
        210 AS initial_load_order,
        null AS initial_load_select,
        null AS initial_load_delete_stmt,
        0 AS ping_back_enabled,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id AND
    t.router_id = s.router_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.enabled = s.enabled,
        t.initial_load_order = s.initial_load_order,
        t.initial_load_select = s.initial_load_select,
        t.initial_load_delete_stmt = s.initial_load_delete_stmt,
        t.ping_back_enabled = s.ping_back_enabled,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.router_id, s.enabled, s.initial_load_order, s.initial_load_select, s.initial_load_delete_stmt, s.ping_back_enabled, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger_router t
USING (
    SELECT
        'moptypes' AS trigger_id,
        '2_1_identity' AS router_id,
        1 AS enabled,
        210 AS initial_load_order,
        null AS initial_load_select,
        null AS initial_load_delete_stmt,
        0 AS ping_back_enabled,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id AND
    t.router_id = s.router_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.enabled = s.enabled,
        t.initial_load_order = s.initial_load_order,
        t.initial_load_select = s.initial_load_select,
        t.initial_load_delete_stmt = s.initial_load_delete_stmt,
        t.ping_back_enabled = s.ping_back_enabled,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.router_id, s.enabled, s.initial_load_order, s.initial_load_select, s.initial_load_delete_stmt, s.ping_back_enabled, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger_router t
USING (
    SELECT
        'obe_cardme' AS trigger_id,
        '2_1_identity' AS router_id,
        1 AS enabled,
        200 AS initial_load_order,
        null AS initial_load_select,
        null AS initial_load_delete_stmt,
        0 AS ping_back_enabled,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id AND
    t.router_id = s.router_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.enabled = s.enabled,
        t.initial_load_order = s.initial_load_order,
        t.initial_load_select = s.initial_load_select,
        t.initial_load_delete_stmt = s.initial_load_delete_stmt,
        t.ping_back_enabled = s.ping_back_enabled,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.router_id, s.enabled, s.initial_load_order, s.initial_load_select, s.initial_load_delete_stmt, s.ping_back_enabled, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger_router t
USING (
    SELECT
        'obe_issuers' AS trigger_id,
        '2_1_identity' AS router_id,
        1 AS enabled,
        200 AS initial_load_order,
        null AS initial_load_select,
        null AS initial_load_delete_stmt,
        0 AS ping_back_enabled,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id AND
    t.router_id = s.router_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.enabled = s.enabled,
        t.initial_load_order = s.initial_load_order,
        t.initial_load_select = s.initial_load_select,
        t.initial_load_delete_stmt = s.initial_load_delete_stmt,
        t.ping_back_enabled = s.ping_back_enabled,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.router_id, s.enabled, s.initial_load_order, s.initial_load_select, s.initial_load_delete_stmt, s.ping_back_enabled, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger_router t
USING (
    SELECT
        'obe_models' AS trigger_id,
        '2_1_identity' AS router_id,
        1 AS enabled,
        200 AS initial_load_order,
        null AS initial_load_select,
        null AS initial_load_delete_stmt,
        0 AS ping_back_enabled,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id AND
    t.router_id = s.router_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.enabled = s.enabled,
        t.initial_load_order = s.initial_load_order,
        t.initial_load_select = s.initial_load_select,
        t.initial_load_delete_stmt = s.initial_load_delete_stmt,
        t.ping_back_enabled = s.ping_back_enabled,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.router_id, s.enabled, s.initial_load_order, s.initial_load_select, s.initial_load_delete_stmt, s.ping_back_enabled, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger_router t
USING (
    SELECT
        'obu_data' AS trigger_id,
        '1_2_identity' AS router_id,
        1 AS enabled,
        110 AS initial_load_order,
        null AS initial_load_select,
        null AS initial_load_delete_stmt,
        0 AS ping_back_enabled,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id AND
    t.router_id = s.router_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.enabled = s.enabled,
        t.initial_load_order = s.initial_load_order,
        t.initial_load_select = s.initial_load_select,
        t.initial_load_delete_stmt = s.initial_load_delete_stmt,
        t.ping_back_enabled = s.ping_back_enabled,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.router_id, s.enabled, s.initial_load_order, s.initial_load_select, s.initial_load_delete_stmt, s.ping_back_enabled, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger_router t
USING (
    SELECT
        'operation_counters' AS trigger_id,
        '1_2_identity' AS router_id,
        1 AS enabled,
        300 AS initial_load_order,
        null AS initial_load_select,
        null AS initial_load_delete_stmt,
        0 AS ping_back_enabled,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id AND
    t.router_id = s.router_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.enabled = s.enabled,
        t.initial_load_order = s.initial_load_order,
        t.initial_load_select = s.initial_load_select,
        t.initial_load_delete_stmt = s.initial_load_delete_stmt,
        t.ping_back_enabled = s.ping_back_enabled,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.router_id, s.enabled, s.initial_load_order, s.initial_load_select, s.initial_load_delete_stmt, s.ping_back_enabled, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger_router t
USING (
    SELECT
        'operationcodes' AS trigger_id,
        '2_1_identity' AS router_id,
        1 AS enabled,
        210 AS initial_load_order,
        null AS initial_load_select,
        null AS initial_load_delete_stmt,
        0 AS ping_back_enabled,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id AND
    t.router_id = s.router_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.enabled = s.enabled,
        t.initial_load_order = s.initial_load_order,
        t.initial_load_select = s.initial_load_select,
        t.initial_load_delete_stmt = s.initial_load_delete_stmt,
        t.ping_back_enabled = s.ping_back_enabled,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.router_id, s.enabled, s.initial_load_order, s.initial_load_select, s.initial_load_delete_stmt, s.ping_back_enabled, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger_router t
USING (
    SELECT
        'parameterinfo' AS trigger_id,
        '2_1_identity' AS router_id,
        1 AS enabled,
        500 AS initial_load_order,
        null AS initial_load_select,
        null AS initial_load_delete_stmt,
        0 AS ping_back_enabled,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id AND
    t.router_id = s.router_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.enabled = s.enabled,
        t.initial_load_order = s.initial_load_order,
        t.initial_load_select = s.initial_load_select,
        t.initial_load_delete_stmt = s.initial_load_delete_stmt,
        t.ping_back_enabled = s.ping_back_enabled,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.router_id, s.enabled, s.initial_load_order, s.initial_load_select, s.initial_load_delete_stmt, s.ping_back_enabled, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger_router t
USING (
    SELECT
        'parameters' AS trigger_id,
        '2_1_identity' AS router_id,
        1 AS enabled,
        500 AS initial_load_order,
        null AS initial_load_select,
        null AS initial_load_delete_stmt,
        0 AS ping_back_enabled,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id AND
    t.router_id = s.router_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.enabled = s.enabled,
        t.initial_load_order = s.initial_load_order,
        t.initial_load_select = s.initial_load_select,
        t.initial_load_delete_stmt = s.initial_load_delete_stmt,
        t.ping_back_enabled = s.ping_back_enabled,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.router_id, s.enabled, s.initial_load_order, s.initial_load_select, s.initial_load_delete_stmt, s.ping_back_enabled, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger_router t
USING (
    SELECT
        'passageobservation_counters' AS trigger_id,
        '1_2_identity' AS router_id,
        1 AS enabled,
        300 AS initial_load_order,
        null AS initial_load_select,
        null AS initial_load_delete_stmt,
        0 AS ping_back_enabled,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id AND
    t.router_id = s.router_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.enabled = s.enabled,
        t.initial_load_order = s.initial_load_order,
        t.initial_load_select = s.initial_load_select,
        t.initial_load_delete_stmt = s.initial_load_delete_stmt,
        t.ping_back_enabled = s.ping_back_enabled,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.router_id, s.enabled, s.initial_load_order, s.initial_load_select, s.initial_load_delete_stmt, s.ping_back_enabled, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger_router t
USING (
    SELECT
        'passageobservationcodes' AS trigger_id,
        '2_1_identity' AS router_id,
        1 AS enabled,
        210 AS initial_load_order,
        null AS initial_load_select,
        null AS initial_load_delete_stmt,
        0 AS ping_back_enabled,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id AND
    t.router_id = s.router_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.enabled = s.enabled,
        t.initial_load_order = s.initial_load_order,
        t.initial_load_select = s.initial_load_select,
        t.initial_load_delete_stmt = s.initial_load_delete_stmt,
        t.ping_back_enabled = s.ping_back_enabled,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.router_id, s.enabled, s.initial_load_order, s.initial_load_select, s.initial_load_delete_stmt, s.ping_back_enabled, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger_router t
USING (
    SELECT
        'productinfo' AS trigger_id,
        '2_1_identity' AS router_id,
        1 AS enabled,
        210 AS initial_load_order,
        null AS initial_load_select,
        null AS initial_load_delete_stmt,
        0 AS ping_back_enabled,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id AND
    t.router_id = s.router_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.enabled = s.enabled,
        t.initial_load_order = s.initial_load_order,
        t.initial_load_select = s.initial_load_select,
        t.initial_load_delete_stmt = s.initial_load_delete_stmt,
        t.ping_back_enabled = s.ping_back_enabled,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.router_id, s.enabled, s.initial_load_order, s.initial_load_select, s.initial_load_delete_stmt, s.ping_back_enabled, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger_router t
USING (
    SELECT
        'receipt_params' AS trigger_id,
        '2_1_identity' AS router_id,
        1 AS enabled,
        500 AS initial_load_order,
        null AS initial_load_select,
        null AS initial_load_delete_stmt,
        0 AS ping_back_enabled,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id AND
    t.router_id = s.router_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.enabled = s.enabled,
        t.initial_load_order = s.initial_load_order,
        t.initial_load_select = s.initial_load_select,
        t.initial_load_delete_stmt = s.initial_load_delete_stmt,
        t.ping_back_enabled = s.ping_back_enabled,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.router_id, s.enabled, s.initial_load_order, s.initial_load_select, s.initial_load_delete_stmt, s.ping_back_enabled, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger_router t
USING (
    SELECT
        'removedvehicles' AS trigger_id,
        '1_2_identity' AS router_id,
        1 AS enabled,
        300 AS initial_load_order,
        null AS initial_load_select,
        null AS initial_load_delete_stmt,
        0 AS ping_back_enabled,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id AND
    t.router_id = s.router_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.enabled = s.enabled,
        t.initial_load_order = s.initial_load_order,
        t.initial_load_select = s.initial_load_select,
        t.initial_load_delete_stmt = s.initial_load_delete_stmt,
        t.ping_back_enabled = s.ping_back_enabled,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.router_id, s.enabled, s.initial_load_order, s.initial_load_select, s.initial_load_delete_stmt, s.ping_back_enabled, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger_router t
USING (
    SELECT
        'roaming_transactions' AS trigger_id,
        '1_2_identity' AS router_id,
        1 AS enabled,
        110 AS initial_load_order,
        null AS initial_load_select,
        null AS initial_load_delete_stmt,
        0 AS ping_back_enabled,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id AND
    t.router_id = s.router_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.enabled = s.enabled,
        t.initial_load_order = s.initial_load_order,
        t.initial_load_select = s.initial_load_select,
        t.initial_load_delete_stmt = s.initial_load_delete_stmt,
        t.ping_back_enabled = s.ping_back_enabled,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.router_id, s.enabled, s.initial_load_order, s.initial_load_select, s.initial_load_delete_stmt, s.ping_back_enabled, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger_router t
USING (
    SELECT
        'rutoll_costs' AS trigger_id,
        '2_1_identity' AS router_id,
        1 AS enabled,
        105 AS initial_load_order,
        null AS initial_load_select,
        null AS initial_load_delete_stmt,
        0 AS ping_back_enabled,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id AND
    t.router_id = s.router_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.enabled = s.enabled,
        t.initial_load_order = s.initial_load_order,
        t.initial_load_select = s.initial_load_select,
        t.initial_load_delete_stmt = s.initial_load_delete_stmt,
        t.ping_back_enabled = s.ping_back_enabled,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.router_id, s.enabled, s.initial_load_order, s.initial_load_select, s.initial_load_delete_stmt, s.ping_back_enabled, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger_router t
USING (
    SELECT
        'slips' AS trigger_id,
        '1_2_identity' AS router_id,
        1 AS enabled,
        190 AS initial_load_order,
        null AS initial_load_select,
        null AS initial_load_delete_stmt,
        0 AS ping_back_enabled,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id AND
    t.router_id = s.router_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.enabled = s.enabled,
        t.initial_load_order = s.initial_load_order,
        t.initial_load_select = s.initial_load_select,
        t.initial_load_delete_stmt = s.initial_load_delete_stmt,
        t.ping_back_enabled = s.ping_back_enabled,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.router_id, s.enabled, s.initial_load_order, s.initial_load_select, s.initial_load_delete_stmt, s.ping_back_enabled, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger_router t
USING (
    SELECT
        'staff' AS trigger_id,
        '2_1_identity' AS router_id,
        1 AS enabled,
        205 AS initial_load_order,
        null AS initial_load_select,
        null AS initial_load_delete_stmt,
        0 AS ping_back_enabled,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id AND
    t.router_id = s.router_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.enabled = s.enabled,
        t.initial_load_order = s.initial_load_order,
        t.initial_load_select = s.initial_load_select,
        t.initial_load_delete_stmt = s.initial_load_delete_stmt,
        t.ping_back_enabled = s.ping_back_enabled,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.router_id, s.enabled, s.initial_load_order, s.initial_load_select, s.initial_load_delete_stmt, s.ping_back_enabled, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger_router t
USING (
    SELECT
        'staff_card' AS trigger_id,
        '2_1_identity' AS router_id,
        1 AS enabled,
        205 AS initial_load_order,
        null AS initial_load_select,
        null AS initial_load_delete_stmt,
        0 AS ping_back_enabled,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id AND
    t.router_id = s.router_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.enabled = s.enabled,
        t.initial_load_order = s.initial_load_order,
        t.initial_load_select = s.initial_load_select,
        t.initial_load_delete_stmt = s.initial_load_delete_stmt,
        t.ping_back_enabled = s.ping_back_enabled,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.router_id, s.enabled, s.initial_load_order, s.initial_load_select, s.initial_load_delete_stmt, s.ping_back_enabled, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger_router t
USING (
    SELECT
        'staffinfo' AS trigger_id,
        '2_1_identity' AS router_id,
        0 AS enabled,
        205 AS initial_load_order,
        null AS initial_load_select,
        null AS initial_load_delete_stmt,
        0 AS ping_back_enabled,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id AND
    t.router_id = s.router_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.enabled = s.enabled,
        t.initial_load_order = s.initial_load_order,
        t.initial_load_select = s.initial_load_select,
        t.initial_load_delete_stmt = s.initial_load_delete_stmt,
        t.ping_back_enabled = s.ping_back_enabled,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.router_id, s.enabled, s.initial_load_order, s.initial_load_select, s.initial_load_delete_stmt, s.ping_back_enabled, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger_router t
USING (
    SELECT
        'subscribers_ex' AS trigger_id,
        '2_1_identity' AS router_id,
        1 AS enabled,
        110 AS initial_load_order,
        null AS initial_load_select,
        null AS initial_load_delete_stmt,
        0 AS ping_back_enabled,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id AND
    t.router_id = s.router_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.enabled = s.enabled,
        t.initial_load_order = s.initial_load_order,
        t.initial_load_select = s.initial_load_select,
        t.initial_load_delete_stmt = s.initial_load_delete_stmt,
        t.ping_back_enabled = s.ping_back_enabled,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.router_id, s.enabled, s.initial_load_order, s.initial_load_select, s.initial_load_delete_stmt, s.ping_back_enabled, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger_router t
USING (
    SELECT
        'transactions' AS trigger_id,
        '1_2_identity' AS router_id,
        1 AS enabled,
        110 AS initial_load_order,
        null AS initial_load_select,
        null AS initial_load_delete_stmt,
        0 AS ping_back_enabled,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id AND
    t.router_id = s.router_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.enabled = s.enabled,
        t.initial_load_order = s.initial_load_order,
        t.initial_load_select = s.initial_load_select,
        t.initial_load_delete_stmt = s.initial_load_delete_stmt,
        t.ping_back_enabled = s.ping_back_enabled,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.router_id, s.enabled, s.initial_load_order, s.initial_load_select, s.initial_load_delete_stmt, s.ping_back_enabled, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger_router t
USING (
    SELECT
        'transactions_ex' AS trigger_id,
        '1_2_identity' AS router_id,
        1 AS enabled,
        110 AS initial_load_order,
        null AS initial_load_select,
        null AS initial_load_delete_stmt,
        0 AS ping_back_enabled,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id AND
    t.router_id = s.router_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.enabled = s.enabled,
        t.initial_load_order = s.initial_load_order,
        t.initial_load_select = s.initial_load_select,
        t.initial_load_delete_stmt = s.initial_load_delete_stmt,
        t.ping_back_enabled = s.ping_back_enabled,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.router_id, s.enabled, s.initial_load_order, s.initial_load_select, s.initial_load_delete_stmt, s.ping_back_enabled, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger_router t
USING (
    SELECT
        'travel_times' AS trigger_id,
        '2_1_identity' AS router_id,
        1 AS enabled,
        200 AS initial_load_order,
        null AS initial_load_select,
        null AS initial_load_delete_stmt,
        0 AS ping_back_enabled,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id AND
    t.router_id = s.router_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.enabled = s.enabled,
        t.initial_load_order = s.initial_load_order,
        t.initial_load_select = s.initial_load_select,
        t.initial_load_delete_stmt = s.initial_load_delete_stmt,
        t.ping_back_enabled = s.ping_back_enabled,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.router_id, s.enabled, s.initial_load_order, s.initial_load_select, s.initial_load_delete_stmt, s.ping_back_enabled, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger_router t
USING (
    SELECT
        'turn_report' AS trigger_id,
        '1_2_identity' AS router_id,
        1 AS enabled,
        200 AS initial_load_order,
        null AS initial_load_select,
        null AS initial_load_delete_stmt,
        0 AS ping_back_enabled,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id AND
    t.router_id = s.router_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.enabled = s.enabled,
        t.initial_load_order = s.initial_load_order,
        t.initial_load_select = s.initial_load_select,
        t.initial_load_delete_stmt = s.initial_load_delete_stmt,
        t.ping_back_enabled = s.ping_back_enabled,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.router_id, s.enabled, s.initial_load_order, s.initial_load_select, s.initial_load_delete_stmt, s.ping_back_enabled, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger_router t
USING (
    SELECT
        'turn_report_ex' AS trigger_id,
        '1_2_identity' AS router_id,
        1 AS enabled,
        200 AS initial_load_order,
        null AS initial_load_select,
        null AS initial_load_delete_stmt,
        0 AS ping_back_enabled,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id AND
    t.router_id = s.router_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.enabled = s.enabled,
        t.initial_load_order = s.initial_load_order,
        t.initial_load_select = s.initial_load_select,
        t.initial_load_delete_stmt = s.initial_load_delete_stmt,
        t.ping_back_enabled = s.ping_back_enabled,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.router_id, s.enabled, s.initial_load_order, s.initial_load_select, s.initial_load_delete_stmt, s.ping_back_enabled, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger_router t
USING (
    SELECT
        'turns' AS trigger_id,
        '1_2_identity' AS router_id,
        1 AS enabled,
        200 AS initial_load_order,
        null AS initial_load_select,
        null AS initial_load_delete_stmt,
        0 AS ping_back_enabled,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id AND
    t.router_id = s.router_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.enabled = s.enabled,
        t.initial_load_order = s.initial_load_order,
        t.initial_load_select = s.initial_load_select,
        t.initial_load_delete_stmt = s.initial_load_delete_stmt,
        t.ping_back_enabled = s.ping_back_enabled,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.router_id, s.enabled, s.initial_load_order, s.initial_load_select, s.initial_load_delete_stmt, s.ping_back_enabled, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger_router t
USING (
    SELECT
        'photos' AS trigger_id,
        '1_2_identity' AS router_id,
        1 AS enabled,
        300 AS initial_load_order,
        null AS initial_load_select,
        null AS initial_load_delete_stmt,
        0 AS ping_back_enabled,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id AND
    t.router_id = s.router_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.enabled = s.enabled,
        t.initial_load_order = s.initial_load_order,
        t.initial_load_select = s.initial_load_select,
        t.initial_load_delete_stmt = s.initial_load_delete_stmt,
        t.ping_back_enabled = s.ping_back_enabled,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.router_id, s.enabled, s.initial_load_order, s.initial_load_select, s.initial_load_delete_stmt, s.ping_back_enabled, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger_router t
USING (
    SELECT
        'roaming_subscribers' AS trigger_id,
        '2_1_identity' AS router_id,
        1 AS enabled,
        110 AS initial_load_order,
        null AS initial_load_select,
        null AS initial_load_delete_stmt,
        0 AS ping_back_enabled,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id AND
    t.router_id = s.router_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.enabled = s.enabled,
        t.initial_load_order = s.initial_load_order,
        t.initial_load_select = s.initial_load_select,
        t.initial_load_delete_stmt = s.initial_load_delete_stmt,
        t.ping_back_enabled = s.ping_back_enabled,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.router_id, s.enabled, s.initial_load_order, s.initial_load_select, s.initial_load_delete_stmt, s.ping_back_enabled, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger_router t
USING (
    SELECT
        'ETS_providers' AS trigger_id,
        '2_1_identity' AS router_id,
        1 AS enabled,
        110 AS initial_load_order,
        null AS initial_load_select,
        null AS initial_load_delete_stmt,
        0 AS ping_back_enabled,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id AND
    t.router_id = s.router_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.enabled = s.enabled,
        t.initial_load_order = s.initial_load_order,
        t.initial_load_select = s.initial_load_select,
        t.initial_load_delete_stmt = s.initial_load_delete_stmt,
        t.ping_back_enabled = s.ping_back_enabled,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.router_id, s.enabled, s.initial_load_order, s.initial_load_select, s.initial_load_delete_stmt, s.ping_back_enabled, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger_router t
USING (
    SELECT
        'subscribers' AS trigger_id,
        '2_1_identity' AS router_id,
        1 AS enabled,
        110 AS initial_load_order,
        null AS initial_load_select,
        null AS initial_load_delete_stmt,
        0 AS ping_back_enabled,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id AND
    t.router_id = s.router_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.enabled = s.enabled,
        t.initial_load_order = s.initial_load_order,
        t.initial_load_select = s.initial_load_select,
        t.initial_load_delete_stmt = s.initial_load_delete_stmt,
        t.ping_back_enabled = s.ping_back_enabled,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.router_id, s.enabled, s.initial_load_order, s.initial_load_select, s.initial_load_delete_stmt, s.ping_back_enabled, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger_router t
USING (
    SELECT
        'roaming_versions' AS trigger_id,
        '2_1_identity' AS router_id,
        0 AS enabled,
        110 AS initial_load_order,
        null AS initial_load_select,
        null AS initial_load_delete_stmt,
        0 AS ping_back_enabled,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id AND
    t.router_id = s.router_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.enabled = s.enabled,
        t.initial_load_order = s.initial_load_order,
        t.initial_load_select = s.initial_load_select,
        t.initial_load_delete_stmt = s.initial_load_delete_stmt,
        t.ping_back_enabled = s.ping_back_enabled,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.router_id, s.enabled, s.initial_load_order, s.initial_load_select, s.initial_load_delete_stmt, s.ping_back_enabled, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger_router t
USING (
    SELECT
        'rutoll_versions' AS trigger_id,
        '2_1_identity' AS router_id,
        1 AS enabled,
        105 AS initial_load_order,
        null AS initial_load_select,
        null AS initial_load_delete_stmt,
        0 AS ping_back_enabled,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id AND
    t.router_id = s.router_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.enabled = s.enabled,
        t.initial_load_order = s.initial_load_order,
        t.initial_load_select = s.initial_load_select,
        t.initial_load_delete_stmt = s.initial_load_delete_stmt,
        t.ping_back_enabled = s.ping_back_enabled,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.router_id, s.enabled, s.initial_load_order, s.initial_load_select, s.initial_load_delete_stmt, s.ping_back_enabled, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger_router t
USING (
    SELECT
        'subscribers_generic' AS trigger_id,
        '2_1_identity' AS router_id,
        1 AS enabled,
        110 AS initial_load_order,
        null AS initial_load_select,
        null AS initial_load_delete_stmt,
        0 AS ping_back_enabled,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id AND
    t.router_id = s.router_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.enabled = s.enabled,
        t.initial_load_order = s.initial_load_order,
        t.initial_load_select = s.initial_load_select,
        t.initial_load_delete_stmt = s.initial_load_delete_stmt,
        t.ping_back_enabled = s.ping_back_enabled,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.router_id, s.enabled, s.initial_load_order, s.initial_load_select, s.initial_load_delete_stmt, s.ping_back_enabled, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_trigger_router t
USING (
    SELECT
        'transaction_items' AS trigger_id,
        '1_2_identity' AS router_id,
        1 AS enabled,
        120 AS initial_load_order,
        null AS initial_load_select,
        null AS initial_load_delete_stmt,
        0 AS ping_back_enabled,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.trigger_id = s.trigger_id AND
    t.router_id = s.router_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.enabled = s.enabled,
        t.initial_load_order = s.initial_load_order,
        t.initial_load_select = s.initial_load_select,
        t.initial_load_delete_stmt = s.initial_load_delete_stmt,
        t.ping_back_enabled = s.ping_back_enabled,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description)
    VALUES (s.trigger_id, s.router_id, s.enabled, s.initial_load_order, s.initial_load_select, s.initial_load_delete_stmt, s.ping_back_enabled, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_table t
USING (
    SELECT
        'tr_alarms' AS transform_id,
        'level1' AS source_node_group_id,
        'level2' AS target_node_group_id,
        'EXTRACT' AS transform_point,
        null AS source_catalog_name,
        null AS source_schema_name,
        'alarms' AS source_table_name,
        null AS target_catalog_name,
        null AS target_schema_name,
        'alarms' AS target_table_name,
        0 AS update_first,
        'UPDATE_COL' AS update_action,
        'DEL_ROW' AS delete_action,
        1 AS transform_order,
        'SPECIFIED' AS column_policy,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_node_group_id = s.source_node_group_id,
        t.target_node_group_id = s.target_node_group_id,
        t.transform_point = s.transform_point,
        t.source_catalog_name = s.source_catalog_name,
        t.source_schema_name = s.source_schema_name,
        t.source_table_name = s.source_table_name,
        t.target_catalog_name = s.target_catalog_name,
        t.target_schema_name = s.target_schema_name,
        t.target_table_name = s.target_table_name,
        t.update_first = s.update_first,
        t.update_action = s.update_action,
        t.delete_action = s.delete_action,
        t.transform_order = s.transform_order,
        t.column_policy = s.column_policy,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, source_node_group_id, target_node_group_id, transform_point, source_catalog_name, source_schema_name, source_table_name, target_catalog_name, target_schema_name, target_table_name, update_first, update_action, delete_action, transform_order, column_policy, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.source_node_group_id, s.target_node_group_id, s.transform_point, s.source_catalog_name, s.source_schema_name, s.source_table_name, s.target_catalog_name, s.target_schema_name, s.target_table_name, s.update_first, s.update_action, s.delete_action, s.transform_order, s.column_policy, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_table t
USING (
    SELECT
        'tr_fareinfo' AS transform_id,
        'level2' AS source_node_group_id,
        'level1' AS target_node_group_id,
        'LOAD' AS transform_point,
        null AS source_catalog_name,
        null AS source_schema_name,
        'fareinfo' AS source_table_name,
        null AS target_catalog_name,
        null AS target_schema_name,
        'fareinfo' AS target_table_name,
        0 AS update_first,
        'UPDATE_COL' AS update_action,
        'DEL_ROW' AS delete_action,
        1 AS transform_order,
        'SPECIFIED' AS column_policy,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_node_group_id = s.source_node_group_id,
        t.target_node_group_id = s.target_node_group_id,
        t.transform_point = s.transform_point,
        t.source_catalog_name = s.source_catalog_name,
        t.source_schema_name = s.source_schema_name,
        t.source_table_name = s.source_table_name,
        t.target_catalog_name = s.target_catalog_name,
        t.target_schema_name = s.target_schema_name,
        t.target_table_name = s.target_table_name,
        t.update_first = s.update_first,
        t.update_action = s.update_action,
        t.delete_action = s.delete_action,
        t.transform_order = s.transform_order,
        t.column_policy = s.column_policy,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, source_node_group_id, target_node_group_id, transform_point, source_catalog_name, source_schema_name, source_table_name, target_catalog_name, target_schema_name, target_table_name, update_first, update_action, delete_action, transform_order, column_policy, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.source_node_group_id, s.target_node_group_id, s.transform_point, s.source_catalog_name, s.source_schema_name, s.source_table_name, s.target_catalog_name, s.target_schema_name, s.target_table_name, s.update_first, s.update_action, s.delete_action, s.transform_order, s.column_policy, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_table t
USING (
    SELECT
        'tr_fiscaloperations' AS transform_id,
        'level1' AS source_node_group_id,
        'level2' AS target_node_group_id,
        'EXTRACT' AS transform_point,
        null AS source_catalog_name,
        null AS source_schema_name,
        'fiscaloperations' AS source_table_name,
        null AS target_catalog_name,
        null AS target_schema_name,
        'fiscaloperations' AS target_table_name,
        0 AS update_first,
        'UPDATE_COL' AS update_action,
        'DEL_ROW' AS delete_action,
        1 AS transform_order,
        'SPECIFIED' AS column_policy,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_node_group_id = s.source_node_group_id,
        t.target_node_group_id = s.target_node_group_id,
        t.transform_point = s.transform_point,
        t.source_catalog_name = s.source_catalog_name,
        t.source_schema_name = s.source_schema_name,
        t.source_table_name = s.source_table_name,
        t.target_catalog_name = s.target_catalog_name,
        t.target_schema_name = s.target_schema_name,
        t.target_table_name = s.target_table_name,
        t.update_first = s.update_first,
        t.update_action = s.update_action,
        t.delete_action = s.delete_action,
        t.transform_order = s.transform_order,
        t.column_policy = s.column_policy,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, source_node_group_id, target_node_group_id, transform_point, source_catalog_name, source_schema_name, source_table_name, target_catalog_name, target_schema_name, target_table_name, update_first, update_action, delete_action, transform_order, column_policy, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.source_node_group_id, s.target_node_group_id, s.transform_point, s.source_catalog_name, s.source_schema_name, s.source_table_name, s.target_catalog_name, s.target_schema_name, s.target_table_name, s.update_first, s.update_action, s.delete_action, s.transform_order, s.column_policy, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_table t
USING (
    SELECT
        'tr_grnz' AS transform_id,
        'level1' AS source_node_group_id,
        'level2' AS target_node_group_id,
        'EXTRACT' AS transform_point,
        null AS source_catalog_name,
        null AS source_schema_name,
        'grnz' AS source_table_name,
        null AS target_catalog_name,
        null AS target_schema_name,
        'grnz' AS target_table_name,
        0 AS update_first,
        'UPDATE_COL' AS update_action,
        'DEL_ROW' AS delete_action,
        1 AS transform_order,
        'SPECIFIED' AS column_policy,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_node_group_id = s.source_node_group_id,
        t.target_node_group_id = s.target_node_group_id,
        t.transform_point = s.transform_point,
        t.source_catalog_name = s.source_catalog_name,
        t.source_schema_name = s.source_schema_name,
        t.source_table_name = s.source_table_name,
        t.target_catalog_name = s.target_catalog_name,
        t.target_schema_name = s.target_schema_name,
        t.target_table_name = s.target_table_name,
        t.update_first = s.update_first,
        t.update_action = s.update_action,
        t.delete_action = s.delete_action,
        t.transform_order = s.transform_order,
        t.column_policy = s.column_policy,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, source_node_group_id, target_node_group_id, transform_point, source_catalog_name, source_schema_name, source_table_name, target_catalog_name, target_schema_name, target_table_name, update_first, update_action, delete_action, transform_order, column_policy, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.source_node_group_id, s.target_node_group_id, s.transform_point, s.source_catalog_name, s.source_schema_name, s.source_table_name, s.target_catalog_name, s.target_schema_name, s.target_table_name, s.update_first, s.update_action, s.delete_action, s.transform_order, s.column_policy, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_table t
USING (
    SELECT
        'tr_ious' AS transform_id,
        'level1' AS source_node_group_id,
        'level2' AS target_node_group_id,
        'EXTRACT' AS transform_point,
        null AS source_catalog_name,
        null AS source_schema_name,
        'ious' AS source_table_name,
        null AS target_catalog_name,
        null AS target_schema_name,
        'ious' AS target_table_name,
        0 AS update_first,
        'UPDATE_COL' AS update_action,
        'DEL_ROW' AS delete_action,
        1 AS transform_order,
        'SPECIFIED' AS column_policy,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_node_group_id = s.source_node_group_id,
        t.target_node_group_id = s.target_node_group_id,
        t.transform_point = s.transform_point,
        t.source_catalog_name = s.source_catalog_name,
        t.source_schema_name = s.source_schema_name,
        t.source_table_name = s.source_table_name,
        t.target_catalog_name = s.target_catalog_name,
        t.target_schema_name = s.target_schema_name,
        t.target_table_name = s.target_table_name,
        t.update_first = s.update_first,
        t.update_action = s.update_action,
        t.delete_action = s.delete_action,
        t.transform_order = s.transform_order,
        t.column_policy = s.column_policy,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, source_node_group_id, target_node_group_id, transform_point, source_catalog_name, source_schema_name, source_table_name, target_catalog_name, target_schema_name, target_table_name, update_first, update_action, delete_action, transform_order, column_policy, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.source_node_group_id, s.target_node_group_id, s.transform_point, s.source_catalog_name, s.source_schema_name, s.source_table_name, s.target_catalog_name, s.target_schema_name, s.target_table_name, s.update_first, s.update_action, s.delete_action, s.transform_order, s.column_policy, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_table t
USING (
    SELECT
        'tr_modulationinfo' AS transform_id,
        'level2' AS source_node_group_id,
        'level1' AS target_node_group_id,
        'LOAD' AS transform_point,
        null AS source_catalog_name,
        null AS source_schema_name,
        'modulationinfo' AS source_table_name,
        null AS target_catalog_name,
        null AS target_schema_name,
        'modulationinfo' AS target_table_name,
        0 AS update_first,
        'UPDATE_COL' AS update_action,
        'DEL_ROW' AS delete_action,
        1 AS transform_order,
        'SPECIFIED' AS column_policy,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_node_group_id = s.source_node_group_id,
        t.target_node_group_id = s.target_node_group_id,
        t.transform_point = s.transform_point,
        t.source_catalog_name = s.source_catalog_name,
        t.source_schema_name = s.source_schema_name,
        t.source_table_name = s.source_table_name,
        t.target_catalog_name = s.target_catalog_name,
        t.target_schema_name = s.target_schema_name,
        t.target_table_name = s.target_table_name,
        t.update_first = s.update_first,
        t.update_action = s.update_action,
        t.delete_action = s.delete_action,
        t.transform_order = s.transform_order,
        t.column_policy = s.column_policy,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, source_node_group_id, target_node_group_id, transform_point, source_catalog_name, source_schema_name, source_table_name, target_catalog_name, target_schema_name, target_table_name, update_first, update_action, delete_action, transform_order, column_policy, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.source_node_group_id, s.target_node_group_id, s.transform_point, s.source_catalog_name, s.source_schema_name, s.source_table_name, s.target_catalog_name, s.target_schema_name, s.target_table_name, s.update_first, s.update_action, s.delete_action, s.transform_order, s.column_policy, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_table t
USING (
    SELECT
        'tr_obu_data' AS transform_id,
        'level1' AS source_node_group_id,
        'level2' AS target_node_group_id,
        'EXTRACT' AS transform_point,
        null AS source_catalog_name,
        null AS source_schema_name,
        'obu_data' AS source_table_name,
        null AS target_catalog_name,
        null AS target_schema_name,
        'obu_data' AS target_table_name,
        0 AS update_first,
        'UPDATE_COL' AS update_action,
        'DEL_ROW' AS delete_action,
        1 AS transform_order,
        'SPECIFIED' AS column_policy,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_node_group_id = s.source_node_group_id,
        t.target_node_group_id = s.target_node_group_id,
        t.transform_point = s.transform_point,
        t.source_catalog_name = s.source_catalog_name,
        t.source_schema_name = s.source_schema_name,
        t.source_table_name = s.source_table_name,
        t.target_catalog_name = s.target_catalog_name,
        t.target_schema_name = s.target_schema_name,
        t.target_table_name = s.target_table_name,
        t.update_first = s.update_first,
        t.update_action = s.update_action,
        t.delete_action = s.delete_action,
        t.transform_order = s.transform_order,
        t.column_policy = s.column_policy,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, source_node_group_id, target_node_group_id, transform_point, source_catalog_name, source_schema_name, source_table_name, target_catalog_name, target_schema_name, target_table_name, update_first, update_action, delete_action, transform_order, column_policy, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.source_node_group_id, s.target_node_group_id, s.transform_point, s.source_catalog_name, s.source_schema_name, s.source_table_name, s.target_catalog_name, s.target_schema_name, s.target_table_name, s.update_first, s.update_action, s.delete_action, s.transform_order, s.column_policy, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_table t
USING (
    SELECT
        'tr_removedvehicles' AS transform_id,
        'level1' AS source_node_group_id,
        'level2' AS target_node_group_id,
        'EXTRACT' AS transform_point,
        null AS source_catalog_name,
        null AS source_schema_name,
        'removedvehicles' AS source_table_name,
        null AS target_catalog_name,
        null AS target_schema_name,
        'removedvehicles' AS target_table_name,
        0 AS update_first,
        'UPDATE_COL' AS update_action,
        'DEL_ROW' AS delete_action,
        1 AS transform_order,
        'SPECIFIED' AS column_policy,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_node_group_id = s.source_node_group_id,
        t.target_node_group_id = s.target_node_group_id,
        t.transform_point = s.transform_point,
        t.source_catalog_name = s.source_catalog_name,
        t.source_schema_name = s.source_schema_name,
        t.source_table_name = s.source_table_name,
        t.target_catalog_name = s.target_catalog_name,
        t.target_schema_name = s.target_schema_name,
        t.target_table_name = s.target_table_name,
        t.update_first = s.update_first,
        t.update_action = s.update_action,
        t.delete_action = s.delete_action,
        t.transform_order = s.transform_order,
        t.column_policy = s.column_policy,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, source_node_group_id, target_node_group_id, transform_point, source_catalog_name, source_schema_name, source_table_name, target_catalog_name, target_schema_name, target_table_name, update_first, update_action, delete_action, transform_order, column_policy, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.source_node_group_id, s.target_node_group_id, s.transform_point, s.source_catalog_name, s.source_schema_name, s.source_table_name, s.target_catalog_name, s.target_schema_name, s.target_table_name, s.update_first, s.update_action, s.delete_action, s.transform_order, s.column_policy, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_table t
USING (
    SELECT
        'tr_roaming_transactions' AS transform_id,
        'level1' AS source_node_group_id,
        'level2' AS target_node_group_id,
        'EXTRACT' AS transform_point,
        null AS source_catalog_name,
        null AS source_schema_name,
        'roaming_transactions' AS source_table_name,
        null AS target_catalog_name,
        null AS target_schema_name,
        'roaming_transactions' AS target_table_name,
        0 AS update_first,
        'UPDATE_COL' AS update_action,
        'DEL_ROW' AS delete_action,
        1 AS transform_order,
        'SPECIFIED' AS column_policy,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_node_group_id = s.source_node_group_id,
        t.target_node_group_id = s.target_node_group_id,
        t.transform_point = s.transform_point,
        t.source_catalog_name = s.source_catalog_name,
        t.source_schema_name = s.source_schema_name,
        t.source_table_name = s.source_table_name,
        t.target_catalog_name = s.target_catalog_name,
        t.target_schema_name = s.target_schema_name,
        t.target_table_name = s.target_table_name,
        t.update_first = s.update_first,
        t.update_action = s.update_action,
        t.delete_action = s.delete_action,
        t.transform_order = s.transform_order,
        t.column_policy = s.column_policy,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, source_node_group_id, target_node_group_id, transform_point, source_catalog_name, source_schema_name, source_table_name, target_catalog_name, target_schema_name, target_table_name, update_first, update_action, delete_action, transform_order, column_policy, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.source_node_group_id, s.target_node_group_id, s.transform_point, s.source_catalog_name, s.source_schema_name, s.source_table_name, s.target_catalog_name, s.target_schema_name, s.target_table_name, s.update_first, s.update_action, s.delete_action, s.transform_order, s.column_policy, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_table t
USING (
    SELECT
        'tr_staff_card' AS transform_id,
        'level2' AS source_node_group_id,
        'level1' AS target_node_group_id,
        'LOAD' AS transform_point,
        null AS source_catalog_name,
        null AS source_schema_name,
        'staff_card' AS source_table_name,
        null AS target_catalog_name,
        null AS target_schema_name,
        'staff_card' AS target_table_name,
        0 AS update_first,
        'UPDATE_COL' AS update_action,
        'DEL_ROW' AS delete_action,
        1 AS transform_order,
        'SPECIFIED' AS column_policy,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_node_group_id = s.source_node_group_id,
        t.target_node_group_id = s.target_node_group_id,
        t.transform_point = s.transform_point,
        t.source_catalog_name = s.source_catalog_name,
        t.source_schema_name = s.source_schema_name,
        t.source_table_name = s.source_table_name,
        t.target_catalog_name = s.target_catalog_name,
        t.target_schema_name = s.target_schema_name,
        t.target_table_name = s.target_table_name,
        t.update_first = s.update_first,
        t.update_action = s.update_action,
        t.delete_action = s.delete_action,
        t.transform_order = s.transform_order,
        t.column_policy = s.column_policy,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, source_node_group_id, target_node_group_id, transform_point, source_catalog_name, source_schema_name, source_table_name, target_catalog_name, target_schema_name, target_table_name, update_first, update_action, delete_action, transform_order, column_policy, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.source_node_group_id, s.target_node_group_id, s.transform_point, s.source_catalog_name, s.source_schema_name, s.source_table_name, s.target_catalog_name, s.target_schema_name, s.target_table_name, s.update_first, s.update_action, s.delete_action, s.transform_order, s.column_policy, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_table t
USING (
    SELECT
        'tr_transactions' AS transform_id,
        'level1' AS source_node_group_id,
        'level2' AS target_node_group_id,
        'EXTRACT' AS transform_point,
        null AS source_catalog_name,
        null AS source_schema_name,
        'transactions' AS source_table_name,
        null AS target_catalog_name,
        null AS target_schema_name,
        'transactions' AS target_table_name,
        0 AS update_first,
        'UPDATE_COL' AS update_action,
        'DEL_ROW' AS delete_action,
        1 AS transform_order,
        'SPECIFIED' AS column_policy,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_node_group_id = s.source_node_group_id,
        t.target_node_group_id = s.target_node_group_id,
        t.transform_point = s.transform_point,
        t.source_catalog_name = s.source_catalog_name,
        t.source_schema_name = s.source_schema_name,
        t.source_table_name = s.source_table_name,
        t.target_catalog_name = s.target_catalog_name,
        t.target_schema_name = s.target_schema_name,
        t.target_table_name = s.target_table_name,
        t.update_first = s.update_first,
        t.update_action = s.update_action,
        t.delete_action = s.delete_action,
        t.transform_order = s.transform_order,
        t.column_policy = s.column_policy,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, source_node_group_id, target_node_group_id, transform_point, source_catalog_name, source_schema_name, source_table_name, target_catalog_name, target_schema_name, target_table_name, update_first, update_action, delete_action, transform_order, column_policy, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.source_node_group_id, s.target_node_group_id, s.transform_point, s.source_catalog_name, s.source_schema_name, s.source_table_name, s.target_catalog_name, s.target_schema_name, s.target_table_name, s.update_first, s.update_action, s.delete_action, s.transform_order, s.column_policy, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_table t
USING (
    SELECT
        'tr_transactions_ex' AS transform_id,
        'level1' AS source_node_group_id,
        'level2' AS target_node_group_id,
        'EXTRACT' AS transform_point,
        null AS source_catalog_name,
        null AS source_schema_name,
        'transactions_ex' AS source_table_name,
        null AS target_catalog_name,
        null AS target_schema_name,
        'transactions_ex' AS target_table_name,
        0 AS update_first,
        'UPDATE_COL' AS update_action,
        'DEL_ROW' AS delete_action,
        1 AS transform_order,
        'SPECIFIED' AS column_policy,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_node_group_id = s.source_node_group_id,
        t.target_node_group_id = s.target_node_group_id,
        t.transform_point = s.transform_point,
        t.source_catalog_name = s.source_catalog_name,
        t.source_schema_name = s.source_schema_name,
        t.source_table_name = s.source_table_name,
        t.target_catalog_name = s.target_catalog_name,
        t.target_schema_name = s.target_schema_name,
        t.target_table_name = s.target_table_name,
        t.update_first = s.update_first,
        t.update_action = s.update_action,
        t.delete_action = s.delete_action,
        t.transform_order = s.transform_order,
        t.column_policy = s.column_policy,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, source_node_group_id, target_node_group_id, transform_point, source_catalog_name, source_schema_name, source_table_name, target_catalog_name, target_schema_name, target_table_name, update_first, update_action, delete_action, transform_order, column_policy, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.source_node_group_id, s.target_node_group_id, s.transform_point, s.source_catalog_name, s.source_schema_name, s.source_table_name, s.target_catalog_name, s.target_schema_name, s.target_table_name, s.update_first, s.update_action, s.delete_action, s.transform_order, s.column_policy, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_table t
USING (
    SELECT
        'tr_turn_report' AS transform_id,
        'level1' AS source_node_group_id,
        'level2' AS target_node_group_id,
        'EXTRACT' AS transform_point,
        null AS source_catalog_name,
        null AS source_schema_name,
        'turn_report' AS source_table_name,
        null AS target_catalog_name,
        null AS target_schema_name,
        'turn_report' AS target_table_name,
        0 AS update_first,
        'UPDATE_COL' AS update_action,
        'DEL_ROW' AS delete_action,
        1 AS transform_order,
        'SPECIFIED' AS column_policy,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_node_group_id = s.source_node_group_id,
        t.target_node_group_id = s.target_node_group_id,
        t.transform_point = s.transform_point,
        t.source_catalog_name = s.source_catalog_name,
        t.source_schema_name = s.source_schema_name,
        t.source_table_name = s.source_table_name,
        t.target_catalog_name = s.target_catalog_name,
        t.target_schema_name = s.target_schema_name,
        t.target_table_name = s.target_table_name,
        t.update_first = s.update_first,
        t.update_action = s.update_action,
        t.delete_action = s.delete_action,
        t.transform_order = s.transform_order,
        t.column_policy = s.column_policy,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, source_node_group_id, target_node_group_id, transform_point, source_catalog_name, source_schema_name, source_table_name, target_catalog_name, target_schema_name, target_table_name, update_first, update_action, delete_action, transform_order, column_policy, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.source_node_group_id, s.target_node_group_id, s.transform_point, s.source_catalog_name, s.source_schema_name, s.source_table_name, s.target_catalog_name, s.target_schema_name, s.target_table_name, s.update_first, s.update_action, s.delete_action, s.transform_order, s.column_policy, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_table t
USING (
    SELECT
        'tr_turn_report_ex' AS transform_id,
        'level1' AS source_node_group_id,
        'level2' AS target_node_group_id,
        'EXTRACT' AS transform_point,
        null AS source_catalog_name,
        null AS source_schema_name,
        'turn_report_ex' AS source_table_name,
        null AS target_catalog_name,
        null AS target_schema_name,
        'turn_report_ex' AS target_table_name,
        0 AS update_first,
        'UPDATE_COL' AS update_action,
        'DEL_ROW' AS delete_action,
        1 AS transform_order,
        'SPECIFIED' AS column_policy,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_node_group_id = s.source_node_group_id,
        t.target_node_group_id = s.target_node_group_id,
        t.transform_point = s.transform_point,
        t.source_catalog_name = s.source_catalog_name,
        t.source_schema_name = s.source_schema_name,
        t.source_table_name = s.source_table_name,
        t.target_catalog_name = s.target_catalog_name,
        t.target_schema_name = s.target_schema_name,
        t.target_table_name = s.target_table_name,
        t.update_first = s.update_first,
        t.update_action = s.update_action,
        t.delete_action = s.delete_action,
        t.transform_order = s.transform_order,
        t.column_policy = s.column_policy,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, source_node_group_id, target_node_group_id, transform_point, source_catalog_name, source_schema_name, source_table_name, target_catalog_name, target_schema_name, target_table_name, update_first, update_action, delete_action, transform_order, column_policy, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.source_node_group_id, s.target_node_group_id, s.transform_point, s.source_catalog_name, s.source_schema_name, s.source_table_name, s.target_catalog_name, s.target_schema_name, s.target_table_name, s.update_first, s.update_action, s.delete_action, s.transform_order, s.column_policy, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_table t
USING (
    SELECT
        'tr_turns' AS transform_id,
        'level1' AS source_node_group_id,
        'level2' AS target_node_group_id,
        'EXTRACT' AS transform_point,
        null AS source_catalog_name,
        null AS source_schema_name,
        'turns' AS source_table_name,
        null AS target_catalog_name,
        null AS target_schema_name,
        'turns' AS target_table_name,
        0 AS update_first,
        'UPDATE_COL' AS update_action,
        'DEL_ROW' AS delete_action,
        1 AS transform_order,
        'SPECIFIED' AS column_policy,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_node_group_id = s.source_node_group_id,
        t.target_node_group_id = s.target_node_group_id,
        t.transform_point = s.transform_point,
        t.source_catalog_name = s.source_catalog_name,
        t.source_schema_name = s.source_schema_name,
        t.source_table_name = s.source_table_name,
        t.target_catalog_name = s.target_catalog_name,
        t.target_schema_name = s.target_schema_name,
        t.target_table_name = s.target_table_name,
        t.update_first = s.update_first,
        t.update_action = s.update_action,
        t.delete_action = s.delete_action,
        t.transform_order = s.transform_order,
        t.column_policy = s.column_policy,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, source_node_group_id, target_node_group_id, transform_point, source_catalog_name, source_schema_name, source_table_name, target_catalog_name, target_schema_name, target_table_name, update_first, update_action, delete_action, transform_order, column_policy, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.source_node_group_id, s.target_node_group_id, s.transform_point, s.source_catalog_name, s.source_schema_name, s.source_table_name, s.target_catalog_name, s.target_schema_name, s.target_table_name, s.update_first, s.update_action, s.delete_action, s.transform_order, s.column_policy, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_table t
USING (
    SELECT
        'tr_roaming_versions' AS transform_id,
        'level2' AS source_node_group_id,
        'level1' AS target_node_group_id,
        'LOAD' AS transform_point,
        null AS source_catalog_name,
        null AS source_schema_name,
        '_roaming_versions' AS source_table_name,
        null AS target_catalog_name,
        null AS target_schema_name,
        '_roaming_versions' AS target_table_name,
        1 AS update_first,
        'UPDATE_COL' AS update_action,
        'DEL_ROW' AS delete_action,
        1 AS transform_order,
        'SPECIFIED' AS column_policy,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_node_group_id = s.source_node_group_id,
        t.target_node_group_id = s.target_node_group_id,
        t.transform_point = s.transform_point,
        t.source_catalog_name = s.source_catalog_name,
        t.source_schema_name = s.source_schema_name,
        t.source_table_name = s.source_table_name,
        t.target_catalog_name = s.target_catalog_name,
        t.target_schema_name = s.target_schema_name,
        t.target_table_name = s.target_table_name,
        t.update_first = s.update_first,
        t.update_action = s.update_action,
        t.delete_action = s.delete_action,
        t.transform_order = s.transform_order,
        t.column_policy = s.column_policy,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, source_node_group_id, target_node_group_id, transform_point, source_catalog_name, source_schema_name, source_table_name, target_catalog_name, target_schema_name, target_table_name, update_first, update_action, delete_action, transform_order, column_policy, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.source_node_group_id, s.target_node_group_id, s.transform_point, s.source_catalog_name, s.source_schema_name, s.source_table_name, s.target_catalog_name, s.target_schema_name, s.target_table_name, s.update_first, s.update_action, s.delete_action, s.transform_order, s.column_policy, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_table t
USING (
    SELECT
        'tr_subscribers' AS transform_id,
        'level2' AS source_node_group_id,
        'level1' AS target_node_group_id,
        'LOAD' AS transform_point,
        null AS source_catalog_name,
        null AS source_schema_name,
        'subscribers' AS source_table_name,
        null AS target_catalog_name,
        null AS target_schema_name,
        'subscribers' AS target_table_name,
        0 AS update_first,
        'UPDATE_COL' AS update_action,
        'DEL_ROW' AS delete_action,
        1 AS transform_order,
        'SPECIFIED' AS column_policy,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_node_group_id = s.source_node_group_id,
        t.target_node_group_id = s.target_node_group_id,
        t.transform_point = s.transform_point,
        t.source_catalog_name = s.source_catalog_name,
        t.source_schema_name = s.source_schema_name,
        t.source_table_name = s.source_table_name,
        t.target_catalog_name = s.target_catalog_name,
        t.target_schema_name = s.target_schema_name,
        t.target_table_name = s.target_table_name,
        t.update_first = s.update_first,
        t.update_action = s.update_action,
        t.delete_action = s.delete_action,
        t.transform_order = s.transform_order,
        t.column_policy = s.column_policy,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, source_node_group_id, target_node_group_id, transform_point, source_catalog_name, source_schema_name, source_table_name, target_catalog_name, target_schema_name, target_table_name, update_first, update_action, delete_action, transform_order, column_policy, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.source_node_group_id, s.target_node_group_id, s.transform_point, s.source_catalog_name, s.source_schema_name, s.source_table_name, s.target_catalog_name, s.target_schema_name, s.target_table_name, s.update_first, s.update_action, s.delete_action, s.transform_order, s.column_policy, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_table t
USING (
    SELECT
        'tr_ets_providers' AS transform_id,
        'level2' AS source_node_group_id,
        'level1' AS target_node_group_id,
        'LOAD' AS transform_point,
        null AS source_catalog_name,
        null AS source_schema_name,
        '_ETS_providers' AS source_table_name,
        null AS target_catalog_name,
        null AS target_schema_name,
        '_ETS_providers' AS target_table_name,
        1 AS update_first,
        'UPDATE_COL' AS update_action,
        'DEL_ROW' AS delete_action,
        1 AS transform_order,
        'SPECIFIED' AS column_policy,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_node_group_id = s.source_node_group_id,
        t.target_node_group_id = s.target_node_group_id,
        t.transform_point = s.transform_point,
        t.source_catalog_name = s.source_catalog_name,
        t.source_schema_name = s.source_schema_name,
        t.source_table_name = s.source_table_name,
        t.target_catalog_name = s.target_catalog_name,
        t.target_schema_name = s.target_schema_name,
        t.target_table_name = s.target_table_name,
        t.update_first = s.update_first,
        t.update_action = s.update_action,
        t.delete_action = s.delete_action,
        t.transform_order = s.transform_order,
        t.column_policy = s.column_policy,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, source_node_group_id, target_node_group_id, transform_point, source_catalog_name, source_schema_name, source_table_name, target_catalog_name, target_schema_name, target_table_name, update_first, update_action, delete_action, transform_order, column_policy, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.source_node_group_id, s.target_node_group_id, s.transform_point, s.source_catalog_name, s.source_schema_name, s.source_table_name, s.target_catalog_name, s.target_schema_name, s.target_table_name, s.update_first, s.update_action, s.delete_action, s.transform_order, s.column_policy, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_table t
USING (
    SELECT
        'tr_roaming_subscribers' AS transform_id,
        'level2' AS source_node_group_id,
        'level1' AS target_node_group_id,
        'LOAD' AS transform_point,
        null AS source_catalog_name,
        null AS source_schema_name,
        '_roaming_subscribers' AS source_table_name,
        null AS target_catalog_name,
        null AS target_schema_name,
        '_roaming_subscribers' AS target_table_name,
        1 AS update_first,
        'UPDATE_COL' AS update_action,
        'DEL_ROW' AS delete_action,
        1 AS transform_order,
        'SPECIFIED' AS column_policy,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_node_group_id = s.source_node_group_id,
        t.target_node_group_id = s.target_node_group_id,
        t.transform_point = s.transform_point,
        t.source_catalog_name = s.source_catalog_name,
        t.source_schema_name = s.source_schema_name,
        t.source_table_name = s.source_table_name,
        t.target_catalog_name = s.target_catalog_name,
        t.target_schema_name = s.target_schema_name,
        t.target_table_name = s.target_table_name,
        t.update_first = s.update_first,
        t.update_action = s.update_action,
        t.delete_action = s.delete_action,
        t.transform_order = s.transform_order,
        t.column_policy = s.column_policy,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, source_node_group_id, target_node_group_id, transform_point, source_catalog_name, source_schema_name, source_table_name, target_catalog_name, target_schema_name, target_table_name, update_first, update_action, delete_action, transform_order, column_policy, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.source_node_group_id, s.target_node_group_id, s.transform_point, s.source_catalog_name, s.source_schema_name, s.source_table_name, s.target_catalog_name, s.target_schema_name, s.target_table_name, s.update_first, s.update_action, s.delete_action, s.transform_order, s.column_policy, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_table t
USING (
    SELECT
        'tr_photos' AS transform_id,
        'level1' AS source_node_group_id,
        'level2' AS target_node_group_id,
        'EXTRACT' AS transform_point,
        null AS source_catalog_name,
        null AS source_schema_name,
        'photos' AS source_table_name,
        null AS target_catalog_name,
        null AS target_schema_name,
        'photos' AS target_table_name,
        0 AS update_first,
        'UPDATE_COL' AS update_action,
        'DEL_ROW' AS delete_action,
        1 AS transform_order,
        'SPECIFIED' AS column_policy,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_node_group_id = s.source_node_group_id,
        t.target_node_group_id = s.target_node_group_id,
        t.transform_point = s.transform_point,
        t.source_catalog_name = s.source_catalog_name,
        t.source_schema_name = s.source_schema_name,
        t.source_table_name = s.source_table_name,
        t.target_catalog_name = s.target_catalog_name,
        t.target_schema_name = s.target_schema_name,
        t.target_table_name = s.target_table_name,
        t.update_first = s.update_first,
        t.update_action = s.update_action,
        t.delete_action = s.delete_action,
        t.transform_order = s.transform_order,
        t.column_policy = s.column_policy,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, source_node_group_id, target_node_group_id, transform_point, source_catalog_name, source_schema_name, source_table_name, target_catalog_name, target_schema_name, target_table_name, update_first, update_action, delete_action, transform_order, column_policy, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.source_node_group_id, s.target_node_group_id, s.transform_point, s.source_catalog_name, s.source_schema_name, s.source_table_name, s.target_catalog_name, s.target_schema_name, s.target_table_name, s.update_first, s.update_action, s.delete_action, s.transform_order, s.column_policy, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_table t
USING (
    SELECT
        'tr_transaction_items' AS transform_id,
        'level1' AS source_node_group_id,
        'level2' AS target_node_group_id,
        'EXTRACT' AS transform_point,
        null AS source_catalog_name,
        null AS source_schema_name,
        'transaction_items' AS source_table_name,
        null AS target_catalog_name,
        null AS target_schema_name,
        'transaction_items' AS target_table_name,
        0 AS update_first,
        'UPDATE_COL' AS update_action,
        'DEL_ROW' AS delete_action,
        1 AS transform_order,
        'SPECIFIED' AS column_policy,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_node_group_id = s.source_node_group_id,
        t.target_node_group_id = s.target_node_group_id,
        t.transform_point = s.transform_point,
        t.source_catalog_name = s.source_catalog_name,
        t.source_schema_name = s.source_schema_name,
        t.source_table_name = s.source_table_name,
        t.target_catalog_name = s.target_catalog_name,
        t.target_schema_name = s.target_schema_name,
        t.target_table_name = s.target_table_name,
        t.update_first = s.update_first,
        t.update_action = s.update_action,
        t.delete_action = s.delete_action,
        t.transform_order = s.transform_order,
        t.column_policy = s.column_policy,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, source_node_group_id, target_node_group_id, transform_point, source_catalog_name, source_schema_name, source_table_name, target_catalog_name, target_schema_name, target_table_name, update_first, update_action, delete_action, transform_order, column_policy, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.source_node_group_id, s.target_node_group_id, s.transform_point, s.source_catalog_name, s.source_schema_name, s.source_table_name, s.target_catalog_name, s.target_schema_name, s.target_table_name, s.update_first, s.update_action, s.delete_action, s.transform_order, s.column_policy, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_alarms' AS transform_id,
        '*' AS include_on,
        'concession' AS target_column_name,
        'concession' AS source_column_name,
        1 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_alarms' AS transform_id,
        '*' AS include_on,
        'dt' AS target_column_name,
        'dt' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_alarms' AS transform_id,
        '*' AS include_on,
        'id' AS target_column_name,
        'id' AS source_column_name,
        0 AS pk,
        'identity' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_alarms' AS transform_id,
        '*' AS include_on,
        'lane' AS target_column_name,
        'lane' AS source_column_name,
        1 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_alarms' AS transform_id,
        '*' AS include_on,
        'network' AS target_column_name,
        'network' AS source_column_name,
        1 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_alarms' AS transform_id,
        '*' AS include_on,
        'operationcode' AS target_column_name,
        'operationcode' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_alarms' AS transform_id,
        '*' AS include_on,
        'operator_id' AS target_column_name,
        'operator_id' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_alarms' AS transform_id,
        '*' AS include_on,
        'passageobservationcode' AS target_column_name,
        'passageobservationcode' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_alarms' AS transform_id,
        '*' AS include_on,
        'plaza' AS target_column_name,
        'plaza' AS source_column_name,
        1 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_alarms' AS transform_id,
        '*' AS include_on,
        'transaction_id' AS target_column_name,
        'transaction_id' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_alarms' AS transform_id,
        '*' AS include_on,
        'turn_id' AS target_column_name,
        'turn_id' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_alarms' AS transform_id,
        '*' AS include_on,
        'uuid' AS target_column_name,
        'uuid' AS source_column_name,
        1 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_ets_providers' AS transform_id,
        '*' AS include_on,
        'AC_CRKeyReference' AS target_column_name,
        'AC_CRKeyReference' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_ets_providers' AS transform_id,
        '*' AS include_on,
        'AC_CR_Needed' AS target_column_name,
        'AC_CR_Needed' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_ets_providers' AS transform_id,
        '*' AS include_on,
        'ClassList' AS target_column_name,
        'ClassList' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_ets_providers' AS transform_id,
        '*' AS include_on,
        'Class_Control_needed' AS target_column_name,
        'Class_Control_needed' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_ets_providers' AS transform_id,
        '*' AS include_on,
        'Contract_authenticator' AS target_column_name,
        'Contract_authenticator' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_ets_providers' AS transform_id,
        '*' AS include_on,
        'EFCContextMark' AS target_column_name,
        'EFCContextMark' AS source_column_name,
        1 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_ets_providers' AS transform_id,
        '*' AS include_on,
        'ETSProviderId' AS target_column_name,
        'ETSProviderId' AS source_column_name,
        1 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_ets_providers' AS transform_id,
        '*' AS include_on,
        'EquipmentClass' AS target_column_name,
        'EquipmentClass' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_ets_providers' AS transform_id,
        '*' AS include_on,
        'Equipment_status' AS target_column_name,
        'Equipment_status' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_ets_providers' AS transform_id,
        '*' AS include_on,
        'IsLocal' AS target_column_name,
        'IsLocal' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_ets_providers' AS transform_id,
        '*' AS include_on,
        'Issuer_authenticator_Key' AS target_column_name,
        'Issuer_authenticator_Key' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_ets_providers' AS transform_id,
        '*' AS include_on,
        'Issuer_authenticator_attribute' AS target_column_name,
        'Issuer_authenticator_attribute' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_ets_providers' AS transform_id,
        '*' AS include_on,
        'Issuer_authenticator_treatment' AS target_column_name,
        'Issuer_authenticator_treatment' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_ets_providers' AS transform_id,
        '*' AS include_on,
        'ManufacturerID' AS target_column_name,
        'ManufacturerID' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_ets_providers' AS transform_id,
        '*' AS include_on,
        'OperatorKeyRef' AS target_column_name,
        'OperatorKeyRef' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_ets_providers' AS transform_id,
        '*' AS include_on,
        'Operator_authenticator_Key' AS target_column_name,
        'Operator_authenticator_Key' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_ets_providers' AS transform_id,
        '*' AS include_on,
        'Operator_authenticator_treat' AS target_column_name,
        'Operator_authenticator_treat' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_ets_providers' AS transform_id,
        '*' AS include_on,
        'PaymentMeansExpiryDate' AS target_column_name,
        'PaymentMeansExpiryDate' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_ets_providers' AS transform_id,
        '*' AS include_on,
        'ProductLabel' AS target_column_name,
        'ProductLabel' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_ets_providers' AS transform_id,
        '*' AS include_on,
        'Receiptdata_authenticator' AS target_column_name,
        'Receiptdata_authenticator' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_ets_providers' AS transform_id,
        '*' AS include_on,
        'RndOBU' AS target_column_name,
        'RndOBU' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_ets_providers' AS transform_id,
        '*' AS include_on,
        'SetMMI' AS target_column_name,
        'SetMMI' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_ets_providers' AS transform_id,
        '*' AS include_on,
        'TableVersion' AS target_column_name,
        'TableVersion' AS source_column_name,
        1 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_ets_providers' AS transform_id,
        '*' AS include_on,
        'VehicleAxles' AS target_column_name,
        'VehicleAxles' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_ets_providers' AS transform_id,
        '*' AS include_on,
        'VehicleClass' AS target_column_name,
        'VehicleClass' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_ets_providers' AS transform_id,
        '*' AS include_on,
        'VehicleDimensions' AS target_column_name,
        'VehicleDimensions' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_ets_providers' AS transform_id,
        '*' AS include_on,
        'VehicleLicencePlateNumber' AS target_column_name,
        'VehicleLicencePlateNumber' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_ets_providers' AS transform_id,
        '*' AS include_on,
        'VehicleSpecificCharacteristics' AS target_column_name,
        'VehicleSpecificCharacteristics' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_ets_providers' AS transform_id,
        '*' AS include_on,
        'VehicleWeightLimits' AS target_column_name,
        'VehicleWeightLimits' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_fareinfo' AS transform_id,
        '*' AS include_on,
        'application_dt' AS target_column_name,
        'application_dt' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_fareinfo' AS transform_id,
        '*' AS include_on,
        'creation_dt' AS target_column_name,
        'creation_dt' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_fareinfo' AS transform_id,
        '*' AS include_on,
        'exit_network' AS target_column_name,
        'exit_network' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_fareinfo' AS transform_id,
        '*' AS include_on,
        'exit_plaza' AS target_column_name,
        'exit_plaza' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_fareinfo' AS transform_id,
        '*' AS include_on,
        'id' AS target_column_name,
        'id' AS source_column_name,
        1 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_fareinfo' AS transform_id,
        '*' AS include_on,
        'version' AS target_column_name,
        'table_version' AS source_column_name,
        1 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_fiscaloperations' AS transform_id,
        '*' AS include_on,
        'TurnUUID' AS target_column_name,
        'TurnUUID' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_fiscaloperations' AS transform_id,
        '*' AS include_on,
        'UUID' AS target_column_name,
        'UUID' AS source_column_name,
        1 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_fiscaloperations' AS transform_id,
        '*' AS include_on,
        'auth_number' AS target_column_name,
        'auth_number' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_fiscaloperations' AS transform_id,
        '*' AS include_on,
        'balance_after' AS target_column_name,
        'balance_after' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_fiscaloperations' AS transform_id,
        '*' AS include_on,
        'balance_before' AS target_column_name,
        'balance_before' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_fiscaloperations' AS transform_id,
        '*' AS include_on,
        'card_id' AS target_column_name,
        'card_id' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_fiscaloperations' AS transform_id,
        '*' AS include_on,
        'concession' AS target_column_name,
        'concession' AS source_column_name,
        1 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_fiscaloperations' AS transform_id,
        '*' AS include_on,
        'dt' AS target_column_name,
        'dt' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_fiscaloperations' AS transform_id,
        '*' AS include_on,
        'lane' AS target_column_name,
        'lane' AS source_column_name,
        1 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_fiscaloperations' AS transform_id,
        '*' AS include_on,
        'money' AS target_column_name,
        'money' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_fiscaloperations' AS transform_id,
        '*' AS include_on,
        'mop_number' AS target_column_name,
        'mop_number' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_fiscaloperations' AS transform_id,
        '*' AS include_on,
        'mop_type' AS target_column_name,
        'mop_type' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_fiscaloperations' AS transform_id,
        '*' AS include_on,
        'network' AS target_column_name,
        'network' AS source_column_name,
        1 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_fiscaloperations' AS transform_id,
        '*' AS include_on,
        'operationcode' AS target_column_name,
        'operationcode' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_fiscaloperations' AS transform_id,
        '*' AS include_on,
        'orig_id' AS target_column_name,
        'id' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_fiscaloperations' AS transform_id,
        '*' AS include_on,
        'plaza' AS target_column_name,
        'plaza' AS source_column_name,
        1 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_fiscaloperations' AS transform_id,
        '*' AS include_on,
        'prev_id' AS target_column_name,
        'prev_id' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_fiscaloperations' AS transform_id,
        '*' AS include_on,
        'receipt_number' AS target_column_name,
        'receipt_number' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_fiscaloperations' AS transform_id,
        '*' AS include_on,
        'response_code' AS target_column_name,
        'response_code' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_fiscaloperations' AS transform_id,
        '*' AS include_on,
        'rrn' AS target_column_name,
        'rrn' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_fiscaloperations' AS transform_id,
        '*' AS include_on,
        'terminal_id' AS target_column_name,
        'terminal_id' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_grnz' AS transform_id,
        '*' AS include_on,
        'anpr_id' AS target_column_name,
        'anpr_id' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_grnz' AS transform_id,
        '*' AS include_on,
        'dt_incoming' AS target_column_name,
        'dt_incoming' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_grnz' AS transform_id,
        '*' AS include_on,
        'recognition_time' AS target_column_name,
        'recognition_time' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_grnz' AS transform_id,
        '*' AS include_on,
        'recognized_plate' AS target_column_name,
        'recognized_plate' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_grnz' AS transform_id,
        '*' AS include_on,
        'vehicleuuid' AS target_column_name,
        'vehicleuuid' AS source_column_name,
        1 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_ious' AS transform_id,
        '*' AS include_on,
        'concession' AS target_column_name,
        'concession' AS source_column_name,
        1 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_ious' AS transform_id,
        '*' AS include_on,
        'country' AS target_column_name,
        'country' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_ious' AS transform_id,
        '*' AS include_on,
        'document_number' AS target_column_name,
        'document_number' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_ious' AS transform_id,
        '*' AS include_on,
        'document_type' AS target_column_name,
        'document_type' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_ious' AS transform_id,
        '*' AS include_on,
        'dt' AS target_column_name,
        'dt' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_ious' AS transform_id,
        '*' AS include_on,
        'id' AS target_column_name,
        'id' AS source_column_name,
        0 AS pk,
        'identity' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_ious' AS transform_id,
        '*' AS include_on,
        'iou_number' AS target_column_name,
        'iou_number' AS source_column_name,
        1 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_ious' AS transform_id,
        '*' AS include_on,
        'lane' AS target_column_name,
        'lane' AS source_column_name,
        1 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_ious' AS transform_id,
        '*' AS include_on,
        'name' AS target_column_name,
        'name' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_ious' AS transform_id,
        '*' AS include_on,
        'network' AS target_column_name,
        'network' AS source_column_name,
        1 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_ious' AS transform_id,
        '*' AS include_on,
        'patronymic' AS target_column_name,
        'patronymic' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_ious' AS transform_id,
        '*' AS include_on,
        'payment_date' AS target_column_name,
        'payment_date' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_ious' AS transform_id,
        '*' AS include_on,
        'pending' AS target_column_name,
        'pending' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_ious' AS transform_id,
        '*' AS include_on,
        'plate' AS target_column_name,
        'plate' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_ious' AS transform_id,
        '*' AS include_on,
        'plaza' AS target_column_name,
        'plaza' AS source_column_name,
        1 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_ious' AS transform_id,
        '*' AS include_on,
        'surname' AS target_column_name,
        'surname' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_modulationinfo' AS transform_id,
        '*' AS include_on,
        'application_dt' AS target_column_name,
        'application_dt' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_modulationinfo' AS transform_id,
        '*' AS include_on,
        'creation_dt' AS target_column_name,
        'creation_dt' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_modulationinfo' AS transform_id,
        '*' AS include_on,
        'id' AS target_column_name,
        'id' AS source_column_name,
        1 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_modulationinfo' AS transform_id,
        '*' AS include_on,
        'version' AS target_column_name,
        'table_version' AS source_column_name,
        1 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_obu_data' AS transform_id,
        '*' AS include_on,
        'concession' AS target_column_name,
        'concession' AS source_column_name,
        1 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_obu_data' AS transform_id,
        '*' AS include_on,
        'data' AS target_column_name,
        'data' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_obu_data' AS transform_id,
        '*' AS include_on,
        'dt' AS target_column_name,
        'dt' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_obu_data' AS transform_id,
        '*' AS include_on,
        'id' AS target_column_name,
        'id' AS source_column_name,
        0 AS pk,
        'identity' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_obu_data' AS transform_id,
        '*' AS include_on,
        'lane' AS target_column_name,
        'lane' AS source_column_name,
        1 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_obu_data' AS transform_id,
        '*' AS include_on,
        'network' AS target_column_name,
        'network' AS source_column_name,
        1 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_obu_data' AS transform_id,
        '*' AS include_on,
        'operator_id' AS target_column_name,
        'operator_id' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_obu_data' AS transform_id,
        '*' AS include_on,
        'plaza' AS target_column_name,
        'plaza' AS source_column_name,
        1 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_obu_data' AS transform_id,
        '*' AS include_on,
        'transaction_id' AS target_column_name,
        'transaction_id' AS source_column_name,
        1 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_obu_data' AS transform_id,
        '*' AS include_on,
        'turnuuid' AS target_column_name,
        'turnuuid' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_photos' AS transform_id,
        '*' AS include_on,
        'dt' AS target_column_name,
        'dt' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_photos' AS transform_id,
        '*' AS include_on,
        'orig_id' AS target_column_name,
        'id' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_photos' AS transform_id,
        '*' AS include_on,
        'photo' AS target_column_name,
        'photo' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_photos' AS transform_id,
        '*' AS include_on,
        'prev_id' AS target_column_name,
        'prev_id' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_photos' AS transform_id,
        '*' AS include_on,
        'vehicleuuid' AS target_column_name,
        'vehicleuuid' AS source_column_name,
        1 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_removedvehicles' AS transform_id,
        '*' AS include_on,
        'UUID' AS target_column_name,
        'UUID' AS source_column_name,
        1 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_removedvehicles' AS transform_id,
        '*' AS include_on,
        'class' AS target_column_name,
        'class' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_removedvehicles' AS transform_id,
        '*' AS include_on,
        'country' AS target_column_name,
        'country' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_removedvehicles' AS transform_id,
        '*' AS include_on,
        'device_delete_vehicle' AS target_column_name,
        'device_delete_vehicle' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_removedvehicles' AS transform_id,
        '*' AS include_on,
        'dt' AS target_column_name,
        'dt' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_removedvehicles' AS transform_id,
        '*' AS include_on,
        'lane' AS target_column_name,
        'lane' AS source_column_name,
        1 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_removedvehicles' AS transform_id,
        '*' AS include_on,
        'network' AS target_column_name,
        'network' AS source_column_name,
        1 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_removedvehicles' AS transform_id,
        '*' AS include_on,
        'orig_id' AS target_column_name,
        'id' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_removedvehicles' AS transform_id,
        '*' AS include_on,
        'plaza' AS target_column_name,
        'plaza' AS source_column_name,
        1 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_removedvehicles' AS transform_id,
        '*' AS include_on,
        'prev_id' AS target_column_name,
        'prev_id' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_removedvehicles' AS transform_id,
        '*' AS include_on,
        'society' AS target_column_name,
        'society' AS source_column_name,
        1 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_roaming_subscribers' AS transform_id,
        '*' AS include_on,
        'Concession' AS target_column_name,
        'Concession' AS source_column_name,
        1 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_roaming_subscribers' AS transform_id,
        '*' AS include_on,
        'Country' AS target_column_name,
        'Country' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_roaming_subscribers' AS transform_id,
        '*' AS include_on,
        'EFCContextMark' AS target_column_name,
        'EFCContextMark' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_roaming_subscribers' AS transform_id,
        '*' AS include_on,
        'ETSProviderId' AS target_column_name,
        'ETSProviderId' AS source_column_name,
        1 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_roaming_subscribers' AS transform_id,
        '*' AS include_on,
        'Expirydate' AS target_column_name,
        'Expirydate' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_roaming_subscribers' AS transform_id,
        '*' AS include_on,
        'Lane' AS target_column_name,
        'Lane' AS source_column_name,
        1 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_roaming_subscribers' AS transform_id,
        '*' AS include_on,
        'Network' AS target_column_name,
        'Network' AS source_column_name,
        1 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_roaming_subscribers' AS transform_id,
        '*' AS include_on,
        'ObuMediaType' AS target_column_name,
        'ObuMediaType' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_roaming_subscribers' AS transform_id,
        '*' AS include_on,
        'PAN' AS target_column_name,
        'PAN' AS source_column_name,
        1 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_roaming_subscribers' AS transform_id,
        '*' AS include_on,
        'Plaza' AS target_column_name,
        'Plaza' AS source_column_name,
        1 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_roaming_subscribers' AS transform_id,
        '*' AS include_on,
        'StatusColor' AS target_column_name,
        'StatusColor' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_roaming_subscribers' AS transform_id,
        '*' AS include_on,
        'StatusInvalid' AS target_column_name,
        'StatusInvalid' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_roaming_subscribers' AS transform_id,
        '*' AS include_on,
        'StatusSection' AS target_column_name,
        'StatusSection' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_roaming_subscribers' AS transform_id,
        '*' AS include_on,
        'VehicleClass' AS target_column_name,
        'VehicleClass' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_roaming_transactions' AS transform_id,
        '*' AS include_on,
        'AuthenticationKeyResult' AS target_column_name,
        'AuthenticationKeyResult' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_roaming_transactions' AS transform_id,
        '*' AS include_on,
        'ChargePointId' AS target_column_name,
        'ChargePointId' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_roaming_transactions' AS transform_id,
        '*' AS include_on,
        'ChargePointIdEntry' AS target_column_name,
        'ChargePointIdEntry' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_roaming_transactions' AS transform_id,
        '*' AS include_on,
        'ChargedVehicleClass' AS target_column_name,
        'ChargedVehicleClass' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_roaming_transactions' AS transform_id,
        '*' AS include_on,
        'DateTime' AS target_column_name,
        'DateTime' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_roaming_transactions' AS transform_id,
        '*' AS include_on,
        'DateTimeEntry' AS target_column_name,
        'DateTimeEntry' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_roaming_transactions' AS transform_id,
        '*' AS include_on,
        'EFCContextMark' AS target_column_name,
        'EFCContextMark' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_roaming_transactions' AS transform_id,
        '*' AS include_on,
        'ETSProviderId' AS target_column_name,
        'ETSProviderId' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_roaming_transactions' AS transform_id,
        '*' AS include_on,
        'ETSProvidersVersion' AS target_column_name,
        'ETSProvidersVersion' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_roaming_transactions' AS transform_id,
        '*' AS include_on,
        'LaneId' AS target_column_name,
        'LaneId' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_roaming_transactions' AS transform_id,
        '*' AS include_on,
        'LaneIdEntry' AS target_column_name,
        'LaneIdEntry' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_roaming_transactions' AS transform_id,
        '*' AS include_on,
        'PaymentMeans' AS target_column_name,
        'PaymentMeans' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_roaming_transactions' AS transform_id,
        '*' AS include_on,
        'READDATA' AS target_column_name,
        'READDATA' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_roaming_transactions' AS transform_id,
        '*' AS include_on,
        'RoamingSubscribersVersion' AS target_column_name,
        'RoamingSubscribersVersion' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_roaming_transactions' AS transform_id,
        '*' AS include_on,
        'RoamingSubscribersVersionDelta' AS target_column_name,
        'RoamingSubscribersVersionDelta' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_roaming_transactions' AS transform_id,
        '*' AS include_on,
        'SectionId' AS target_column_name,
        'SectionId' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_roaming_transactions' AS transform_id,
        '*' AS include_on,
        'TollChargerId' AS target_column_name,
        'TollChargerId' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_roaming_transactions' AS transform_id,
        '*' AS include_on,
        'TransactionAmount' AS target_column_name,
        'TransactionAmount' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_roaming_transactions' AS transform_id,
        '*' AS include_on,
        'TransactionUUID' AS target_column_name,
        'TransactionUUID' AS source_column_name,
        1 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_roaming_transactions' AS transform_id,
        '*' AS include_on,
        'TypeofReading' AS target_column_name,
        'TypeofReading' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_roaming_transactions' AS transform_id,
        '*' AS include_on,
        'VST' AS target_column_name,
        'VST' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_roaming_transactions' AS transform_id,
        '*' AS include_on,
        'VehicleUUID' AS target_column_name,
        'VehicleUUID' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_roaming_versions' AS transform_id,
        '*' AS include_on,
        'DT' AS target_column_name,
        'DT' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_roaming_versions' AS transform_id,
        '*' AS include_on,
        'ETSProviderId' AS target_column_name,
        'ETSProviderId' AS source_column_name,
        1 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_roaming_versions' AS transform_id,
        '*' AS include_on,
        'ETSProvidersVersion' AS target_column_name,
        'ETSProvidersVersion' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_roaming_versions' AS transform_id,
        '*' AS include_on,
        'RoamingSubscribersVersion' AS target_column_name,
        'RoamingSubscribersVersion' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_roaming_versions' AS transform_id,
        '*' AS include_on,
        'RoamingSubscribersVersionDelta' AS target_column_name,
        'RoamingSubscribersVersionDelta' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_staff_card' AS transform_id,
        '*' AS include_on,
        'dt' AS target_column_name,
        'dt' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_staff_card' AS transform_id,
        '*' AS include_on,
        'exp_dt' AS target_column_name,
        'exp_dt' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_staff_card' AS transform_id,
        '*' AS include_on,
        'id' AS target_column_name,
        'id' AS source_column_name,
        0 AS pk,
        'identity' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_staff_card' AS transform_id,
        '*' AS include_on,
        'issuerid' AS target_column_name,
        'issuerid' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_staff_card' AS transform_id,
        '*' AS include_on,
        'owner_id' AS target_column_name,
        'owner_id' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_staff_card' AS transform_id,
        '*' AS include_on,
        'pin' AS target_column_name,
        'pin' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_staff_card' AS transform_id,
        '*' AS include_on,
        'secu_level' AS target_column_name,
        'secu_level' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_staff_card' AS transform_id,
        '*' AS include_on,
        'serial_number' AS target_column_name,
        'serial_number' AS source_column_name,
        1 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_staff_card' AS transform_id,
        '*' AS include_on,
        'status' AS target_column_name,
        'status' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_staff_card' AS transform_id,
        '*' AS include_on,
        'table_version' AS target_column_name,
        'table_version' AS source_column_name,
        1 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_subscribers' AS transform_id,
        '*' AS include_on,
        'amount' AS target_column_name,
        'amount' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_subscribers' AS transform_id,
        '*' AS include_on,
        'blacklisted' AS target_column_name,
        'blacklisted' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_subscribers' AS transform_id,
        '*' AS include_on,
        'expiry_dt' AS target_column_name,
        'expiry_dt' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_subscribers' AS transform_id,
        '*' AS include_on,
        'id' AS target_column_name,
        'id' AS source_column_name,
        1 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_subscribers' AS transform_id,
        '*' AS include_on,
        'iin' AS target_column_name,
        'iin' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_subscribers' AS transform_id,
        '*' AS include_on,
        'insertl2_dt' AS target_column_name,
        'insertl2_dt' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_subscribers' AS transform_id,
        '*' AS include_on,
        'journey_restriction_code' AS target_column_name,
        'journey_restriction_code' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_subscribers' AS transform_id,
        '*' AS include_on,
        'max_class_allowed' AS target_column_name,
        'max_class_allowed' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_subscribers' AS transform_id,
        '*' AS include_on,
        'media' AS target_column_name,
        'media' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_subscribers' AS transform_id,
        '*' AS include_on,
        'media_uid' AS target_column_name,
        'media_uid' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_subscribers' AS transform_id,
        '*' AS include_on,
        'pan' AS target_column_name,
        'pan' AS source_column_name,
        1 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_subscribers' AS transform_id,
        '*' AS include_on,
        'product_code' AS target_column_name,
        'product_code' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_subscribers' AS transform_id,
        '*' AS include_on,
        'product_type' AS target_column_name,
        'product_type' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_subscribers' AS transform_id,
        '*' AS include_on,
        'table_version' AS target_column_name,
        'table_version' AS source_column_name,
        1 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_subscribers' AS transform_id,
        '*' AS include_on,
        'validity_dt' AS target_column_name,
        'validity_dt' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_transactions' AS transform_id,
        '*' AS include_on,
        'UUID' AS target_column_name,
        'UUID' AS source_column_name,
        1 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_transactions' AS transform_id,
        '*' AS include_on,
        'anpr_id' AS target_column_name,
        'anpr_id' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_transactions' AS transform_id,
        '*' AS include_on,
        'auth_number' AS target_column_name,
        'auth_number' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_transactions' AS transform_id,
        '*' AS include_on,
        'balance_after' AS target_column_name,
        'balance_after' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_transactions' AS transform_id,
        '*' AS include_on,
        'balance_before' AS target_column_name,
        'balance_before' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_transactions' AS transform_id,
        '*' AS include_on,
        'card_id' AS target_column_name,
        'card_id' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_transactions' AS transform_id,
        '*' AS include_on,
        'country' AS target_column_name,
        'country' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_transactions' AS transform_id,
        '*' AS include_on,
        'device_add_vehicle' AS target_column_name,
        'device_add_vehicle' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_transactions' AS transform_id,
        '*' AS include_on,
        'device_set_class' AS target_column_name,
        'device_set_class' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_transactions' AS transform_id,
        '*' AS include_on,
        'dt' AS target_column_name,
        'dt' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_transactions' AS transform_id,
        '*' AS include_on,
        'entry_dt' AS target_column_name,
        'entry_dt' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_transactions' AS transform_id,
        '*' AS include_on,
        'entry_lane' AS target_column_name,
        'entry_lane' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_transactions' AS transform_id,
        '*' AS include_on,
        'entry_plaza' AS target_column_name,
        'entry_plaza' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_transactions' AS transform_id,
        '*' AS include_on,
        'fare' AS target_column_name,
        'fare' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_transactions' AS transform_id,
        '*' AS include_on,
        'fare_table_version' AS target_column_name,
        'fare_table_version' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_transactions' AS transform_id,
        '*' AS include_on,
        'fare_type' AS target_column_name,
        'fare_type' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_transactions' AS transform_id,
        '*' AS include_on,
        'insertl1_dt' AS target_column_name,
        'insertl1_dt' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_transactions' AS transform_id,
        '*' AS include_on,
        'iou_number' AS target_column_name,
        'iou_number' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_transactions' AS transform_id,
        '*' AS include_on,
        'lane' AS target_column_name,
        'lane' AS source_column_name,
        1 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_transactions' AS transform_id,
        '*' AS include_on,
        'lane_mode' AS target_column_name,
        'lane_mode' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_transactions' AS transform_id,
        '*' AS include_on,
        'modulation_code' AS target_column_name,
        'modulation_code' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_transactions' AS transform_id,
        '*' AS include_on,
        'modulation_table_version' AS target_column_name,
        'modulation_table_version' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_transactions' AS transform_id,
        '*' AS include_on,
        'mop_expires' AS target_column_name,
        'mop_expires' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_transactions' AS transform_id,
        '*' AS include_on,
        'mop_number' AS target_column_name,
        'mop_number' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_transactions' AS transform_id,
        '*' AS include_on,
        'mop_observ_code' AS target_column_name,
        'mop_observ_code' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_transactions' AS transform_id,
        '*' AS include_on,
        'mop_type' AS target_column_name,
        'mop_type' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_transactions' AS transform_id,
        '*' AS include_on,
        'network' AS target_column_name,
        'network' AS source_column_name,
        1 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_transactions' AS transform_id,
        '*' AS include_on,
        'operatorid' AS target_column_name,
        'operatorid' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_transactions' AS transform_id,
        '*' AS include_on,
        'orig_id' AS target_column_name,
        'id' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_transactions' AS transform_id,
        '*' AS include_on,
        'pasage_observ_code' AS target_column_name,
        'pasage_observ_code' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_transactions' AS transform_id,
        '*' AS include_on,
        'passage_type' AS target_column_name,
        'passage_type' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_transactions' AS transform_id,
        '*' AS include_on,
        'plaza' AS target_column_name,
        'plaza' AS source_column_name,
        1 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_transactions' AS transform_id,
        '*' AS include_on,
        'post_classification' AS target_column_name,
        'post_classification' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_transactions' AS transform_id,
        '*' AS include_on,
        'pre_classification' AS target_column_name,
        'pre_classification' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_transactions' AS transform_id,
        '*' AS include_on,
        'prev_id' AS target_column_name,
        'prev_id' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_transactions' AS transform_id,
        '*' AS include_on,
        'receipt_number' AS target_column_name,
        'receipt_number' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_transactions' AS transform_id,
        '*' AS include_on,
        'recognition_time' AS target_column_name,
        'recognition_time' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_transactions' AS transform_id,
        '*' AS include_on,
        'recognized_plate' AS target_column_name,
        'recognized_plate' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_transactions' AS transform_id,
        '*' AS include_on,
        'response_code' AS target_column_name,
        'response_code' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_transactions' AS transform_id,
        '*' AS include_on,
        'rrn' AS target_column_name,
        'rrn' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_transactions' AS transform_id,
        '*' AS include_on,
        'society' AS target_column_name,
        'society' AS source_column_name,
        1 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_transactions' AS transform_id,
        '*' AS include_on,
        'start_payment_dt' AS target_column_name,
        'start_payment_dt' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_transactions' AS transform_id,
        '*' AS include_on,
        'terminal_id' AS target_column_name,
        'terminal_id' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_transactions' AS transform_id,
        '*' AS include_on,
        'transaction_count' AS target_column_name,
        'transaction_count' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_transactions' AS transform_id,
        '*' AS include_on,
        'turnuuid' AS target_column_name,
        'turnuuid' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_transactions' AS transform_id,
        '*' AS include_on,
        'vehicle_class' AS target_column_name,
        'vehicle_class' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_transactions' AS transform_id,
        '*' AS include_on,
        'vehicleuuid' AS target_column_name,
        'vehicleuuid' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_transactions_ex' AS transform_id,
        '*' AS include_on,
        'UUID' AS target_column_name,
        'UUID' AS source_column_name,
        1 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_transactions_ex' AS transform_id,
        '*' AS include_on,
        'eklz' AS target_column_name,
        'eklz' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_transactions_ex' AS transform_id,
        '*' AS include_on,
        'kkm' AS target_column_name,
        'kkm' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_transactions_ex' AS transform_id,
        '*' AS include_on,
        'rse' AS target_column_name,
        'rse' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_turn_report' AS transform_id,
        '*' AS include_on,
        'UUID' AS target_column_name,
        'UUID' AS source_column_name,
        1 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_turn_report' AS transform_id,
        '*' AS include_on,
        'bd_money' AS target_column_name,
        'bd_money' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_turn_report' AS transform_id,
        '*' AS include_on,
        'begin_money' AS target_column_name,
        'begin_money' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_turn_report' AS transform_id,
        '*' AS include_on,
        'cash' AS target_column_name,
        'cash' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_turn_report' AS transform_id,
        '*' AS include_on,
        'cash_receipt_count' AS target_column_name,
        'cash_receipt_count' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_turn_report' AS transform_id,
        '*' AS include_on,
        'cash_return' AS target_column_name,
        'cash_return' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_turn_report' AS transform_id,
        '*' AS include_on,
        'cash_return_count' AS target_column_name,
        'cash_return_count' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_turn_report' AS transform_id,
        '*' AS include_on,
        'country' AS target_column_name,
        'country' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_turn_report' AS transform_id,
        '*' AS include_on,
        'ctape_count' AS target_column_name,
        'ctape_count' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_turn_report' AS transform_id,
        '*' AS include_on,
        'dt_close' AS target_column_name,
        'dt_close' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_turn_report' AS transform_id,
        '*' AS include_on,
        'dt_open' AS target_column_name,
        'dt_open' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_turn_report' AS transform_id,
        '*' AS include_on,
        'dt_operday' AS target_column_name,
        'dt_operday' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_turn_report' AS transform_id,
        '*' AS include_on,
        'end_money' AS target_column_name,
        'end_money' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_turn_report' AS transform_id,
        '*' AS include_on,
        'first_recpt_num' AS target_column_name,
        'first_recpt_num' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_turn_report' AS transform_id,
        '*' AS include_on,
        'fisc_cash' AS target_column_name,
        'fisc_cash' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_turn_report' AS transform_id,
        '*' AS include_on,
        'fisc_cash_return' AS target_column_name,
        'fisc_cash_return' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_turn_report' AS transform_id,
        '*' AS include_on,
        'fisc_money' AS target_column_name,
        'fisc_money' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_turn_report' AS transform_id,
        '*' AS include_on,
        'fisc_noncash' AS target_column_name,
        'fisc_noncash' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_turn_report' AS transform_id,
        '*' AS include_on,
        'fisc_noncash_return' AS target_column_name,
        'fisc_noncash_return' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_turn_report' AS transform_id,
        '*' AS include_on,
        'lane' AS target_column_name,
        'lane' AS source_column_name,
        1 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_turn_report' AS transform_id,
        '*' AS include_on,
        'last_recpt_num' AS target_column_name,
        'last_recpt_num' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_turn_report' AS transform_id,
        '*' AS include_on,
        'network' AS target_column_name,
        'network' AS source_column_name,
        1 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_turn_report' AS transform_id,
        '*' AS include_on,
        'noncash' AS target_column_name,
        'noncash' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_turn_report' AS transform_id,
        '*' AS include_on,
        'noncash_receipt_count' AS target_column_name,
        'noncash_receipt_count' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_turn_report' AS transform_id,
        '*' AS include_on,
        'noncash_return' AS target_column_name,
        'noncash_return' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_turn_report' AS transform_id,
        '*' AS include_on,
        'noncash_return_count' AS target_column_name,
        'noncash_return_count' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_turn_report' AS transform_id,
        '*' AS include_on,
        'orig_id' AS target_column_name,
        'id' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_turn_report' AS transform_id,
        '*' AS include_on,
        'passage_count' AS target_column_name,
        'passage_count' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_turn_report' AS transform_id,
        '*' AS include_on,
        'plaza' AS target_column_name,
        'plaza' AS source_column_name,
        1 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_turn_report' AS transform_id,
        '*' AS include_on,
        'prev_id' AS target_column_name,
        'prev_id' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_turn_report' AS transform_id,
        '*' AS include_on,
        'society' AS target_column_name,
        'society' AS source_column_name,
        1 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_turn_report' AS transform_id,
        '*' AS include_on,
        'total_receipt_count' AS target_column_name,
        'total_receipt_count' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_turn_report' AS transform_id,
        '*' AS include_on,
        'turn_number' AS target_column_name,
        'turn_number' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_turn_report' AS transform_id,
        '*' AS include_on,
        'turnbegin_cash' AS target_column_name,
        'turnbegin_cash' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_turn_report' AS transform_id,
        '*' AS include_on,
        'turnbegin_noncash' AS target_column_name,
        'turnbegin_noncash' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_turn_report' AS transform_id,
        '*' AS include_on,
        'turnbegin_return_cash' AS target_column_name,
        'turnbegin_return_cash' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_turn_report' AS transform_id,
        '*' AS include_on,
        'turnbegin_return_noncash' AS target_column_name,
        'turnbegin_return_noncash' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_turn_report_ex' AS transform_id,
        '*' AS include_on,
        'UUID' AS target_column_name,
        'UUID' AS source_column_name,
        1 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_turn_report_ex' AS transform_id,
        '*' AS include_on,
        'eklz' AS target_column_name,
        'eklz' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_turn_report_ex' AS transform_id,
        '*' AS include_on,
        'kkm' AS target_column_name,
        'kkm' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_turn_report_ex' AS transform_id,
        '*' AS include_on,
        'zreport_no' AS target_column_name,
        'zreport_no' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_turns' AS transform_id,
        '*' AS include_on,
        'UUID' AS target_column_name,
        'UUID' AS source_column_name,
        1 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_turns' AS transform_id,
        '*' AS include_on,
        'begin_money' AS target_column_name,
        'begin_money' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_turns' AS transform_id,
        '*' AS include_on,
        'begindt' AS target_column_name,
        'begindt' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_turns' AS transform_id,
        '*' AS include_on,
        'country' AS target_column_name,
        'country' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_turns' AS transform_id,
        '*' AS include_on,
        'dt' AS target_column_name,
        'dt' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_turns' AS transform_id,
        '*' AS include_on,
        'first_recpt_num' AS target_column_name,
        'first_recpt_num' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_turns' AS transform_id,
        '*' AS include_on,
        'lane' AS target_column_name,
        'lane' AS source_column_name,
        1 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_turns' AS transform_id,
        '*' AS include_on,
        'lane_mode' AS target_column_name,
        'lane_mode' AS source_column_name,
        1 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_turns' AS transform_id,
        '*' AS include_on,
        'network' AS target_column_name,
        'network' AS source_column_name,
        1 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_turns' AS transform_id,
        '*' AS include_on,
        'operatorid' AS target_column_name,
        'operatorid' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_turns' AS transform_id,
        '*' AS include_on,
        'orig_id' AS target_column_name,
        'id' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_turns' AS transform_id,
        '*' AS include_on,
        'plaza' AS target_column_name,
        'plaza' AS source_column_name,
        1 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_turns' AS transform_id,
        '*' AS include_on,
        'prev_id' AS target_column_name,
        'prev_id' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_turns' AS transform_id,
        '*' AS include_on,
        'society' AS target_column_name,
        'society' AS source_column_name,
        1 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_turns' AS transform_id,
        '*' AS include_on,
        'state' AS target_column_name,
        'state' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_transactions' AS transform_id,
        '*' AS include_on,
        'device_id' AS target_column_name,
        'device_id' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_turn_report_ex' AS transform_id,
        '*' AS include_on,
        'fiscal_sign' AS target_column_name,
        'fiscal_sign' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_turn_report_ex' AS transform_id,
        '*' AS include_on,
        'fd_not_sent_dt' AS target_column_name,
        'fd_not_sent_dt' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_turn_report_ex' AS transform_id,
        '*' AS include_on,
        'fd_number' AS target_column_name,
        'fd_number' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_turn_report_ex' AS transform_id,
        '*' AS include_on,
        'fd_not_sent_first_index' AS target_column_name,
        'fd_not_sent_first_index' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_turn_report_ex' AS transform_id,
        '*' AS include_on,
        'fd_not_sent_count' AS target_column_name,
        'fd_not_sent_count' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_turn_report_ex' AS transform_id,
        '*' AS include_on,
        'fd_count' AS target_column_name,
        'fd_count' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_turn_report_ex' AS transform_id,
        '*' AS include_on,
        'non_nullable_end_incoming' AS target_column_name,
        'non_nullable_end_incoming' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_turn_report_ex' AS transform_id,
        '*' AS include_on,
        'non_nullable_begin_incoming' AS target_column_name,
        'non_nullable_begin_incoming' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_transactions_ex' AS transform_id,
        '*' AS include_on,
        'nfd' AS target_column_name,
        'nfd' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_turn_report_ex' AS transform_id,
        '*' AS include_on,
        'device_id' AS target_column_name,
        'device_id' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_turn_report' AS transform_id,
        '*' AS include_on,
        'device_id' AS target_column_name,
        'device_id' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_turns' AS transform_id,
        '*' AS include_on,
        'device_id' AS target_column_name,
        'device_id' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_transaction_items' AS transform_id,
        '*' AS include_on,
        'uuid' AS target_column_name,
        'uuid' AS source_column_name,
        1 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_transaction_items' AS transform_id,
        '*' AS include_on,
        'vehicleuuid' AS target_column_name,
        'vehicleuuid' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_transaction_items' AS transform_id,
        '*' AS include_on,
        'plate' AS target_column_name,
        'plate' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_transaction_items' AS transform_id,
        '*' AS include_on,
        'fare' AS target_column_name,
        'fare' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_transaction_items' AS transform_id,
        '*' AS include_on,
        'vehicle_class' AS target_column_name,
        'vehicle_class' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_transaction_items' AS transform_id,
        '*' AS include_on,
        'seq_number' AS target_column_name,
        'seq_number' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_transaction_items' AS transform_id,
        '*' AS include_on,
        'ext_data' AS target_column_name,
        'ext_data' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_transaction_items' AS transform_id,
        '*' AS include_on,
        'insertl1_dt' AS target_column_name,
        'insertl1_dt' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_transaction_items' AS transform_id,
        '*' AS include_on,
        'is_tractor_truck' AS target_column_name,
        'is_tractor_truck' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_turn_report' AS transform_id,
        '*' AS include_on,
        'operatorid' AS target_column_name,
        'operatorid' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        null AS create_time,
        'Vlasov' AS last_update_by,
        null AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_grnz' AS transform_id,
        '*' AS include_on,
        'is_back' AS target_column_name,
        'is_back' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_grnz' AS transform_id,
        '*' AS include_on,
        'country' AS target_column_name,
        'country' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_grnz' AS transform_id,
        '*' AS include_on,
        'reliability' AS target_column_name,
        'reliability' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

MERGE INTO sym_transform_column t
USING (
    SELECT
        'tr_photos' AS transform_id,
        '*' AS include_on,
        'type' AS target_column_name,
        'type' AS source_column_name,
        0 AS pk,
        'copy' AS transform_type,
        null AS transform_expression,
        1 AS transform_order,
        SYSDATE AS create_time,
        'vlasov' AS last_update_by,
        SYSDATE AS last_update_time,
        null AS description
    FROM dual
) s
ON (
    t.transform_id = s.transform_id AND
    t.include_on = s.include_on AND
    t.target_column_name = s.target_column_name
)
WHEN MATCHED THEN
    UPDATE SET
        t.source_column_name = s.source_column_name,
        t.pk = s.pk,
        t.transform_type = s.transform_type,
        t.transform_expression = s.transform_expression,
        t.transform_order = s.transform_order,
        t.last_update_by = s.last_update_by,
        t.last_update_time = s.last_update_time,
        t.description = s.description
WHEN NOT MATCHED THEN
    INSERT (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description)
    VALUES (s.transform_id, s.include_on, s.target_column_name, s.source_column_name, s.pk, s.transform_type, s.transform_expression, s.transform_order, s.create_time, s.last_update_by, s.last_update_time, s.description);

update sym_transform_column set
  transform_type = 'bsh',
  transform_expression = 'if (currentValue.equals("0000-00-00 00:00:00")) { return -62170167600000L; } else { return currentValue; }'
where transform_id='tr_transactions' and target_column_name='mop_expires';

update sym_transform_column set
  transform_type = 'bsh',
  transform_expression = 'if (currentValue.equals("0000-00-00 00:00:00")) { return -62170167600000L; } else { return currentValue; }'
where transform_id='tr_transactions' and target_column_name='recognition_time';

update sym_transform_column set
  transform_type = 'bsh',
  transform_expression = 'if (currentValue.equals("0000-00-00 00:00:00")) { return -62170167600000L; } else { return currentValue; }'
where transform_id='tr_transactions' and target_column_name='entry_dt';

update sym_transform_column set
  transform_type = 'bsh',
  transform_expression = 'if (currentValue.equals("0000-00-00 00:00:00")) { return -62170167600000L; } else { return currentValue; }'
where transform_id='tr_turn_report' and target_column_name='dt_operday';

update sym_transform_column set
  transform_type = 'bsh',
  transform_expression = 'if (currentValue.equals("0000-00-00 00:00:00")) { return -62170167600000L; } else { return currentValue; }'
where transform_id='tr_turn_report_ex' and target_column_name='fd_not_sent_dt';

update sym_transform_column set
  transform_type = 'bsh',
  transform_expression = 'if (currentValue.equals("0000-00-00 00:00:00")) { return -62170167600000L; } else { return currentValue; }'
where transform_id='tr_roaming_transactions' and target_column_name='DateTimeEntry';

COMMIT;
