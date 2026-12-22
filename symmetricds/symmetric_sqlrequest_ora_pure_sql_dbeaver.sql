-- Исправленный вариант для DBeaver / SQL Developer / JDBC
-- Без PL/SQL BEGIN/END и без SQL*Plus-разделителя '/'.
-- Повторный запуск не должен давать ORA-00001: дубликаты пропускаются.
-- Время SYSDATE используется напрямую, без TO_DATE(SYSDATE,...).

-- Пропущено удаление из исходного файла: DELETE FROM sym_channel;

-- Пропущено удаление из исходного файла: DELETE FROM sym_node_group;

INSERT INTO sym_node_group (
    node_group_id,
    description,
    create_time,
    last_update_by,
    last_update_time
)
SELECT
    'level2',
    'Level SVP2',
    SYSDATE,
    'vlasov',
    SYSDATE
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_node_group WHERE node_group_id = 'level2'
);

INSERT INTO sym_node_group (
    node_group_id,
    description,
    create_time,
    last_update_by,
    last_update_time
)
SELECT
    'level1',
    'Level LC',
    SYSDATE,
    'vlasov',
    SYSDATE
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_node_group WHERE node_group_id = 'level1'
);

INSERT INTO sym_node_group_link (
    source_node_group_id,
    target_node_group_id,
    data_event_action,
    sync_config_enabled,
    is_reversible,
    create_time,
    last_update_by,
    last_update_time
)
SELECT
    'level1',
    'level2',
    'P',
    1,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_node_group_link WHERE source_node_group_id = 'level1' AND target_node_group_id = 'level2'
);

INSERT INTO sym_node_group_link (
    source_node_group_id,
    target_node_group_id,
    data_event_action,
    sync_config_enabled,
    is_reversible,
    create_time,
    last_update_by,
    last_update_time
)
SELECT
    'level2',
    'level1',
    'W',
    1,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_node_group_link WHERE source_node_group_id = 'level2' AND target_node_group_id = 'level1'
);

INSERT INTO sym_router (
    router_id,
    target_catalog_name,
    target_schema_name,
    target_table_name,
    source_node_group_id,
    target_node_group_id,
    router_type,
    router_expression,
    sync_on_update,
    sync_on_insert,
    sync_on_delete,
    use_source_catalog_schema,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    '1_2_identity',
    null,
    null,
    null,
    'level1',
    'level2',
    'default',
    null,
    1,
    1,
    1,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_router WHERE router_id = '1_2_identity'
);

INSERT INTO sym_router (
    router_id,
    target_catalog_name,
    target_schema_name,
    target_table_name,
    source_node_group_id,
    target_node_group_id,
    router_type,
    router_expression,
    sync_on_update,
    sync_on_insert,
    sync_on_delete,
    use_source_catalog_schema,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    '2_1_identity',
    null,
    null,
    null,
    'level2',
    'level1',
    'default',
    null,
    1,
    1,
    1,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_router WHERE router_id = '2_1_identity'
);

INSERT INTO sym_channel (
    channel_id,
    processing_order,
    max_batch_size,
    max_batch_to_send,
    max_data_to_route,
    extract_period_millis,
    enabled,
    use_old_data_to_route,
    use_row_data_to_route,
    use_pk_data_to_route,
    reload_flag,
    file_sync_flag,
    contains_big_lob,
    batch_algorithm,
    data_loader_type,
    description,
    queue,
    max_network_kbps,
    data_event_action,
    create_time,
    last_update_by,
    last_update_time
)
SELECT
    'alarms',
    1,
    100000,
    60,
    100000,
    0,
    1,
    1,
    1,
    1,
    0,
    0,
    0,
    'default',
    'default',
    'alarms from lane',
    'default',
    0.000,
    null,
    SYSDATE,
    'vlasov',
    SYSDATE
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_channel WHERE channel_id = 'alarms'
);

INSERT INTO sym_channel (
    channel_id,
    processing_order,
    max_batch_size,
    max_batch_to_send,
    max_data_to_route,
    extract_period_millis,
    enabled,
    use_old_data_to_route,
    use_row_data_to_route,
    use_pk_data_to_route,
    reload_flag,
    file_sync_flag,
    contains_big_lob,
    batch_algorithm,
    data_loader_type,
    description,
    queue,
    max_network_kbps,
    data_event_action,
    create_time,
    last_update_by,
    last_update_time
)
SELECT
    'codes',
    1,
    100000,
    60,
    100000,
    0,
    1,
    1,
    1,
    1,
    0,
    0,
    0,
    'default',
    'default',
    'constant data from level2',
    'default',
    0.000,
    null,
    SYSDATE,
    'vlasov',
    SYSDATE
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_channel WHERE channel_id = 'codes'
);

INSERT INTO sym_channel (
    channel_id,
    processing_order,
    max_batch_size,
    max_batch_to_send,
    max_data_to_route,
    extract_period_millis,
    enabled,
    use_old_data_to_route,
    use_row_data_to_route,
    use_pk_data_to_route,
    reload_flag,
    file_sync_flag,
    contains_big_lob,
    batch_algorithm,
    data_loader_type,
    description,
    queue,
    max_network_kbps,
    data_event_action,
    create_time,
    last_update_by,
    last_update_time
)
SELECT
    'config',
    0,
    2000,
    100,
    10000,
    0,
    1,
    1,
    1,
    1,
    0,
    0,
    1,
    'default',
    'default',
    null,
    'default',
    0.000,
    null,
    SYSDATE,
    'vlasov',
    SYSDATE
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_channel WHERE channel_id = 'config'
);

INSERT INTO sym_channel (
    channel_id,
    processing_order,
    max_batch_size,
    max_batch_to_send,
    max_data_to_route,
    extract_period_millis,
    enabled,
    use_old_data_to_route,
    use_row_data_to_route,
    use_pk_data_to_route,
    reload_flag,
    file_sync_flag,
    contains_big_lob,
    batch_algorithm,
    data_loader_type,
    description,
    queue,
    max_network_kbps,
    data_event_action,
    create_time,
    last_update_by,
    last_update_time
)
SELECT
    'counters',
    1,
    100000,
    60,
    100000,
    0,
    1,
    1,
    1,
    1,
    0,
    0,
    0,
    'default',
    'default',
    'counters from lane',
    'default',
    0.000,
    null,
    SYSDATE,
    'vlasov',
    SYSDATE
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_channel WHERE channel_id = 'counters'
);

INSERT INTO sym_channel (
    channel_id,
    processing_order,
    max_batch_size,
    max_batch_to_send,
    max_data_to_route,
    extract_period_millis,
    enabled,
    use_old_data_to_route,
    use_row_data_to_route,
    use_pk_data_to_route,
    reload_flag,
    file_sync_flag,
    contains_big_lob,
    batch_algorithm,
    data_loader_type,
    description,
    queue,
    max_network_kbps,
    data_event_action,
    create_time,
    last_update_by,
    last_update_time
)
SELECT
    'default',
    99999,
    1000,
    100,
    10000,
    0,
    1,
    1,
    1,
    1,
    0,
    0,
    0,
    'default',
    'default',
    null,
    'default',
    0.000,
    null,
    SYSDATE,
    'vlasov',
    SYSDATE
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_channel WHERE channel_id = 'default'
);

INSERT INTO sym_channel (
    channel_id,
    processing_order,
    max_batch_size,
    max_batch_to_send,
    max_data_to_route,
    extract_period_millis,
    enabled,
    use_old_data_to_route,
    use_row_data_to_route,
    use_pk_data_to_route,
    reload_flag,
    file_sync_flag,
    contains_big_lob,
    batch_algorithm,
    data_loader_type,
    description,
    queue,
    max_network_kbps,
    data_event_action,
    create_time,
    last_update_by,
    last_update_time
)
SELECT
    'dynamic',
    99999,
    1000,
    100,
    10000,
    0,
    1,
    1,
    1,
    1,
    0,
    0,
    0,
    'default',
    'default',
    null,
    'default',
    0.000,
    null,
    SYSDATE,
    'vlasov',
    SYSDATE
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_channel WHERE channel_id = 'dynamic'
);

INSERT INTO sym_channel (
    channel_id,
    processing_order,
    max_batch_size,
    max_batch_to_send,
    max_data_to_route,
    extract_period_millis,
    enabled,
    use_old_data_to_route,
    use_row_data_to_route,
    use_pk_data_to_route,
    reload_flag,
    file_sync_flag,
    contains_big_lob,
    batch_algorithm,
    data_loader_type,
    description,
    queue,
    max_network_kbps,
    data_event_action,
    create_time,
    last_update_by,
    last_update_time
)
SELECT
    'filesync',
    3,
    100,
    100,
    10000,
    0,
    1,
    1,
    1,
    1,
    0,
    1,
    0,
    'nontransactional',
    'default',
    null,
    'default',
    0.000,
    null,
    SYSDATE,
    'vlasov',
    SYSDATE
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_channel WHERE channel_id = 'filesync'
);

INSERT INTO sym_channel (
    channel_id,
    processing_order,
    max_batch_size,
    max_batch_to_send,
    max_data_to_route,
    extract_period_millis,
    enabled,
    use_old_data_to_route,
    use_row_data_to_route,
    use_pk_data_to_route,
    reload_flag,
    file_sync_flag,
    contains_big_lob,
    batch_algorithm,
    data_loader_type,
    description,
    queue,
    max_network_kbps,
    data_event_action,
    create_time,
    last_update_by,
    last_update_time
)
SELECT
    'filesync_reload',
    1,
    10000,
    100,
    10000,
    0,
    1,
    1,
    1,
    1,
    1,
    1,
    0,
    'nontransactional',
    'default',
    null,
    'default',
    0.000,
    null,
    SYSDATE,
    'vlasov',
    SYSDATE
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_channel WHERE channel_id = 'filesync_reload'
);

INSERT INTO sym_channel (
    channel_id,
    processing_order,
    max_batch_size,
    max_batch_to_send,
    max_data_to_route,
    extract_period_millis,
    enabled,
    use_old_data_to_route,
    use_row_data_to_route,
    use_pk_data_to_route,
    reload_flag,
    file_sync_flag,
    contains_big_lob,
    batch_algorithm,
    data_loader_type,
    description,
    queue,
    max_network_kbps,
    data_event_action,
    create_time,
    last_update_by,
    last_update_time
)
SELECT
    'heartbeat',
    2,
    100,
    100,
    10000,
    0,
    1,
    1,
    1,
    1,
    0,
    0,
    0,
    'default',
    'default',
    null,
    'default',
    0.000,
    null,
    SYSDATE,
    'vlasov',
    SYSDATE
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_channel WHERE channel_id = 'heartbeat'
);

INSERT INTO sym_channel (
    channel_id,
    processing_order,
    max_batch_size,
    max_batch_to_send,
    max_data_to_route,
    extract_period_millis,
    enabled,
    use_old_data_to_route,
    use_row_data_to_route,
    use_pk_data_to_route,
    reload_flag,
    file_sync_flag,
    contains_big_lob,
    batch_algorithm,
    data_loader_type,
    description,
    queue,
    max_network_kbps,
    data_event_action,
    create_time,
    last_update_by,
    last_update_time
)
SELECT
    'journeys',
    1,
    100000,
    60,
    100000,
    0,
    1,
    1,
    1,
    1,
    0,
    0,
    0,
    'default',
    'default',
    'journeys information',
    'default',
    0.000,
    null,
    SYSDATE,
    'vlasov',
    SYSDATE
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_channel WHERE channel_id = 'journeys'
);

INSERT INTO sym_channel (
    channel_id,
    processing_order,
    max_batch_size,
    max_batch_to_send,
    max_data_to_route,
    extract_period_millis,
    enabled,
    use_old_data_to_route,
    use_row_data_to_route,
    use_pk_data_to_route,
    reload_flag,
    file_sync_flag,
    contains_big_lob,
    batch_algorithm,
    data_loader_type,
    description,
    queue,
    max_network_kbps,
    data_event_action,
    create_time,
    last_update_by,
    last_update_time
)
SELECT
    'monitor',
    2,
    100,
    100,
    500000,
    0,
    1,
    1,
    1,
    1,
    0,
    0,
    1,
    'default',
    'default',
    null,
    'default',
    0.000,
    null,
    SYSDATE,
    'vlasov',
    SYSDATE
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_channel WHERE channel_id = 'monitor'
);

INSERT INTO sym_channel (
    channel_id,
    processing_order,
    max_batch_size,
    max_batch_to_send,
    max_data_to_route,
    extract_period_millis,
    enabled,
    use_old_data_to_route,
    use_row_data_to_route,
    use_pk_data_to_route,
    reload_flag,
    file_sync_flag,
    contains_big_lob,
    batch_algorithm,
    data_loader_type,
    description,
    queue,
    max_network_kbps,
    data_event_action,
    create_time,
    last_update_by,
    last_update_time
)
SELECT
    'obe',
    1,
    100000,
    60,
    100000,
    0,
    1,
    1,
    1,
    1,
    0,
    0,
    0,
    'default',
    'default',
    'obe information',
    'default',
    0.000,
    null,
    SYSDATE,
    'vlasov',
    SYSDATE
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_channel WHERE channel_id = 'obe'
);

INSERT INTO sym_channel (
    channel_id,
    processing_order,
    max_batch_size,
    max_batch_to_send,
    max_data_to_route,
    extract_period_millis,
    enabled,
    use_old_data_to_route,
    use_row_data_to_route,
    use_pk_data_to_route,
    reload_flag,
    file_sync_flag,
    contains_big_lob,
    batch_algorithm,
    data_loader_type,
    description,
    queue,
    max_network_kbps,
    data_event_action,
    create_time,
    last_update_by,
    last_update_time
)
SELECT
    'parameters',
    1,
    100000,
    60,
    100000,
    0,
    1,
    1,
    1,
    1,
    0,
    0,
    0,
    'default',
    'default',
    'lane parameters',
    'default',
    0.000,
    null,
    SYSDATE,
    'vlasov',
    SYSDATE
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_channel WHERE channel_id = 'parameters'
);

INSERT INTO sym_channel (
    channel_id,
    processing_order,
    max_batch_size,
    max_batch_to_send,
    max_data_to_route,
    extract_period_millis,
    enabled,
    use_old_data_to_route,
    use_row_data_to_route,
    use_pk_data_to_route,
    reload_flag,
    file_sync_flag,
    contains_big_lob,
    batch_algorithm,
    data_loader_type,
    description,
    queue,
    max_network_kbps,
    data_event_action,
    create_time,
    last_update_by,
    last_update_time
)
SELECT
    'photos',
    1,
    10,
    10,
    50,
    0,
    1,
    0,
    1,
    1,
    0,
    0,
    1,
    'nontransactional',
    'default',
    'photos',
    'default',
    0.000,
    null,
    SYSDATE,
    'vlasov',
    SYSDATE
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_channel WHERE channel_id = 'photos'
);

INSERT INTO sym_channel (
    channel_id,
    processing_order,
    max_batch_size,
    max_batch_to_send,
    max_data_to_route,
    extract_period_millis,
    enabled,
    use_old_data_to_route,
    use_row_data_to_route,
    use_pk_data_to_route,
    reload_flag,
    file_sync_flag,
    contains_big_lob,
    batch_algorithm,
    data_loader_type,
    description,
    queue,
    max_network_kbps,
    data_event_action,
    create_time,
    last_update_by,
    last_update_time
)
SELECT
    'plates',
    1,
    100,
    1000,
    100000,
    0,
    1,
    1,
    1,
    1,
    0,
    0,
    0,
    'default',
    'default',
    'blacklisted plates',
    'default',
    0.000,
    null,
    SYSDATE,
    'vlasov',
    SYSDATE
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_channel WHERE channel_id = 'plates'
);

INSERT INTO sym_channel (
    channel_id,
    processing_order,
    max_batch_size,
    max_batch_to_send,
    max_data_to_route,
    extract_period_millis,
    enabled,
    use_old_data_to_route,
    use_row_data_to_route,
    use_pk_data_to_route,
    reload_flag,
    file_sync_flag,
    contains_big_lob,
    batch_algorithm,
    data_loader_type,
    description,
    queue,
    max_network_kbps,
    data_event_action,
    create_time,
    last_update_by,
    last_update_time
)
SELECT
    'reload',
    1,
    10000,
    1,
    10000,
    0,
    1,
    1,
    1,
    1,
    1,
    0,
    0,
    'default',
    'default',
    null,
    'default',
    0.000,
    null,
    SYSDATE,
    'vlasov',
    SYSDATE
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_channel WHERE channel_id = 'reload'
);

INSERT INTO sym_channel (
    channel_id,
    processing_order,
    max_batch_size,
    max_batch_to_send,
    max_data_to_route,
    extract_period_millis,
    enabled,
    use_old_data_to_route,
    use_row_data_to_route,
    use_pk_data_to_route,
    reload_flag,
    file_sync_flag,
    contains_big_lob,
    batch_algorithm,
    data_loader_type,
    description,
    queue,
    max_network_kbps,
    data_event_action,
    create_time,
    last_update_by,
    last_update_time
)
SELECT
    'reports',
    1,
    500,
    500,
    5000,
    0,
    1,
    1,
    1,
    1,
    0,
    0,
    0,
    'nontransactional',
    'default',
    'fiscal reports data from lane',
    'default',
    0.000,
    null,
    SYSDATE,
    'vlasov',
    SYSDATE
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_channel WHERE channel_id = 'reports'
);

INSERT INTO sym_channel (
    channel_id,
    processing_order,
    max_batch_size,
    max_batch_to_send,
    max_data_to_route,
    extract_period_millis,
    enabled,
    use_old_data_to_route,
    use_row_data_to_route,
    use_pk_data_to_route,
    reload_flag,
    file_sync_flag,
    contains_big_lob,
    batch_algorithm,
    data_loader_type,
    description,
    queue,
    max_network_kbps,
    data_event_action,
    create_time,
    last_update_by,
    last_update_time
)
SELECT
    'roaming_lists',
    1,
    2000000,
    20,
    2000000,
    0,
    1,
    0,
    0,
    1,
    0,
    0,
    0,
    'default',
    'default',
    'roaming lists from L3',
    'default',
    0.000,
    null,
    SYSDATE,
    'vlasov',
    SYSDATE
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_channel WHERE channel_id = 'roaming_lists'
);

INSERT INTO sym_channel (
    channel_id,
    processing_order,
    max_batch_size,
    max_batch_to_send,
    max_data_to_route,
    extract_period_millis,
    enabled,
    use_old_data_to_route,
    use_row_data_to_route,
    use_pk_data_to_route,
    reload_flag,
    file_sync_flag,
    contains_big_lob,
    batch_algorithm,
    data_loader_type,
    description,
    queue,
    max_network_kbps,
    data_event_action,
    create_time,
    last_update_by,
    last_update_time
)
SELECT
    'roaming_trans',
    1,
    50,
    500,
    10000,
    0,
    1,
    1,
    1,
    1,
    0,
    0,
    0,
    'default',
    'default',
    'roaming transactional data from lane',
    'default',
    0.000,
    null,
    SYSDATE,
    'vlasov',
    SYSDATE
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_channel WHERE channel_id = 'roaming_trans'
);

INSERT INTO sym_channel (
    channel_id,
    processing_order,
    max_batch_size,
    max_batch_to_send,
    max_data_to_route,
    extract_period_millis,
    enabled,
    use_old_data_to_route,
    use_row_data_to_route,
    use_pk_data_to_route,
    reload_flag,
    file_sync_flag,
    contains_big_lob,
    batch_algorithm,
    data_loader_type,
    description,
    queue,
    max_network_kbps,
    data_event_action,
    create_time,
    last_update_by,
    last_update_time
)
SELECT
    'staff',
    1,
    100000,
    60,
    100000,
    0,
    1,
    1,
    1,
    1,
    0,
    0,
    0,
    'default',
    'default',
    'staff data from level2',
    'default',
    0.000,
    null,
    SYSDATE,
    'vlasov',
    SYSDATE
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_channel WHERE channel_id = 'staff'
);

INSERT INTO sym_channel (
    channel_id,
    processing_order,
    max_batch_size,
    max_batch_to_send,
    max_data_to_route,
    extract_period_millis,
    enabled,
    use_old_data_to_route,
    use_row_data_to_route,
    use_pk_data_to_route,
    reload_flag,
    file_sync_flag,
    contains_big_lob,
    batch_algorithm,
    data_loader_type,
    description,
    queue,
    max_network_kbps,
    data_event_action,
    create_time,
    last_update_by,
    last_update_time
)
SELECT
    'tariffs',
    1,
    10000,
    60,
    100000,
    0,
    1,
    1,
    1,
    1,
    0,
    0,
    0,
    'default',
    'default',
    'tariffs data from level2',
    'default',
    0.000,
    null,
    SYSDATE,
    'vlasov',
    SYSDATE
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_channel WHERE channel_id = 'tariffs'
);

INSERT INTO sym_channel (
    channel_id,
    processing_order,
    max_batch_size,
    max_batch_to_send,
    max_data_to_route,
    extract_period_millis,
    enabled,
    use_old_data_to_route,
    use_row_data_to_route,
    use_pk_data_to_route,
    reload_flag,
    file_sync_flag,
    contains_big_lob,
    batch_algorithm,
    data_loader_type,
    description,
    queue,
    max_network_kbps,
    data_event_action,
    create_time,
    last_update_by,
    last_update_time
)
SELECT
    'titles',
    1,
    5000,
    20,
    100000,
    0,
    1,
    1,
    1,
    1,
    0,
    0,
    0,
    'nontransactional',
    'default',
    'titles (csc and obu) data from level2',
    'default',
    0.000,
    null,
    SYSDATE,
    'vlasov',
    SYSDATE
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_channel WHERE channel_id = 'titles'
);

INSERT INTO sym_channel (
    channel_id,
    processing_order,
    max_batch_size,
    max_batch_to_send,
    max_data_to_route,
    extract_period_millis,
    enabled,
    use_old_data_to_route,
    use_row_data_to_route,
    use_pk_data_to_route,
    reload_flag,
    file_sync_flag,
    contains_big_lob,
    batch_algorithm,
    data_loader_type,
    description,
    queue,
    max_network_kbps,
    data_event_action,
    create_time,
    last_update_by,
    last_update_time
)
SELECT
    'transactions',
    1,
    100,
    500,
    20000,
    0,
    1,
    1,
    1,
    1,
    0,
    0,
    0,
    'default',
    'default',
    'transactional data from lane',
    'default',
    0.000,
    null,
    SYSDATE,
    'vlasov',
    SYSDATE
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_channel WHERE channel_id = 'transactions'
);

INSERT INTO sym_channel (
    channel_id,
    processing_order,
    max_batch_size,
    max_batch_to_send,
    max_data_to_route,
    extract_period_millis,
    enabled,
    use_old_data_to_route,
    use_row_data_to_route,
    use_pk_data_to_route,
    reload_flag,
    file_sync_flag,
    contains_big_lob,
    batch_algorithm,
    data_loader_type,
    description,
    queue,
    max_network_kbps,
    data_event_action,
    create_time,
    last_update_by,
    last_update_time
)
SELECT
    'vehicles',
    1,
    100000,
    60,
    100000,
    0,
    1,
    1,
    1,
    1,
    0,
    0,
    0,
    'default',
    'default',
    'vehicles data from lane',
    'default',
    0.000,
    null,
    SYSDATE,
    'vlasov',
    SYSDATE
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_channel WHERE channel_id = 'vehicles'
);

INSERT INTO sym_trigger (
    trigger_id,
    source_catalog_name,
    source_schema_name,
    source_table_name,
    channel_id,
    reload_channel_id,
    sync_on_update,
    sync_on_insert,
    sync_on_delete,
    sync_on_incoming_batch,
    name_for_update_trigger,
    name_for_insert_trigger,
    name_for_delete_trigger,
    sync_on_update_condition,
    sync_on_insert_condition,
    sync_on_delete_condition,
    custom_before_update_text,
    custom_before_insert_text,
    custom_before_delete_text,
    custom_on_update_text,
    custom_on_insert_text,
    custom_on_delete_text,
    external_select,
    tx_id_expression,
    channel_expression,
    excluded_column_names,
    included_column_names,
    sync_key_names,
    use_stream_lobs,
    use_capture_lobs,
    use_capture_old_data,
    use_handle_key_updates,
    stream_row,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'ETS_providers',
    null,
    null,
    'ETS_providers',
    'roaming_lists',
    'reload',
    1,
    1,
    1,
    0,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    0,
    0,
    1,
    0,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger WHERE trigger_id = 'ETS_providers'
);

INSERT INTO sym_trigger (
    trigger_id,
    source_catalog_name,
    source_schema_name,
    source_table_name,
    channel_id,
    reload_channel_id,
    sync_on_update,
    sync_on_insert,
    sync_on_delete,
    sync_on_incoming_batch,
    name_for_update_trigger,
    name_for_insert_trigger,
    name_for_delete_trigger,
    sync_on_update_condition,
    sync_on_insert_condition,
    sync_on_delete_condition,
    custom_before_update_text,
    custom_before_insert_text,
    custom_before_delete_text,
    custom_on_update_text,
    custom_on_insert_text,
    custom_on_delete_text,
    external_select,
    tx_id_expression,
    channel_expression,
    excluded_column_names,
    included_column_names,
    sync_key_names,
    use_stream_lobs,
    use_capture_lobs,
    use_capture_old_data,
    use_handle_key_updates,
    stream_row,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'alarms',
    null,
    null,
    'alarms',
    'alarms',
    'reload',
    1,
    1,
    0,
    0,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    0,
    0,
    1,
    0,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger WHERE trigger_id = 'alarms'
);

INSERT INTO sym_trigger (
    trigger_id,
    source_catalog_name,
    source_schema_name,
    source_table_name,
    channel_id,
    reload_channel_id,
    sync_on_update,
    sync_on_insert,
    sync_on_delete,
    sync_on_incoming_batch,
    name_for_update_trigger,
    name_for_insert_trigger,
    name_for_delete_trigger,
    sync_on_update_condition,
    sync_on_insert_condition,
    sync_on_delete_condition,
    custom_before_update_text,
    custom_before_insert_text,
    custom_before_delete_text,
    custom_on_update_text,
    custom_on_insert_text,
    custom_on_delete_text,
    external_select,
    tx_id_expression,
    channel_expression,
    excluded_column_names,
    included_column_names,
    sync_key_names,
    use_stream_lobs,
    use_capture_lobs,
    use_capture_old_data,
    use_handle_key_updates,
    stream_row,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'blacklisted_plates',
    null,
    null,
    'blacklisted_plates',
    'plates',
    'reload',
    1,
    1,
    1,
    1,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    0,
    0,
    1,
    0,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger WHERE trigger_id = 'blacklisted_plates'
);

INSERT INTO sym_trigger (
    trigger_id,
    source_catalog_name,
    source_schema_name,
    source_table_name,
    channel_id,
    reload_channel_id,
    sync_on_update,
    sync_on_insert,
    sync_on_delete,
    sync_on_incoming_batch,
    name_for_update_trigger,
    name_for_insert_trigger,
    name_for_delete_trigger,
    sync_on_update_condition,
    sync_on_insert_condition,
    sync_on_delete_condition,
    custom_before_update_text,
    custom_before_insert_text,
    custom_before_delete_text,
    custom_on_update_text,
    custom_on_insert_text,
    custom_on_delete_text,
    external_select,
    tx_id_expression,
    channel_expression,
    excluded_column_names,
    included_column_names,
    sync_key_names,
    use_stream_lobs,
    use_capture_lobs,
    use_capture_old_data,
    use_handle_key_updates,
    stream_row,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'class_counters',
    null,
    null,
    'class_counters',
    'counters',
    'reload',
    1,
    1,
    0,
    0,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    0,
    0,
    1,
    0,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger WHERE trigger_id = 'class_counters'
);

INSERT INTO sym_trigger (
    trigger_id,
    source_catalog_name,
    source_schema_name,
    source_table_name,
    channel_id,
    reload_channel_id,
    sync_on_update,
    sync_on_insert,
    sync_on_delete,
    sync_on_incoming_batch,
    name_for_update_trigger,
    name_for_insert_trigger,
    name_for_delete_trigger,
    sync_on_update_condition,
    sync_on_insert_condition,
    sync_on_delete_condition,
    custom_before_update_text,
    custom_before_insert_text,
    custom_before_delete_text,
    custom_on_update_text,
    custom_on_insert_text,
    custom_on_delete_text,
    external_select,
    tx_id_expression,
    channel_expression,
    excluded_column_names,
    included_column_names,
    sync_key_names,
    use_stream_lobs,
    use_capture_lobs,
    use_capture_old_data,
    use_handle_key_updates,
    stream_row,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'documentinfo',
    null,
    null,
    'documentinfo',
    'codes',
    'reload',
    1,
    1,
    1,
    1,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    0,
    0,
    1,
    0,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger WHERE trigger_id = 'documentinfo'
);

INSERT INTO sym_trigger (
    trigger_id,
    source_catalog_name,
    source_schema_name,
    source_table_name,
    channel_id,
    reload_channel_id,
    sync_on_update,
    sync_on_insert,
    sync_on_delete,
    sync_on_incoming_batch,
    name_for_update_trigger,
    name_for_insert_trigger,
    name_for_delete_trigger,
    sync_on_update_condition,
    sync_on_insert_condition,
    sync_on_delete_condition,
    custom_before_update_text,
    custom_before_insert_text,
    custom_before_delete_text,
    custom_on_update_text,
    custom_on_insert_text,
    custom_on_delete_text,
    external_select,
    tx_id_expression,
    channel_expression,
    excluded_column_names,
    included_column_names,
    sync_key_names,
    use_stream_lobs,
    use_capture_lobs,
    use_capture_old_data,
    use_handle_key_updates,
    stream_row,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'emergency_passages',
    null,
    null,
    'emergency_passages',
    'reports',
    'reload',
    1,
    1,
    0,
    0,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    0,
    0,
    1,
    0,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger WHERE trigger_id = 'emergency_passages'
);

INSERT INTO sym_trigger (
    trigger_id,
    source_catalog_name,
    source_schema_name,
    source_table_name,
    channel_id,
    reload_channel_id,
    sync_on_update,
    sync_on_insert,
    sync_on_delete,
    sync_on_incoming_batch,
    name_for_update_trigger,
    name_for_insert_trigger,
    name_for_delete_trigger,
    sync_on_update_condition,
    sync_on_insert_condition,
    sync_on_delete_condition,
    custom_before_update_text,
    custom_before_insert_text,
    custom_before_delete_text,
    custom_on_update_text,
    custom_on_insert_text,
    custom_on_delete_text,
    external_select,
    tx_id_expression,
    channel_expression,
    excluded_column_names,
    included_column_names,
    sync_key_names,
    use_stream_lobs,
    use_capture_lobs,
    use_capture_old_data,
    use_handle_key_updates,
    stream_row,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'emergency_types',
    null,
    null,
    'emergency_types',
    'parameters',
    'reload',
    1,
    1,
    1,
    1,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    0,
    0,
    1,
    0,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger WHERE trigger_id = 'emergency_types'
);

INSERT INTO sym_trigger (
    trigger_id,
    source_catalog_name,
    source_schema_name,
    source_table_name,
    channel_id,
    reload_channel_id,
    sync_on_update,
    sync_on_insert,
    sync_on_delete,
    sync_on_incoming_batch,
    name_for_update_trigger,
    name_for_insert_trigger,
    name_for_delete_trigger,
    sync_on_update_condition,
    sync_on_insert_condition,
    sync_on_delete_condition,
    custom_before_update_text,
    custom_before_insert_text,
    custom_before_delete_text,
    custom_on_update_text,
    custom_on_insert_text,
    custom_on_delete_text,
    external_select,
    tx_id_expression,
    channel_expression,
    excluded_column_names,
    included_column_names,
    sync_key_names,
    use_stream_lobs,
    use_capture_lobs,
    use_capture_old_data,
    use_handle_key_updates,
    stream_row,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'farecodes',
    null,
    null,
    'farecodes',
    'tariffs',
    'reload',
    1,
    1,
    1,
    1,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    0,
    0,
    1,
    0,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger WHERE trigger_id = 'farecodes'
);

INSERT INTO sym_trigger (
    trigger_id,
    source_catalog_name,
    source_schema_name,
    source_table_name,
    channel_id,
    reload_channel_id,
    sync_on_update,
    sync_on_insert,
    sync_on_delete,
    sync_on_incoming_batch,
    name_for_update_trigger,
    name_for_insert_trigger,
    name_for_delete_trigger,
    sync_on_update_condition,
    sync_on_insert_condition,
    sync_on_delete_condition,
    custom_before_update_text,
    custom_before_insert_text,
    custom_before_delete_text,
    custom_on_update_text,
    custom_on_insert_text,
    custom_on_delete_text,
    external_select,
    tx_id_expression,
    channel_expression,
    excluded_column_names,
    included_column_names,
    sync_key_names,
    use_stream_lobs,
    use_capture_lobs,
    use_capture_old_data,
    use_handle_key_updates,
    stream_row,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'fareinfo',
    null,
    null,
    'fareinfo',
    'tariffs',
    'reload',
    1,
    1,
    1,
    1,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    0,
    0,
    1,
    0,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger WHERE trigger_id = 'fareinfo'
);

INSERT INTO sym_trigger (
    trigger_id,
    source_catalog_name,
    source_schema_name,
    source_table_name,
    channel_id,
    reload_channel_id,
    sync_on_update,
    sync_on_insert,
    sync_on_delete,
    sync_on_incoming_batch,
    name_for_update_trigger,
    name_for_insert_trigger,
    name_for_delete_trigger,
    sync_on_update_condition,
    sync_on_insert_condition,
    sync_on_delete_condition,
    custom_before_update_text,
    custom_before_insert_text,
    custom_before_delete_text,
    custom_on_update_text,
    custom_on_insert_text,
    custom_on_delete_text,
    external_select,
    tx_id_expression,
    channel_expression,
    excluded_column_names,
    included_column_names,
    sync_key_names,
    use_stream_lobs,
    use_capture_lobs,
    use_capture_old_data,
    use_handle_key_updates,
    stream_row,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'fares',
    null,
    null,
    'fares',
    'tariffs',
    'reload',
    1,
    1,
    1,
    1,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    0,
    0,
    1,
    0,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger WHERE trigger_id = 'fares'
);

INSERT INTO sym_trigger (
    trigger_id,
    source_catalog_name,
    source_schema_name,
    source_table_name,
    channel_id,
    reload_channel_id,
    sync_on_update,
    sync_on_insert,
    sync_on_delete,
    sync_on_incoming_batch,
    name_for_update_trigger,
    name_for_insert_trigger,
    name_for_delete_trigger,
    sync_on_update_condition,
    sync_on_insert_condition,
    sync_on_delete_condition,
    custom_before_update_text,
    custom_before_insert_text,
    custom_before_delete_text,
    custom_on_update_text,
    custom_on_insert_text,
    custom_on_delete_text,
    external_select,
    tx_id_expression,
    channel_expression,
    excluded_column_names,
    included_column_names,
    sync_key_names,
    use_stream_lobs,
    use_capture_lobs,
    use_capture_old_data,
    use_handle_key_updates,
    stream_row,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'fiscaloperations',
    null,
    null,
    'fiscaloperations',
    'transactions',
    'reload',
    1,
    1,
    0,
    0,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    0,
    0,
    1,
    0,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger WHERE trigger_id = 'fiscaloperations'
);

INSERT INTO sym_trigger (
    trigger_id,
    source_catalog_name,
    source_schema_name,
    source_table_name,
    channel_id,
    reload_channel_id,
    sync_on_update,
    sync_on_insert,
    sync_on_delete,
    sync_on_incoming_batch,
    name_for_update_trigger,
    name_for_insert_trigger,
    name_for_delete_trigger,
    sync_on_update_condition,
    sync_on_insert_condition,
    sync_on_delete_condition,
    custom_before_update_text,
    custom_before_insert_text,
    custom_before_delete_text,
    custom_on_update_text,
    custom_on_insert_text,
    custom_on_delete_text,
    external_select,
    tx_id_expression,
    channel_expression,
    excluded_column_names,
    included_column_names,
    sync_key_names,
    use_stream_lobs,
    use_capture_lobs,
    use_capture_old_data,
    use_handle_key_updates,
    stream_row,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'grnz',
    null,
    null,
    'grnz',
    'vehicles',
    'reload',
    1,
    1,
    0,
    0,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    0,
    0,
    1,
    0,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger WHERE trigger_id = 'grnz'
);

INSERT INTO sym_trigger (
    trigger_id,
    source_catalog_name,
    source_schema_name,
    source_table_name,
    channel_id,
    reload_channel_id,
    sync_on_update,
    sync_on_insert,
    sync_on_delete,
    sync_on_incoming_batch,
    name_for_update_trigger,
    name_for_insert_trigger,
    name_for_delete_trigger,
    sync_on_update_condition,
    sync_on_insert_condition,
    sync_on_delete_condition,
    custom_before_update_text,
    custom_before_insert_text,
    custom_before_delete_text,
    custom_on_update_text,
    custom_on_insert_text,
    custom_on_delete_text,
    external_select,
    tx_id_expression,
    channel_expression,
    excluded_column_names,
    included_column_names,
    sync_key_names,
    use_stream_lobs,
    use_capture_lobs,
    use_capture_old_data,
    use_handle_key_updates,
    stream_row,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'ious',
    null,
    null,
    'ious',
    'reports',
    'reload',
    1,
    1,
    0,
    0,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    0,
    0,
    1,
    0,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger WHERE trigger_id = 'ious'
);

INSERT INTO sym_trigger (
    trigger_id,
    source_catalog_name,
    source_schema_name,
    source_table_name,
    channel_id,
    reload_channel_id,
    sync_on_update,
    sync_on_insert,
    sync_on_delete,
    sync_on_incoming_batch,
    name_for_update_trigger,
    name_for_insert_trigger,
    name_for_delete_trigger,
    sync_on_update_condition,
    sync_on_insert_condition,
    sync_on_delete_condition,
    custom_before_update_text,
    custom_before_insert_text,
    custom_before_delete_text,
    custom_on_update_text,
    custom_on_insert_text,
    custom_on_delete_text,
    external_select,
    tx_id_expression,
    channel_expression,
    excluded_column_names,
    included_column_names,
    sync_key_names,
    use_stream_lobs,
    use_capture_lobs,
    use_capture_old_data,
    use_handle_key_updates,
    stream_row,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'journeyinfo',
    null,
    null,
    'journeyinfo',
    'journeys',
    'reload',
    1,
    1,
    1,
    1,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    0,
    0,
    1,
    0,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger WHERE trigger_id = 'journeyinfo'
);

INSERT INTO sym_trigger (
    trigger_id,
    source_catalog_name,
    source_schema_name,
    source_table_name,
    channel_id,
    reload_channel_id,
    sync_on_update,
    sync_on_insert,
    sync_on_delete,
    sync_on_incoming_batch,
    name_for_update_trigger,
    name_for_insert_trigger,
    name_for_delete_trigger,
    sync_on_update_condition,
    sync_on_insert_condition,
    sync_on_delete_condition,
    custom_before_update_text,
    custom_before_insert_text,
    custom_before_delete_text,
    custom_on_update_text,
    custom_on_insert_text,
    custom_on_delete_text,
    external_select,
    tx_id_expression,
    channel_expression,
    excluded_column_names,
    included_column_names,
    sync_key_names,
    use_stream_lobs,
    use_capture_lobs,
    use_capture_old_data,
    use_handle_key_updates,
    stream_row,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'journeys',
    null,
    null,
    'journeys',
    'journeys',
    'reload',
    1,
    1,
    1,
    1,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    0,
    0,
    1,
    0,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger WHERE trigger_id = 'journeys'
);

INSERT INTO sym_trigger (
    trigger_id,
    source_catalog_name,
    source_schema_name,
    source_table_name,
    channel_id,
    reload_channel_id,
    sync_on_update,
    sync_on_insert,
    sync_on_delete,
    sync_on_incoming_batch,
    name_for_update_trigger,
    name_for_insert_trigger,
    name_for_delete_trigger,
    sync_on_update_condition,
    sync_on_insert_condition,
    sync_on_delete_condition,
    custom_before_update_text,
    custom_before_insert_text,
    custom_before_delete_text,
    custom_on_update_text,
    custom_on_insert_text,
    custom_on_delete_text,
    external_select,
    tx_id_expression,
    channel_expression,
    excluded_column_names,
    included_column_names,
    sync_key_names,
    use_stream_lobs,
    use_capture_lobs,
    use_capture_old_data,
    use_handle_key_updates,
    stream_row,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'lane_ids',
    null,
    null,
    'lane_ids',
    'parameters',
    'reload',
    0,
    0,
    0,
    1,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    0,
    0,
    1,
    0,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger WHERE trigger_id = 'lane_ids'
);

INSERT INTO sym_trigger (
    trigger_id,
    source_catalog_name,
    source_schema_name,
    source_table_name,
    channel_id,
    reload_channel_id,
    sync_on_update,
    sync_on_insert,
    sync_on_delete,
    sync_on_incoming_batch,
    name_for_update_trigger,
    name_for_insert_trigger,
    name_for_delete_trigger,
    sync_on_update_condition,
    sync_on_insert_condition,
    sync_on_delete_condition,
    custom_before_update_text,
    custom_before_insert_text,
    custom_before_delete_text,
    custom_on_update_text,
    custom_on_insert_text,
    custom_on_delete_text,
    external_select,
    tx_id_expression,
    channel_expression,
    excluded_column_names,
    included_column_names,
    sync_key_names,
    use_stream_lobs,
    use_capture_lobs,
    use_capture_old_data,
    use_handle_key_updates,
    stream_row,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'listinfo',
    null,
    null,
    'listinfo',
    'parameters',
    'reload',
    1,
    1,
    1,
    1,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    0,
    0,
    1,
    0,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger WHERE trigger_id = 'listinfo'
);

INSERT INTO sym_trigger (
    trigger_id,
    source_catalog_name,
    source_schema_name,
    source_table_name,
    channel_id,
    reload_channel_id,
    sync_on_update,
    sync_on_insert,
    sync_on_delete,
    sync_on_incoming_batch,
    name_for_update_trigger,
    name_for_insert_trigger,
    name_for_delete_trigger,
    sync_on_update_condition,
    sync_on_insert_condition,
    sync_on_delete_condition,
    custom_before_update_text,
    custom_before_insert_text,
    custom_before_delete_text,
    custom_on_update_text,
    custom_on_insert_text,
    custom_on_delete_text,
    external_select,
    tx_id_expression,
    channel_expression,
    excluded_column_names,
    included_column_names,
    sync_key_names,
    use_stream_lobs,
    use_capture_lobs,
    use_capture_old_data,
    use_handle_key_updates,
    stream_row,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'modulation',
    null,
    null,
    'modulation',
    'tariffs',
    'reload',
    1,
    1,
    1,
    1,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    0,
    0,
    1,
    0,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger WHERE trigger_id = 'modulation'
);

INSERT INTO sym_trigger (
    trigger_id,
    source_catalog_name,
    source_schema_name,
    source_table_name,
    channel_id,
    reload_channel_id,
    sync_on_update,
    sync_on_insert,
    sync_on_delete,
    sync_on_incoming_batch,
    name_for_update_trigger,
    name_for_insert_trigger,
    name_for_delete_trigger,
    sync_on_update_condition,
    sync_on_insert_condition,
    sync_on_delete_condition,
    custom_before_update_text,
    custom_before_insert_text,
    custom_before_delete_text,
    custom_on_update_text,
    custom_on_insert_text,
    custom_on_delete_text,
    external_select,
    tx_id_expression,
    channel_expression,
    excluded_column_names,
    included_column_names,
    sync_key_names,
    use_stream_lobs,
    use_capture_lobs,
    use_capture_old_data,
    use_handle_key_updates,
    stream_row,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'modulationcodes',
    null,
    null,
    'modulationcodes',
    'tariffs',
    'reload',
    1,
    1,
    1,
    1,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    0,
    0,
    1,
    0,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger WHERE trigger_id = 'modulationcodes'
);

INSERT INTO sym_trigger (
    trigger_id,
    source_catalog_name,
    source_schema_name,
    source_table_name,
    channel_id,
    reload_channel_id,
    sync_on_update,
    sync_on_insert,
    sync_on_delete,
    sync_on_incoming_batch,
    name_for_update_trigger,
    name_for_insert_trigger,
    name_for_delete_trigger,
    sync_on_update_condition,
    sync_on_insert_condition,
    sync_on_delete_condition,
    custom_before_update_text,
    custom_before_insert_text,
    custom_before_delete_text,
    custom_on_update_text,
    custom_on_insert_text,
    custom_on_delete_text,
    external_select,
    tx_id_expression,
    channel_expression,
    excluded_column_names,
    included_column_names,
    sync_key_names,
    use_stream_lobs,
    use_capture_lobs,
    use_capture_old_data,
    use_handle_key_updates,
    stream_row,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'modulationinfo',
    null,
    null,
    'modulationinfo',
    'tariffs',
    'reload',
    1,
    1,
    1,
    1,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    0,
    0,
    1,
    0,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger WHERE trigger_id = 'modulationinfo'
);

INSERT INTO sym_trigger (
    trigger_id,
    source_catalog_name,
    source_schema_name,
    source_table_name,
    channel_id,
    reload_channel_id,
    sync_on_update,
    sync_on_insert,
    sync_on_delete,
    sync_on_incoming_batch,
    name_for_update_trigger,
    name_for_insert_trigger,
    name_for_delete_trigger,
    sync_on_update_condition,
    sync_on_insert_condition,
    sync_on_delete_condition,
    custom_before_update_text,
    custom_before_insert_text,
    custom_before_delete_text,
    custom_on_update_text,
    custom_on_insert_text,
    custom_on_delete_text,
    external_select,
    tx_id_expression,
    channel_expression,
    excluded_column_names,
    included_column_names,
    sync_key_names,
    use_stream_lobs,
    use_capture_lobs,
    use_capture_old_data,
    use_handle_key_updates,
    stream_row,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'mop_counters',
    null,
    null,
    'mop_counters',
    'counters',
    'reload',
    1,
    1,
    0,
    0,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    0,
    0,
    1,
    0,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger WHERE trigger_id = 'mop_counters'
);

INSERT INTO sym_trigger (
    trigger_id,
    source_catalog_name,
    source_schema_name,
    source_table_name,
    channel_id,
    reload_channel_id,
    sync_on_update,
    sync_on_insert,
    sync_on_delete,
    sync_on_incoming_batch,
    name_for_update_trigger,
    name_for_insert_trigger,
    name_for_delete_trigger,
    sync_on_update_condition,
    sync_on_insert_condition,
    sync_on_delete_condition,
    custom_before_update_text,
    custom_before_insert_text,
    custom_before_delete_text,
    custom_on_update_text,
    custom_on_insert_text,
    custom_on_delete_text,
    external_select,
    tx_id_expression,
    channel_expression,
    excluded_column_names,
    included_column_names,
    sync_key_names,
    use_stream_lobs,
    use_capture_lobs,
    use_capture_old_data,
    use_handle_key_updates,
    stream_row,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'mopobservation_counters',
    null,
    null,
    'mopobservation_counters',
    'counters',
    'reload',
    1,
    1,
    0,
    0,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    0,
    0,
    1,
    0,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger WHERE trigger_id = 'mopobservation_counters'
);

INSERT INTO sym_trigger (
    trigger_id,
    source_catalog_name,
    source_schema_name,
    source_table_name,
    channel_id,
    reload_channel_id,
    sync_on_update,
    sync_on_insert,
    sync_on_delete,
    sync_on_incoming_batch,
    name_for_update_trigger,
    name_for_insert_trigger,
    name_for_delete_trigger,
    sync_on_update_condition,
    sync_on_insert_condition,
    sync_on_delete_condition,
    custom_before_update_text,
    custom_before_insert_text,
    custom_before_delete_text,
    custom_on_update_text,
    custom_on_insert_text,
    custom_on_delete_text,
    external_select,
    tx_id_expression,
    channel_expression,
    excluded_column_names,
    included_column_names,
    sync_key_names,
    use_stream_lobs,
    use_capture_lobs,
    use_capture_old_data,
    use_handle_key_updates,
    stream_row,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'mopobservationcodes',
    null,
    null,
    'mopobservationcodes',
    'codes',
    'reload',
    1,
    1,
    1,
    1,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    0,
    0,
    1,
    0,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger WHERE trigger_id = 'mopobservationcodes'
);

INSERT INTO sym_trigger (
    trigger_id,
    source_catalog_name,
    source_schema_name,
    source_table_name,
    channel_id,
    reload_channel_id,
    sync_on_update,
    sync_on_insert,
    sync_on_delete,
    sync_on_incoming_batch,
    name_for_update_trigger,
    name_for_insert_trigger,
    name_for_delete_trigger,
    sync_on_update_condition,
    sync_on_insert_condition,
    sync_on_delete_condition,
    custom_before_update_text,
    custom_before_insert_text,
    custom_before_delete_text,
    custom_on_update_text,
    custom_on_insert_text,
    custom_on_delete_text,
    external_select,
    tx_id_expression,
    channel_expression,
    excluded_column_names,
    included_column_names,
    sync_key_names,
    use_stream_lobs,
    use_capture_lobs,
    use_capture_old_data,
    use_handle_key_updates,
    stream_row,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'moptypes',
    null,
    null,
    'moptypes',
    'codes',
    'reload',
    1,
    1,
    1,
    1,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    0,
    0,
    1,
    0,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger WHERE trigger_id = 'moptypes'
);

INSERT INTO sym_trigger (
    trigger_id,
    source_catalog_name,
    source_schema_name,
    source_table_name,
    channel_id,
    reload_channel_id,
    sync_on_update,
    sync_on_insert,
    sync_on_delete,
    sync_on_incoming_batch,
    name_for_update_trigger,
    name_for_insert_trigger,
    name_for_delete_trigger,
    sync_on_update_condition,
    sync_on_insert_condition,
    sync_on_delete_condition,
    custom_before_update_text,
    custom_before_insert_text,
    custom_before_delete_text,
    custom_on_update_text,
    custom_on_insert_text,
    custom_on_delete_text,
    external_select,
    tx_id_expression,
    channel_expression,
    excluded_column_names,
    included_column_names,
    sync_key_names,
    use_stream_lobs,
    use_capture_lobs,
    use_capture_old_data,
    use_handle_key_updates,
    stream_row,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'obe_cardme',
    null,
    null,
    'obe_cardme',
    'obe',
    'reload',
    1,
    1,
    1,
    1,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    0,
    0,
    1,
    0,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger WHERE trigger_id = 'obe_cardme'
);

INSERT INTO sym_trigger (
    trigger_id,
    source_catalog_name,
    source_schema_name,
    source_table_name,
    channel_id,
    reload_channel_id,
    sync_on_update,
    sync_on_insert,
    sync_on_delete,
    sync_on_incoming_batch,
    name_for_update_trigger,
    name_for_insert_trigger,
    name_for_delete_trigger,
    sync_on_update_condition,
    sync_on_insert_condition,
    sync_on_delete_condition,
    custom_before_update_text,
    custom_before_insert_text,
    custom_before_delete_text,
    custom_on_update_text,
    custom_on_insert_text,
    custom_on_delete_text,
    external_select,
    tx_id_expression,
    channel_expression,
    excluded_column_names,
    included_column_names,
    sync_key_names,
    use_stream_lobs,
    use_capture_lobs,
    use_capture_old_data,
    use_handle_key_updates,
    stream_row,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'obe_issuers',
    null,
    null,
    'obe_issuers',
    'obe',
    'reload',
    1,
    1,
    1,
    1,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    0,
    0,
    1,
    0,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger WHERE trigger_id = 'obe_issuers'
);

INSERT INTO sym_trigger (
    trigger_id,
    source_catalog_name,
    source_schema_name,
    source_table_name,
    channel_id,
    reload_channel_id,
    sync_on_update,
    sync_on_insert,
    sync_on_delete,
    sync_on_incoming_batch,
    name_for_update_trigger,
    name_for_insert_trigger,
    name_for_delete_trigger,
    sync_on_update_condition,
    sync_on_insert_condition,
    sync_on_delete_condition,
    custom_before_update_text,
    custom_before_insert_text,
    custom_before_delete_text,
    custom_on_update_text,
    custom_on_insert_text,
    custom_on_delete_text,
    external_select,
    tx_id_expression,
    channel_expression,
    excluded_column_names,
    included_column_names,
    sync_key_names,
    use_stream_lobs,
    use_capture_lobs,
    use_capture_old_data,
    use_handle_key_updates,
    stream_row,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'obe_models',
    null,
    null,
    'obe_models',
    'obe',
    'reload',
    1,
    1,
    1,
    1,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    0,
    0,
    1,
    0,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger WHERE trigger_id = 'obe_models'
);

INSERT INTO sym_trigger (
    trigger_id,
    source_catalog_name,
    source_schema_name,
    source_table_name,
    channel_id,
    reload_channel_id,
    sync_on_update,
    sync_on_insert,
    sync_on_delete,
    sync_on_incoming_batch,
    name_for_update_trigger,
    name_for_insert_trigger,
    name_for_delete_trigger,
    sync_on_update_condition,
    sync_on_insert_condition,
    sync_on_delete_condition,
    custom_before_update_text,
    custom_before_insert_text,
    custom_before_delete_text,
    custom_on_update_text,
    custom_on_insert_text,
    custom_on_delete_text,
    external_select,
    tx_id_expression,
    channel_expression,
    excluded_column_names,
    included_column_names,
    sync_key_names,
    use_stream_lobs,
    use_capture_lobs,
    use_capture_old_data,
    use_handle_key_updates,
    stream_row,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'obu_data',
    null,
    null,
    'obu_data',
    'transactions',
    'reload',
    1,
    1,
    0,
    0,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    0,
    0,
    1,
    0,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger WHERE trigger_id = 'obu_data'
);

INSERT INTO sym_trigger (
    trigger_id,
    source_catalog_name,
    source_schema_name,
    source_table_name,
    channel_id,
    reload_channel_id,
    sync_on_update,
    sync_on_insert,
    sync_on_delete,
    sync_on_incoming_batch,
    name_for_update_trigger,
    name_for_insert_trigger,
    name_for_delete_trigger,
    sync_on_update_condition,
    sync_on_insert_condition,
    sync_on_delete_condition,
    custom_before_update_text,
    custom_before_insert_text,
    custom_before_delete_text,
    custom_on_update_text,
    custom_on_insert_text,
    custom_on_delete_text,
    external_select,
    tx_id_expression,
    channel_expression,
    excluded_column_names,
    included_column_names,
    sync_key_names,
    use_stream_lobs,
    use_capture_lobs,
    use_capture_old_data,
    use_handle_key_updates,
    stream_row,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'operation_counters',
    null,
    null,
    'operation_counters',
    'counters',
    'reload',
    1,
    1,
    0,
    0,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    0,
    0,
    1,
    0,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger WHERE trigger_id = 'operation_counters'
);

INSERT INTO sym_trigger (
    trigger_id,
    source_catalog_name,
    source_schema_name,
    source_table_name,
    channel_id,
    reload_channel_id,
    sync_on_update,
    sync_on_insert,
    sync_on_delete,
    sync_on_incoming_batch,
    name_for_update_trigger,
    name_for_insert_trigger,
    name_for_delete_trigger,
    sync_on_update_condition,
    sync_on_insert_condition,
    sync_on_delete_condition,
    custom_before_update_text,
    custom_before_insert_text,
    custom_before_delete_text,
    custom_on_update_text,
    custom_on_insert_text,
    custom_on_delete_text,
    external_select,
    tx_id_expression,
    channel_expression,
    excluded_column_names,
    included_column_names,
    sync_key_names,
    use_stream_lobs,
    use_capture_lobs,
    use_capture_old_data,
    use_handle_key_updates,
    stream_row,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'operationcodes',
    null,
    null,
    'operationcodes',
    'codes',
    'reload',
    1,
    1,
    1,
    1,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    0,
    0,
    1,
    0,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger WHERE trigger_id = 'operationcodes'
);

INSERT INTO sym_trigger (
    trigger_id,
    source_catalog_name,
    source_schema_name,
    source_table_name,
    channel_id,
    reload_channel_id,
    sync_on_update,
    sync_on_insert,
    sync_on_delete,
    sync_on_incoming_batch,
    name_for_update_trigger,
    name_for_insert_trigger,
    name_for_delete_trigger,
    sync_on_update_condition,
    sync_on_insert_condition,
    sync_on_delete_condition,
    custom_before_update_text,
    custom_before_insert_text,
    custom_before_delete_text,
    custom_on_update_text,
    custom_on_insert_text,
    custom_on_delete_text,
    external_select,
    tx_id_expression,
    channel_expression,
    excluded_column_names,
    included_column_names,
    sync_key_names,
    use_stream_lobs,
    use_capture_lobs,
    use_capture_old_data,
    use_handle_key_updates,
    stream_row,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'parameterinfo',
    null,
    null,
    'parameterinfo',
    'parameters',
    'reload',
    1,
    1,
    1,
    1,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    0,
    0,
    1,
    0,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger WHERE trigger_id = 'parameterinfo'
);

INSERT INTO sym_trigger (
    trigger_id,
    source_catalog_name,
    source_schema_name,
    source_table_name,
    channel_id,
    reload_channel_id,
    sync_on_update,
    sync_on_insert,
    sync_on_delete,
    sync_on_incoming_batch,
    name_for_update_trigger,
    name_for_insert_trigger,
    name_for_delete_trigger,
    sync_on_update_condition,
    sync_on_insert_condition,
    sync_on_delete_condition,
    custom_before_update_text,
    custom_before_insert_text,
    custom_before_delete_text,
    custom_on_update_text,
    custom_on_insert_text,
    custom_on_delete_text,
    external_select,
    tx_id_expression,
    channel_expression,
    excluded_column_names,
    included_column_names,
    sync_key_names,
    use_stream_lobs,
    use_capture_lobs,
    use_capture_old_data,
    use_handle_key_updates,
    stream_row,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'parameters',
    null,
    null,
    'parameters',
    'parameters',
    'reload',
    1,
    1,
    1,
    1,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    0,
    0,
    1,
    0,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger WHERE trigger_id = 'parameters'
);

INSERT INTO sym_trigger (
    trigger_id,
    source_catalog_name,
    source_schema_name,
    source_table_name,
    channel_id,
    reload_channel_id,
    sync_on_update,
    sync_on_insert,
    sync_on_delete,
    sync_on_incoming_batch,
    name_for_update_trigger,
    name_for_insert_trigger,
    name_for_delete_trigger,
    sync_on_update_condition,
    sync_on_insert_condition,
    sync_on_delete_condition,
    custom_before_update_text,
    custom_before_insert_text,
    custom_before_delete_text,
    custom_on_update_text,
    custom_on_insert_text,
    custom_on_delete_text,
    external_select,
    tx_id_expression,
    channel_expression,
    excluded_column_names,
    included_column_names,
    sync_key_names,
    use_stream_lobs,
    use_capture_lobs,
    use_capture_old_data,
    use_handle_key_updates,
    stream_row,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'passageobservation_counters',
    null,
    null,
    'passageobservation_counters',
    'counters',
    'reload',
    1,
    1,
    0,
    0,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    0,
    0,
    1,
    0,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger WHERE trigger_id = 'passageobservation_counters'
);

INSERT INTO sym_trigger (
    trigger_id,
    source_catalog_name,
    source_schema_name,
    source_table_name,
    channel_id,
    reload_channel_id,
    sync_on_update,
    sync_on_insert,
    sync_on_delete,
    sync_on_incoming_batch,
    name_for_update_trigger,
    name_for_insert_trigger,
    name_for_delete_trigger,
    sync_on_update_condition,
    sync_on_insert_condition,
    sync_on_delete_condition,
    custom_before_update_text,
    custom_before_insert_text,
    custom_before_delete_text,
    custom_on_update_text,
    custom_on_insert_text,
    custom_on_delete_text,
    external_select,
    tx_id_expression,
    channel_expression,
    excluded_column_names,
    included_column_names,
    sync_key_names,
    use_stream_lobs,
    use_capture_lobs,
    use_capture_old_data,
    use_handle_key_updates,
    stream_row,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'passageobservationcodes',
    null,
    null,
    'passageobservationcodes',
    'codes',
    'reload',
    1,
    1,
    1,
    1,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    0,
    0,
    1,
    0,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger WHERE trigger_id = 'passageobservationcodes'
);

INSERT INTO sym_trigger (
    trigger_id,
    source_catalog_name,
    source_schema_name,
    source_table_name,
    channel_id,
    reload_channel_id,
    sync_on_update,
    sync_on_insert,
    sync_on_delete,
    sync_on_incoming_batch,
    name_for_update_trigger,
    name_for_insert_trigger,
    name_for_delete_trigger,
    sync_on_update_condition,
    sync_on_insert_condition,
    sync_on_delete_condition,
    custom_before_update_text,
    custom_before_insert_text,
    custom_before_delete_text,
    custom_on_update_text,
    custom_on_insert_text,
    custom_on_delete_text,
    external_select,
    tx_id_expression,
    channel_expression,
    excluded_column_names,
    included_column_names,
    sync_key_names,
    use_stream_lobs,
    use_capture_lobs,
    use_capture_old_data,
    use_handle_key_updates,
    stream_row,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'productinfo',
    null,
    null,
    'productinfo',
    'codes',
    'reload',
    1,
    1,
    1,
    1,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    0,
    0,
    1,
    0,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger WHERE trigger_id = 'productinfo'
);

INSERT INTO sym_trigger (
    trigger_id,
    source_catalog_name,
    source_schema_name,
    source_table_name,
    channel_id,
    reload_channel_id,
    sync_on_update,
    sync_on_insert,
    sync_on_delete,
    sync_on_incoming_batch,
    name_for_update_trigger,
    name_for_insert_trigger,
    name_for_delete_trigger,
    sync_on_update_condition,
    sync_on_insert_condition,
    sync_on_delete_condition,
    custom_before_update_text,
    custom_before_insert_text,
    custom_before_delete_text,
    custom_on_update_text,
    custom_on_insert_text,
    custom_on_delete_text,
    external_select,
    tx_id_expression,
    channel_expression,
    excluded_column_names,
    included_column_names,
    sync_key_names,
    use_stream_lobs,
    use_capture_lobs,
    use_capture_old_data,
    use_handle_key_updates,
    stream_row,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'receipt_params',
    null,
    null,
    'receipt_params',
    'parameters',
    'reload',
    1,
    1,
    1,
    1,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    0,
    0,
    1,
    0,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger WHERE trigger_id = 'receipt_params'
);

INSERT INTO sym_trigger (
    trigger_id,
    source_catalog_name,
    source_schema_name,
    source_table_name,
    channel_id,
    reload_channel_id,
    sync_on_update,
    sync_on_insert,
    sync_on_delete,
    sync_on_incoming_batch,
    name_for_update_trigger,
    name_for_insert_trigger,
    name_for_delete_trigger,
    sync_on_update_condition,
    sync_on_insert_condition,
    sync_on_delete_condition,
    custom_before_update_text,
    custom_before_insert_text,
    custom_before_delete_text,
    custom_on_update_text,
    custom_on_insert_text,
    custom_on_delete_text,
    external_select,
    tx_id_expression,
    channel_expression,
    excluded_column_names,
    included_column_names,
    sync_key_names,
    use_stream_lobs,
    use_capture_lobs,
    use_capture_old_data,
    use_handle_key_updates,
    stream_row,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'removedvehicles',
    null,
    null,
    'removedvehicles',
    'vehicles',
    'reload',
    1,
    1,
    0,
    0,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    0,
    0,
    1,
    0,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger WHERE trigger_id = 'removedvehicles'
);

INSERT INTO sym_trigger (
    trigger_id,
    source_catalog_name,
    source_schema_name,
    source_table_name,
    channel_id,
    reload_channel_id,
    sync_on_update,
    sync_on_insert,
    sync_on_delete,
    sync_on_incoming_batch,
    name_for_update_trigger,
    name_for_insert_trigger,
    name_for_delete_trigger,
    sync_on_update_condition,
    sync_on_insert_condition,
    sync_on_delete_condition,
    custom_before_update_text,
    custom_before_insert_text,
    custom_before_delete_text,
    custom_on_update_text,
    custom_on_insert_text,
    custom_on_delete_text,
    external_select,
    tx_id_expression,
    channel_expression,
    excluded_column_names,
    included_column_names,
    sync_key_names,
    use_stream_lobs,
    use_capture_lobs,
    use_capture_old_data,
    use_handle_key_updates,
    stream_row,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'roaming_subscribers',
    null,
    null,
    'roaming_subscribers',
    'roaming_lists',
    'reload',
    1,
    1,
    1,
    0,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    0,
    0,
    1,
    0,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger WHERE trigger_id = 'roaming_subscribers'
);

INSERT INTO sym_trigger (
    trigger_id,
    source_catalog_name,
    source_schema_name,
    source_table_name,
    channel_id,
    reload_channel_id,
    sync_on_update,
    sync_on_insert,
    sync_on_delete,
    sync_on_incoming_batch,
    name_for_update_trigger,
    name_for_insert_trigger,
    name_for_delete_trigger,
    sync_on_update_condition,
    sync_on_insert_condition,
    sync_on_delete_condition,
    custom_before_update_text,
    custom_before_insert_text,
    custom_before_delete_text,
    custom_on_update_text,
    custom_on_insert_text,
    custom_on_delete_text,
    external_select,
    tx_id_expression,
    channel_expression,
    excluded_column_names,
    included_column_names,
    sync_key_names,
    use_stream_lobs,
    use_capture_lobs,
    use_capture_old_data,
    use_handle_key_updates,
    stream_row,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'roaming_transactions',
    null,
    null,
    'roaming_transactions',
    'roaming_trans',
    'reload',
    1,
    1,
    0,
    0,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    0,
    0,
    1,
    0,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger WHERE trigger_id = 'roaming_transactions'
);

INSERT INTO sym_trigger (
    trigger_id,
    source_catalog_name,
    source_schema_name,
    source_table_name,
    channel_id,
    reload_channel_id,
    sync_on_update,
    sync_on_insert,
    sync_on_delete,
    sync_on_incoming_batch,
    name_for_update_trigger,
    name_for_insert_trigger,
    name_for_delete_trigger,
    sync_on_update_condition,
    sync_on_insert_condition,
    sync_on_delete_condition,
    custom_before_update_text,
    custom_before_insert_text,
    custom_before_delete_text,
    custom_on_update_text,
    custom_on_insert_text,
    custom_on_delete_text,
    external_select,
    tx_id_expression,
    channel_expression,
    excluded_column_names,
    included_column_names,
    sync_key_names,
    use_stream_lobs,
    use_capture_lobs,
    use_capture_old_data,
    use_handle_key_updates,
    stream_row,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'roaming_versions',
    null,
    null,
    'roaming_versions',
    'roaming_lists',
    'reload',
    1,
    1,
    1,
    0,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    0,
    0,
    1,
    0,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger WHERE trigger_id = 'roaming_versions'
);

INSERT INTO sym_trigger (
    trigger_id,
    source_catalog_name,
    source_schema_name,
    source_table_name,
    channel_id,
    reload_channel_id,
    sync_on_update,
    sync_on_insert,
    sync_on_delete,
    sync_on_incoming_batch,
    name_for_update_trigger,
    name_for_insert_trigger,
    name_for_delete_trigger,
    sync_on_update_condition,
    sync_on_insert_condition,
    sync_on_delete_condition,
    custom_before_update_text,
    custom_before_insert_text,
    custom_before_delete_text,
    custom_on_update_text,
    custom_on_insert_text,
    custom_on_delete_text,
    external_select,
    tx_id_expression,
    channel_expression,
    excluded_column_names,
    included_column_names,
    sync_key_names,
    use_stream_lobs,
    use_capture_lobs,
    use_capture_old_data,
    use_handle_key_updates,
    stream_row,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'rutoll_costs',
    null,
    null,
    'rutoll_costs',
    'tariffs',
    'reload',
    1,
    1,
    1,
    0,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    0,
    0,
    1,
    0,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger WHERE trigger_id = 'rutoll_costs'
);

INSERT INTO sym_trigger (
    trigger_id,
    source_catalog_name,
    source_schema_name,
    source_table_name,
    channel_id,
    reload_channel_id,
    sync_on_update,
    sync_on_insert,
    sync_on_delete,
    sync_on_incoming_batch,
    name_for_update_trigger,
    name_for_insert_trigger,
    name_for_delete_trigger,
    sync_on_update_condition,
    sync_on_insert_condition,
    sync_on_delete_condition,
    custom_before_update_text,
    custom_before_insert_text,
    custom_before_delete_text,
    custom_on_update_text,
    custom_on_insert_text,
    custom_on_delete_text,
    external_select,
    tx_id_expression,
    channel_expression,
    excluded_column_names,
    included_column_names,
    sync_key_names,
    use_stream_lobs,
    use_capture_lobs,
    use_capture_old_data,
    use_handle_key_updates,
    stream_row,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'rutoll_versions',
    null,
    null,
    'rutoll_versions',
    'tariffs',
    'reload',
    1,
    1,
    1,
    0,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    0,
    0,
    1,
    0,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger WHERE trigger_id = 'rutoll_versions'
);

INSERT INTO sym_trigger (
    trigger_id,
    source_catalog_name,
    source_schema_name,
    source_table_name,
    channel_id,
    reload_channel_id,
    sync_on_update,
    sync_on_insert,
    sync_on_delete,
    sync_on_incoming_batch,
    name_for_update_trigger,
    name_for_insert_trigger,
    name_for_delete_trigger,
    sync_on_update_condition,
    sync_on_insert_condition,
    sync_on_delete_condition,
    custom_before_update_text,
    custom_before_insert_text,
    custom_before_delete_text,
    custom_on_update_text,
    custom_on_insert_text,
    custom_on_delete_text,
    external_select,
    tx_id_expression,
    channel_expression,
    excluded_column_names,
    included_column_names,
    sync_key_names,
    use_stream_lobs,
    use_capture_lobs,
    use_capture_old_data,
    use_handle_key_updates,
    stream_row,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'slips',
    null,
    null,
    'slips',
    'reports',
    'reload',
    1,
    1,
    0,
    0,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    0,
    0,
    1,
    0,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger WHERE trigger_id = 'slips'
);

INSERT INTO sym_trigger (
    trigger_id,
    source_catalog_name,
    source_schema_name,
    source_table_name,
    channel_id,
    reload_channel_id,
    sync_on_update,
    sync_on_insert,
    sync_on_delete,
    sync_on_incoming_batch,
    name_for_update_trigger,
    name_for_insert_trigger,
    name_for_delete_trigger,
    sync_on_update_condition,
    sync_on_insert_condition,
    sync_on_delete_condition,
    custom_before_update_text,
    custom_before_insert_text,
    custom_before_delete_text,
    custom_on_update_text,
    custom_on_insert_text,
    custom_on_delete_text,
    external_select,
    tx_id_expression,
    channel_expression,
    excluded_column_names,
    included_column_names,
    sync_key_names,
    use_stream_lobs,
    use_capture_lobs,
    use_capture_old_data,
    use_handle_key_updates,
    stream_row,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'staff',
    null,
    null,
    'staff',
    'staff',
    'reload',
    1,
    1,
    1,
    1,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    0,
    0,
    1,
    0,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger WHERE trigger_id = 'staff'
);

INSERT INTO sym_trigger (
    trigger_id,
    source_catalog_name,
    source_schema_name,
    source_table_name,
    channel_id,
    reload_channel_id,
    sync_on_update,
    sync_on_insert,
    sync_on_delete,
    sync_on_incoming_batch,
    name_for_update_trigger,
    name_for_insert_trigger,
    name_for_delete_trigger,
    sync_on_update_condition,
    sync_on_insert_condition,
    sync_on_delete_condition,
    custom_before_update_text,
    custom_before_insert_text,
    custom_before_delete_text,
    custom_on_update_text,
    custom_on_insert_text,
    custom_on_delete_text,
    external_select,
    tx_id_expression,
    channel_expression,
    excluded_column_names,
    included_column_names,
    sync_key_names,
    use_stream_lobs,
    use_capture_lobs,
    use_capture_old_data,
    use_handle_key_updates,
    stream_row,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'staff_card',
    null,
    null,
    'staff_card',
    'staff',
    'reload',
    1,
    1,
    1,
    1,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    0,
    0,
    1,
    0,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger WHERE trigger_id = 'staff_card'
);

INSERT INTO sym_trigger (
    trigger_id,
    source_catalog_name,
    source_schema_name,
    source_table_name,
    channel_id,
    reload_channel_id,
    sync_on_update,
    sync_on_insert,
    sync_on_delete,
    sync_on_incoming_batch,
    name_for_update_trigger,
    name_for_insert_trigger,
    name_for_delete_trigger,
    sync_on_update_condition,
    sync_on_insert_condition,
    sync_on_delete_condition,
    custom_before_update_text,
    custom_before_insert_text,
    custom_before_delete_text,
    custom_on_update_text,
    custom_on_insert_text,
    custom_on_delete_text,
    external_select,
    tx_id_expression,
    channel_expression,
    excluded_column_names,
    included_column_names,
    sync_key_names,
    use_stream_lobs,
    use_capture_lobs,
    use_capture_old_data,
    use_handle_key_updates,
    stream_row,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'staffinfo',
    null,
    null,
    'staffinfo',
    'staff',
    'reload',
    0,
    0,
    0,
    1,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    0,
    0,
    1,
    0,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger WHERE trigger_id = 'staffinfo'
);

INSERT INTO sym_trigger (
    trigger_id,
    source_catalog_name,
    source_schema_name,
    source_table_name,
    channel_id,
    reload_channel_id,
    sync_on_update,
    sync_on_insert,
    sync_on_delete,
    sync_on_incoming_batch,
    name_for_update_trigger,
    name_for_insert_trigger,
    name_for_delete_trigger,
    sync_on_update_condition,
    sync_on_insert_condition,
    sync_on_delete_condition,
    custom_before_update_text,
    custom_before_insert_text,
    custom_before_delete_text,
    custom_on_update_text,
    custom_on_insert_text,
    custom_on_delete_text,
    external_select,
    tx_id_expression,
    channel_expression,
    excluded_column_names,
    included_column_names,
    sync_key_names,
    use_stream_lobs,
    use_capture_lobs,
    use_capture_old_data,
    use_handle_key_updates,
    stream_row,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'subscribers',
    null,
    null,
    'subscribers',
    'titles',
    'reload',
    1,
    1,
    1,
    0,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    0,
    0,
    1,
    0,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger WHERE trigger_id = 'subscribers'
);

INSERT INTO sym_trigger (
    trigger_id,
    source_catalog_name,
    source_schema_name,
    source_table_name,
    channel_id,
    reload_channel_id,
    sync_on_update,
    sync_on_insert,
    sync_on_delete,
    sync_on_incoming_batch,
    name_for_update_trigger,
    name_for_insert_trigger,
    name_for_delete_trigger,
    sync_on_update_condition,
    sync_on_insert_condition,
    sync_on_delete_condition,
    custom_before_update_text,
    custom_before_insert_text,
    custom_before_delete_text,
    custom_on_update_text,
    custom_on_insert_text,
    custom_on_delete_text,
    external_select,
    tx_id_expression,
    channel_expression,
    excluded_column_names,
    included_column_names,
    sync_key_names,
    use_stream_lobs,
    use_capture_lobs,
    use_capture_old_data,
    use_handle_key_updates,
    stream_row,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'subscribers_ex',
    null,
    null,
    'subscribers_ex',
    'titles',
    'reload',
    1,
    1,
    1,
    0,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    0,
    0,
    1,
    0,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger WHERE trigger_id = 'subscribers_ex'
);

INSERT INTO sym_trigger (
    trigger_id,
    source_catalog_name,
    source_schema_name,
    source_table_name,
    channel_id,
    reload_channel_id,
    sync_on_update,
    sync_on_insert,
    sync_on_delete,
    sync_on_incoming_batch,
    name_for_update_trigger,
    name_for_insert_trigger,
    name_for_delete_trigger,
    sync_on_update_condition,
    sync_on_insert_condition,
    sync_on_delete_condition,
    custom_before_update_text,
    custom_before_insert_text,
    custom_before_delete_text,
    custom_on_update_text,
    custom_on_insert_text,
    custom_on_delete_text,
    external_select,
    tx_id_expression,
    channel_expression,
    excluded_column_names,
    included_column_names,
    sync_key_names,
    use_stream_lobs,
    use_capture_lobs,
    use_capture_old_data,
    use_handle_key_updates,
    stream_row,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'transactions',
    null,
    null,
    'transactions',
    'transactions',
    'reload',
    1,
    1,
    0,
    0,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    0,
    0,
    1,
    0,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger WHERE trigger_id = 'transactions'
);

INSERT INTO sym_trigger (
    trigger_id,
    source_catalog_name,
    source_schema_name,
    source_table_name,
    channel_id,
    reload_channel_id,
    sync_on_update,
    sync_on_insert,
    sync_on_delete,
    sync_on_incoming_batch,
    name_for_update_trigger,
    name_for_insert_trigger,
    name_for_delete_trigger,
    sync_on_update_condition,
    sync_on_insert_condition,
    sync_on_delete_condition,
    custom_before_update_text,
    custom_before_insert_text,
    custom_before_delete_text,
    custom_on_update_text,
    custom_on_insert_text,
    custom_on_delete_text,
    external_select,
    tx_id_expression,
    channel_expression,
    excluded_column_names,
    included_column_names,
    sync_key_names,
    use_stream_lobs,
    use_capture_lobs,
    use_capture_old_data,
    use_handle_key_updates,
    stream_row,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'transactions_ex',
    null,
    null,
    'transactions_ex',
    'reports',
    'reload',
    1,
    1,
    0,
    0,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    0,
    0,
    1,
    0,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger WHERE trigger_id = 'transactions_ex'
);

INSERT INTO sym_trigger (
    trigger_id,
    source_catalog_name,
    source_schema_name,
    source_table_name,
    channel_id,
    reload_channel_id,
    sync_on_update,
    sync_on_insert,
    sync_on_delete,
    sync_on_incoming_batch,
    name_for_update_trigger,
    name_for_insert_trigger,
    name_for_delete_trigger,
    sync_on_update_condition,
    sync_on_insert_condition,
    sync_on_delete_condition,
    custom_before_update_text,
    custom_before_insert_text,
    custom_before_delete_text,
    custom_on_update_text,
    custom_on_insert_text,
    custom_on_delete_text,
    external_select,
    tx_id_expression,
    channel_expression,
    excluded_column_names,
    included_column_names,
    sync_key_names,
    use_stream_lobs,
    use_capture_lobs,
    use_capture_old_data,
    use_handle_key_updates,
    stream_row,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'travel_times',
    null,
    null,
    'travel_times',
    'journeys',
    'reload',
    1,
    1,
    1,
    1,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    0,
    0,
    1,
    0,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger WHERE trigger_id = 'travel_times'
);

INSERT INTO sym_trigger (
    trigger_id,
    source_catalog_name,
    source_schema_name,
    source_table_name,
    channel_id,
    reload_channel_id,
    sync_on_update,
    sync_on_insert,
    sync_on_delete,
    sync_on_incoming_batch,
    name_for_update_trigger,
    name_for_insert_trigger,
    name_for_delete_trigger,
    sync_on_update_condition,
    sync_on_insert_condition,
    sync_on_delete_condition,
    custom_before_update_text,
    custom_before_insert_text,
    custom_before_delete_text,
    custom_on_update_text,
    custom_on_insert_text,
    custom_on_delete_text,
    external_select,
    tx_id_expression,
    channel_expression,
    excluded_column_names,
    included_column_names,
    sync_key_names,
    use_stream_lobs,
    use_capture_lobs,
    use_capture_old_data,
    use_handle_key_updates,
    stream_row,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'turn_report',
    null,
    null,
    'turn_report',
    'reports',
    'reload',
    1,
    1,
    0,
    0,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    0,
    0,
    1,
    0,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger WHERE trigger_id = 'turn_report'
);

INSERT INTO sym_trigger (
    trigger_id,
    source_catalog_name,
    source_schema_name,
    source_table_name,
    channel_id,
    reload_channel_id,
    sync_on_update,
    sync_on_insert,
    sync_on_delete,
    sync_on_incoming_batch,
    name_for_update_trigger,
    name_for_insert_trigger,
    name_for_delete_trigger,
    sync_on_update_condition,
    sync_on_insert_condition,
    sync_on_delete_condition,
    custom_before_update_text,
    custom_before_insert_text,
    custom_before_delete_text,
    custom_on_update_text,
    custom_on_insert_text,
    custom_on_delete_text,
    external_select,
    tx_id_expression,
    channel_expression,
    excluded_column_names,
    included_column_names,
    sync_key_names,
    use_stream_lobs,
    use_capture_lobs,
    use_capture_old_data,
    use_handle_key_updates,
    stream_row,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'turn_report_ex',
    null,
    null,
    'turn_report_ex',
    'reports',
    'reload',
    1,
    1,
    0,
    0,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    0,
    0,
    1,
    0,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger WHERE trigger_id = 'turn_report_ex'
);

INSERT INTO sym_trigger (
    trigger_id,
    source_catalog_name,
    source_schema_name,
    source_table_name,
    channel_id,
    reload_channel_id,
    sync_on_update,
    sync_on_insert,
    sync_on_delete,
    sync_on_incoming_batch,
    name_for_update_trigger,
    name_for_insert_trigger,
    name_for_delete_trigger,
    sync_on_update_condition,
    sync_on_insert_condition,
    sync_on_delete_condition,
    custom_before_update_text,
    custom_before_insert_text,
    custom_before_delete_text,
    custom_on_update_text,
    custom_on_insert_text,
    custom_on_delete_text,
    external_select,
    tx_id_expression,
    channel_expression,
    excluded_column_names,
    included_column_names,
    sync_key_names,
    use_stream_lobs,
    use_capture_lobs,
    use_capture_old_data,
    use_handle_key_updates,
    stream_row,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'turns',
    null,
    null,
    'turns',
    'reports',
    'reload',
    1,
    1,
    0,
    0,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    0,
    0,
    1,
    0,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger WHERE trigger_id = 'turns'
);

INSERT INTO sym_trigger (
    trigger_id,
    source_catalog_name,
    source_schema_name,
    source_table_name,
    channel_id,
    reload_channel_id,
    sync_on_update,
    sync_on_insert,
    sync_on_delete,
    sync_on_incoming_batch,
    name_for_update_trigger,
    name_for_insert_trigger,
    name_for_delete_trigger,
    sync_on_update_condition,
    sync_on_insert_condition,
    sync_on_delete_condition,
    custom_before_update_text,
    custom_before_insert_text,
    custom_before_delete_text,
    custom_on_update_text,
    custom_on_insert_text,
    custom_on_delete_text,
    external_select,
    tx_id_expression,
    channel_expression,
    excluded_column_names,
    included_column_names,
    sync_key_names,
    use_stream_lobs,
    use_capture_lobs,
    use_capture_old_data,
    use_handle_key_updates,
    stream_row,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'photos',
    null,
    null,
    'photos',
    'photos',
    'reload',
    1,
    1,
    0,
    0,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    1,
    1,
    0,
    0,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger WHERE trigger_id = 'photos'
);

INSERT INTO sym_trigger (
    trigger_id,
    source_catalog_name,
    source_schema_name,
    source_table_name,
    channel_id,
    reload_channel_id,
    sync_on_update,
    sync_on_insert,
    sync_on_delete,
    sync_on_incoming_batch,
    name_for_update_trigger,
    name_for_insert_trigger,
    name_for_delete_trigger,
    sync_on_update_condition,
    sync_on_insert_condition,
    sync_on_delete_condition,
    custom_before_update_text,
    custom_before_insert_text,
    custom_before_delete_text,
    custom_on_update_text,
    custom_on_insert_text,
    custom_on_delete_text,
    external_select,
    tx_id_expression,
    channel_expression,
    excluded_column_names,
    included_column_names,
    sync_key_names,
    use_stream_lobs,
    use_capture_lobs,
    use_capture_old_data,
    use_handle_key_updates,
    stream_row,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'subscribers_generic',
    null,
    null,
    'subscribers_generic',
    'titles',
    'reload',
    1,
    1,
    1,
    0,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    0,
    0,
    1,
    0,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger WHERE trigger_id = 'subscribers_generic'
);

INSERT INTO sym_trigger (
    trigger_id,
    source_catalog_name,
    source_schema_name,
    source_table_name,
    channel_id,
    reload_channel_id,
    sync_on_update,
    sync_on_insert,
    sync_on_delete,
    sync_on_incoming_batch,
    name_for_update_trigger,
    name_for_insert_trigger,
    name_for_delete_trigger,
    sync_on_update_condition,
    sync_on_insert_condition,
    sync_on_delete_condition,
    custom_before_update_text,
    custom_before_insert_text,
    custom_before_delete_text,
    custom_on_update_text,
    custom_on_insert_text,
    custom_on_delete_text,
    external_select,
    tx_id_expression,
    channel_expression,
    excluded_column_names,
    included_column_names,
    sync_key_names,
    use_stream_lobs,
    use_capture_lobs,
    use_capture_old_data,
    use_handle_key_updates,
    stream_row,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'transaction_items',
    null,
    null,
    'transaction_items',
    'transactions',
    'reload',
    1,
    1,
    0,
    0,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    null,
    0,
    0,
    1,
    0,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger WHERE trigger_id = 'transaction_items'
);

INSERT INTO sym_trigger_router (
    trigger_id,
    router_id,
    enabled,
    initial_load_order,
    initial_load_select,
    initial_load_delete_stmt,
    ping_back_enabled,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'alarms',
    '1_2_identity',
    1,
    300,
    null,
    null,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger_router WHERE trigger_id = 'alarms' AND router_id = '1_2_identity'
);

INSERT INTO sym_trigger_router (
    trigger_id,
    router_id,
    enabled,
    initial_load_order,
    initial_load_select,
    initial_load_delete_stmt,
    ping_back_enabled,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'blacklisted_plates',
    '2_1_identity',
    1,
    225,
    null,
    null,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger_router WHERE trigger_id = 'blacklisted_plates' AND router_id = '2_1_identity'
);

INSERT INTO sym_trigger_router (
    trigger_id,
    router_id,
    enabled,
    initial_load_order,
    initial_load_select,
    initial_load_delete_stmt,
    ping_back_enabled,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'class_counters',
    '1_2_identity',
    1,
    300,
    null,
    null,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger_router WHERE trigger_id = 'class_counters' AND router_id = '1_2_identity'
);

INSERT INTO sym_trigger_router (
    trigger_id,
    router_id,
    enabled,
    initial_load_order,
    initial_load_select,
    initial_load_delete_stmt,
    ping_back_enabled,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'documentinfo',
    '2_1_identity',
    1,
    210,
    null,
    null,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger_router WHERE trigger_id = 'documentinfo' AND router_id = '2_1_identity'
);

INSERT INTO sym_trigger_router (
    trigger_id,
    router_id,
    enabled,
    initial_load_order,
    initial_load_select,
    initial_load_delete_stmt,
    ping_back_enabled,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'emergency_passages',
    '1_2_identity',
    1,
    190,
    null,
    null,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger_router WHERE trigger_id = 'emergency_passages' AND router_id = '1_2_identity'
);

INSERT INTO sym_trigger_router (
    trigger_id,
    router_id,
    enabled,
    initial_load_order,
    initial_load_select,
    initial_load_delete_stmt,
    ping_back_enabled,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'emergency_types',
    '2_1_identity',
    1,
    500,
    null,
    null,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger_router WHERE trigger_id = 'emergency_types' AND router_id = '2_1_identity'
);

INSERT INTO sym_trigger_router (
    trigger_id,
    router_id,
    enabled,
    initial_load_order,
    initial_load_select,
    initial_load_delete_stmt,
    ping_back_enabled,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'farecodes',
    '2_1_identity',
    1,
    105,
    null,
    null,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger_router WHERE trigger_id = 'farecodes' AND router_id = '2_1_identity'
);

INSERT INTO sym_trigger_router (
    trigger_id,
    router_id,
    enabled,
    initial_load_order,
    initial_load_select,
    initial_load_delete_stmt,
    ping_back_enabled,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'fareinfo',
    '2_1_identity',
    1,
    105,
    null,
    null,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger_router WHERE trigger_id = 'fareinfo' AND router_id = '2_1_identity'
);

INSERT INTO sym_trigger_router (
    trigger_id,
    router_id,
    enabled,
    initial_load_order,
    initial_load_select,
    initial_load_delete_stmt,
    ping_back_enabled,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'fares',
    '2_1_identity',
    1,
    105,
    null,
    null,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger_router WHERE trigger_id = 'fares' AND router_id = '2_1_identity'
);

INSERT INTO sym_trigger_router (
    trigger_id,
    router_id,
    enabled,
    initial_load_order,
    initial_load_select,
    initial_load_delete_stmt,
    ping_back_enabled,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'fiscaloperations',
    '1_2_identity',
    1,
    110,
    null,
    null,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger_router WHERE trigger_id = 'fiscaloperations' AND router_id = '1_2_identity'
);

INSERT INTO sym_trigger_router (
    trigger_id,
    router_id,
    enabled,
    initial_load_order,
    initial_load_select,
    initial_load_delete_stmt,
    ping_back_enabled,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'grnz',
    '1_2_identity',
    1,
    134,
    null,
    null,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger_router WHERE trigger_id = 'grnz' AND router_id = '1_2_identity'
);

INSERT INTO sym_trigger_router (
    trigger_id,
    router_id,
    enabled,
    initial_load_order,
    initial_load_select,
    initial_load_delete_stmt,
    ping_back_enabled,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'ious',
    '1_2_identity',
    1,
    190,
    null,
    null,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger_router WHERE trigger_id = 'ious' AND router_id = '1_2_identity'
);

INSERT INTO sym_trigger_router (
    trigger_id,
    router_id,
    enabled,
    initial_load_order,
    initial_load_select,
    initial_load_delete_stmt,
    ping_back_enabled,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'journeyinfo',
    '2_1_identity',
    1,
    200,
    null,
    null,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger_router WHERE trigger_id = 'journeyinfo' AND router_id = '2_1_identity'
);

INSERT INTO sym_trigger_router (
    trigger_id,
    router_id,
    enabled,
    initial_load_order,
    initial_load_select,
    initial_load_delete_stmt,
    ping_back_enabled,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'journeys',
    '2_1_identity',
    1,
    200,
    null,
    null,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger_router WHERE trigger_id = 'journeys' AND router_id = '2_1_identity'
);

INSERT INTO sym_trigger_router (
    trigger_id,
    router_id,
    enabled,
    initial_load_order,
    initial_load_select,
    initial_load_delete_stmt,
    ping_back_enabled,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'lane_ids',
    '2_1_identity',
    1,
    500,
    null,
    null,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger_router WHERE trigger_id = 'lane_ids' AND router_id = '2_1_identity'
);

INSERT INTO sym_trigger_router (
    trigger_id,
    router_id,
    enabled,
    initial_load_order,
    initial_load_select,
    initial_load_delete_stmt,
    ping_back_enabled,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'listinfo',
    '2_1_identity',
    1,
    500,
    null,
    null,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger_router WHERE trigger_id = 'listinfo' AND router_id = '2_1_identity'
);

INSERT INTO sym_trigger_router (
    trigger_id,
    router_id,
    enabled,
    initial_load_order,
    initial_load_select,
    initial_load_delete_stmt,
    ping_back_enabled,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'modulation',
    '2_1_identity',
    1,
    105,
    null,
    null,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger_router WHERE trigger_id = 'modulation' AND router_id = '2_1_identity'
);

INSERT INTO sym_trigger_router (
    trigger_id,
    router_id,
    enabled,
    initial_load_order,
    initial_load_select,
    initial_load_delete_stmt,
    ping_back_enabled,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'modulationcodes',
    '2_1_identity',
    1,
    105,
    null,
    null,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger_router WHERE trigger_id = 'modulationcodes' AND router_id = '2_1_identity'
);

INSERT INTO sym_trigger_router (
    trigger_id,
    router_id,
    enabled,
    initial_load_order,
    initial_load_select,
    initial_load_delete_stmt,
    ping_back_enabled,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'modulationinfo',
    '2_1_identity',
    1,
    105,
    null,
    null,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger_router WHERE trigger_id = 'modulationinfo' AND router_id = '2_1_identity'
);

INSERT INTO sym_trigger_router (
    trigger_id,
    router_id,
    enabled,
    initial_load_order,
    initial_load_select,
    initial_load_delete_stmt,
    ping_back_enabled,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'mop_counters',
    '1_2_identity',
    1,
    300,
    null,
    null,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger_router WHERE trigger_id = 'mop_counters' AND router_id = '1_2_identity'
);

INSERT INTO sym_trigger_router (
    trigger_id,
    router_id,
    enabled,
    initial_load_order,
    initial_load_select,
    initial_load_delete_stmt,
    ping_back_enabled,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'mopobservation_counters',
    '1_2_identity',
    1,
    300,
    null,
    null,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger_router WHERE trigger_id = 'mopobservation_counters' AND router_id = '1_2_identity'
);

INSERT INTO sym_trigger_router (
    trigger_id,
    router_id,
    enabled,
    initial_load_order,
    initial_load_select,
    initial_load_delete_stmt,
    ping_back_enabled,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'mopobservationcodes',
    '2_1_identity',
    1,
    210,
    null,
    null,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger_router WHERE trigger_id = 'mopobservationcodes' AND router_id = '2_1_identity'
);

INSERT INTO sym_trigger_router (
    trigger_id,
    router_id,
    enabled,
    initial_load_order,
    initial_load_select,
    initial_load_delete_stmt,
    ping_back_enabled,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'moptypes',
    '2_1_identity',
    1,
    210,
    null,
    null,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger_router WHERE trigger_id = 'moptypes' AND router_id = '2_1_identity'
);

INSERT INTO sym_trigger_router (
    trigger_id,
    router_id,
    enabled,
    initial_load_order,
    initial_load_select,
    initial_load_delete_stmt,
    ping_back_enabled,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'obe_cardme',
    '2_1_identity',
    1,
    200,
    null,
    null,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger_router WHERE trigger_id = 'obe_cardme' AND router_id = '2_1_identity'
);

INSERT INTO sym_trigger_router (
    trigger_id,
    router_id,
    enabled,
    initial_load_order,
    initial_load_select,
    initial_load_delete_stmt,
    ping_back_enabled,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'obe_issuers',
    '2_1_identity',
    1,
    200,
    null,
    null,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger_router WHERE trigger_id = 'obe_issuers' AND router_id = '2_1_identity'
);

INSERT INTO sym_trigger_router (
    trigger_id,
    router_id,
    enabled,
    initial_load_order,
    initial_load_select,
    initial_load_delete_stmt,
    ping_back_enabled,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'obe_models',
    '2_1_identity',
    1,
    200,
    null,
    null,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger_router WHERE trigger_id = 'obe_models' AND router_id = '2_1_identity'
);

INSERT INTO sym_trigger_router (
    trigger_id,
    router_id,
    enabled,
    initial_load_order,
    initial_load_select,
    initial_load_delete_stmt,
    ping_back_enabled,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'obu_data',
    '1_2_identity',
    1,
    110,
    null,
    null,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger_router WHERE trigger_id = 'obu_data' AND router_id = '1_2_identity'
);

INSERT INTO sym_trigger_router (
    trigger_id,
    router_id,
    enabled,
    initial_load_order,
    initial_load_select,
    initial_load_delete_stmt,
    ping_back_enabled,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'operation_counters',
    '1_2_identity',
    1,
    300,
    null,
    null,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger_router WHERE trigger_id = 'operation_counters' AND router_id = '1_2_identity'
);

INSERT INTO sym_trigger_router (
    trigger_id,
    router_id,
    enabled,
    initial_load_order,
    initial_load_select,
    initial_load_delete_stmt,
    ping_back_enabled,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'operationcodes',
    '2_1_identity',
    1,
    210,
    null,
    null,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger_router WHERE trigger_id = 'operationcodes' AND router_id = '2_1_identity'
);

INSERT INTO sym_trigger_router (
    trigger_id,
    router_id,
    enabled,
    initial_load_order,
    initial_load_select,
    initial_load_delete_stmt,
    ping_back_enabled,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'parameterinfo',
    '2_1_identity',
    1,
    500,
    null,
    null,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger_router WHERE trigger_id = 'parameterinfo' AND router_id = '2_1_identity'
);

INSERT INTO sym_trigger_router (
    trigger_id,
    router_id,
    enabled,
    initial_load_order,
    initial_load_select,
    initial_load_delete_stmt,
    ping_back_enabled,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'parameters',
    '2_1_identity',
    1,
    500,
    null,
    null,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger_router WHERE trigger_id = 'parameters' AND router_id = '2_1_identity'
);

INSERT INTO sym_trigger_router (
    trigger_id,
    router_id,
    enabled,
    initial_load_order,
    initial_load_select,
    initial_load_delete_stmt,
    ping_back_enabled,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'passageobservation_counters',
    '1_2_identity',
    1,
    300,
    null,
    null,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger_router WHERE trigger_id = 'passageobservation_counters' AND router_id = '1_2_identity'
);

INSERT INTO sym_trigger_router (
    trigger_id,
    router_id,
    enabled,
    initial_load_order,
    initial_load_select,
    initial_load_delete_stmt,
    ping_back_enabled,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'passageobservationcodes',
    '2_1_identity',
    1,
    210,
    null,
    null,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger_router WHERE trigger_id = 'passageobservationcodes' AND router_id = '2_1_identity'
);

INSERT INTO sym_trigger_router (
    trigger_id,
    router_id,
    enabled,
    initial_load_order,
    initial_load_select,
    initial_load_delete_stmt,
    ping_back_enabled,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'productinfo',
    '2_1_identity',
    1,
    210,
    null,
    null,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger_router WHERE trigger_id = 'productinfo' AND router_id = '2_1_identity'
);

INSERT INTO sym_trigger_router (
    trigger_id,
    router_id,
    enabled,
    initial_load_order,
    initial_load_select,
    initial_load_delete_stmt,
    ping_back_enabled,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'receipt_params',
    '2_1_identity',
    1,
    500,
    null,
    null,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger_router WHERE trigger_id = 'receipt_params' AND router_id = '2_1_identity'
);

INSERT INTO sym_trigger_router (
    trigger_id,
    router_id,
    enabled,
    initial_load_order,
    initial_load_select,
    initial_load_delete_stmt,
    ping_back_enabled,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'removedvehicles',
    '1_2_identity',
    1,
    300,
    null,
    null,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger_router WHERE trigger_id = 'removedvehicles' AND router_id = '1_2_identity'
);

INSERT INTO sym_trigger_router (
    trigger_id,
    router_id,
    enabled,
    initial_load_order,
    initial_load_select,
    initial_load_delete_stmt,
    ping_back_enabled,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'roaming_transactions',
    '1_2_identity',
    1,
    110,
    null,
    null,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger_router WHERE trigger_id = 'roaming_transactions' AND router_id = '1_2_identity'
);

INSERT INTO sym_trigger_router (
    trigger_id,
    router_id,
    enabled,
    initial_load_order,
    initial_load_select,
    initial_load_delete_stmt,
    ping_back_enabled,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'rutoll_costs',
    '2_1_identity',
    1,
    105,
    null,
    null,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger_router WHERE trigger_id = 'rutoll_costs' AND router_id = '2_1_identity'
);

INSERT INTO sym_trigger_router (
    trigger_id,
    router_id,
    enabled,
    initial_load_order,
    initial_load_select,
    initial_load_delete_stmt,
    ping_back_enabled,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'slips',
    '1_2_identity',
    1,
    190,
    null,
    null,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger_router WHERE trigger_id = 'slips' AND router_id = '1_2_identity'
);

INSERT INTO sym_trigger_router (
    trigger_id,
    router_id,
    enabled,
    initial_load_order,
    initial_load_select,
    initial_load_delete_stmt,
    ping_back_enabled,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'staff',
    '2_1_identity',
    1,
    205,
    null,
    null,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger_router WHERE trigger_id = 'staff' AND router_id = '2_1_identity'
);

INSERT INTO sym_trigger_router (
    trigger_id,
    router_id,
    enabled,
    initial_load_order,
    initial_load_select,
    initial_load_delete_stmt,
    ping_back_enabled,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'staff_card',
    '2_1_identity',
    1,
    205,
    null,
    null,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger_router WHERE trigger_id = 'staff_card' AND router_id = '2_1_identity'
);

INSERT INTO sym_trigger_router (
    trigger_id,
    router_id,
    enabled,
    initial_load_order,
    initial_load_select,
    initial_load_delete_stmt,
    ping_back_enabled,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'staffinfo',
    '2_1_identity',
    0,
    205,
    null,
    null,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger_router WHERE trigger_id = 'staffinfo' AND router_id = '2_1_identity'
);

INSERT INTO sym_trigger_router (
    trigger_id,
    router_id,
    enabled,
    initial_load_order,
    initial_load_select,
    initial_load_delete_stmt,
    ping_back_enabled,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'subscribers_ex',
    '2_1_identity',
    1,
    110,
    null,
    null,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger_router WHERE trigger_id = 'subscribers_ex' AND router_id = '2_1_identity'
);

INSERT INTO sym_trigger_router (
    trigger_id,
    router_id,
    enabled,
    initial_load_order,
    initial_load_select,
    initial_load_delete_stmt,
    ping_back_enabled,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'transactions',
    '1_2_identity',
    1,
    110,
    null,
    null,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger_router WHERE trigger_id = 'transactions' AND router_id = '1_2_identity'
);

INSERT INTO sym_trigger_router (
    trigger_id,
    router_id,
    enabled,
    initial_load_order,
    initial_load_select,
    initial_load_delete_stmt,
    ping_back_enabled,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'transactions_ex',
    '1_2_identity',
    1,
    110,
    null,
    null,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger_router WHERE trigger_id = 'transactions_ex' AND router_id = '1_2_identity'
);

INSERT INTO sym_trigger_router (
    trigger_id,
    router_id,
    enabled,
    initial_load_order,
    initial_load_select,
    initial_load_delete_stmt,
    ping_back_enabled,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'travel_times',
    '2_1_identity',
    1,
    200,
    null,
    null,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger_router WHERE trigger_id = 'travel_times' AND router_id = '2_1_identity'
);

INSERT INTO sym_trigger_router (
    trigger_id,
    router_id,
    enabled,
    initial_load_order,
    initial_load_select,
    initial_load_delete_stmt,
    ping_back_enabled,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'turn_report',
    '1_2_identity',
    1,
    200,
    null,
    null,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger_router WHERE trigger_id = 'turn_report' AND router_id = '1_2_identity'
);

INSERT INTO sym_trigger_router (
    trigger_id,
    router_id,
    enabled,
    initial_load_order,
    initial_load_select,
    initial_load_delete_stmt,
    ping_back_enabled,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'turn_report_ex',
    '1_2_identity',
    1,
    200,
    null,
    null,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger_router WHERE trigger_id = 'turn_report_ex' AND router_id = '1_2_identity'
);

INSERT INTO sym_trigger_router (
    trigger_id,
    router_id,
    enabled,
    initial_load_order,
    initial_load_select,
    initial_load_delete_stmt,
    ping_back_enabled,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'turns',
    '1_2_identity',
    1,
    200,
    null,
    null,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger_router WHERE trigger_id = 'turns' AND router_id = '1_2_identity'
);

INSERT INTO sym_trigger_router (
    trigger_id,
    router_id,
    enabled,
    initial_load_order,
    initial_load_select,
    initial_load_delete_stmt,
    ping_back_enabled,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'photos',
    '1_2_identity',
    1,
    300,
    null,
    null,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger_router WHERE trigger_id = 'photos' AND router_id = '1_2_identity'
);

INSERT INTO sym_trigger_router (
    trigger_id,
    router_id,
    enabled,
    initial_load_order,
    initial_load_select,
    initial_load_delete_stmt,
    ping_back_enabled,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'roaming_subscribers',
    '2_1_identity',
    1,
    110,
    null,
    null,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger_router WHERE trigger_id = 'roaming_subscribers' AND router_id = '2_1_identity'
);

INSERT INTO sym_trigger_router (
    trigger_id,
    router_id,
    enabled,
    initial_load_order,
    initial_load_select,
    initial_load_delete_stmt,
    ping_back_enabled,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'ETS_providers',
    '2_1_identity',
    1,
    110,
    null,
    null,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger_router WHERE trigger_id = 'ETS_providers' AND router_id = '2_1_identity'
);

INSERT INTO sym_trigger_router (
    trigger_id,
    router_id,
    enabled,
    initial_load_order,
    initial_load_select,
    initial_load_delete_stmt,
    ping_back_enabled,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'subscribers',
    '2_1_identity',
    1,
    110,
    null,
    null,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger_router WHERE trigger_id = 'subscribers' AND router_id = '2_1_identity'
);

INSERT INTO sym_trigger_router (
    trigger_id,
    router_id,
    enabled,
    initial_load_order,
    initial_load_select,
    initial_load_delete_stmt,
    ping_back_enabled,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'roaming_versions',
    '2_1_identity',
    0,
    110,
    null,
    null,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger_router WHERE trigger_id = 'roaming_versions' AND router_id = '2_1_identity'
);

INSERT INTO sym_trigger_router (
    trigger_id,
    router_id,
    enabled,
    initial_load_order,
    initial_load_select,
    initial_load_delete_stmt,
    ping_back_enabled,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'rutoll_versions',
    '2_1_identity',
    1,
    105,
    null,
    null,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger_router WHERE trigger_id = 'rutoll_versions' AND router_id = '2_1_identity'
);

INSERT INTO sym_trigger_router (
    trigger_id,
    router_id,
    enabled,
    initial_load_order,
    initial_load_select,
    initial_load_delete_stmt,
    ping_back_enabled,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'subscribers_generic',
    '2_1_identity',
    1,
    110,
    null,
    null,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger_router WHERE trigger_id = 'subscribers_generic' AND router_id = '2_1_identity'
);

INSERT INTO sym_trigger_router (
    trigger_id,
    router_id,
    enabled,
    initial_load_order,
    initial_load_select,
    initial_load_delete_stmt,
    ping_back_enabled,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'transaction_items',
    '1_2_identity',
    1,
    120,
    null,
    null,
    0,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_trigger_router WHERE trigger_id = 'transaction_items' AND router_id = '1_2_identity'
);

INSERT INTO sym_transform_table (
    transform_id,
    source_node_group_id,
    target_node_group_id,
    transform_point,
    source_catalog_name,
    source_schema_name,
    source_table_name,
    target_catalog_name,
    target_schema_name,
    target_table_name,
    update_first,
    update_action,
    delete_action,
    transform_order,
    column_policy,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_alarms',
    'level1',
    'level2',
    'EXTRACT',
    null,
    null,
    'alarms',
    null,
    null,
    'alarms',
    0,
    'UPDATE_COL',
    'DEL_ROW',
    1,
    'SPECIFIED',
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_table WHERE transform_id = 'tr_alarms'
);

INSERT INTO sym_transform_table (
    transform_id,
    source_node_group_id,
    target_node_group_id,
    transform_point,
    source_catalog_name,
    source_schema_name,
    source_table_name,
    target_catalog_name,
    target_schema_name,
    target_table_name,
    update_first,
    update_action,
    delete_action,
    transform_order,
    column_policy,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_fareinfo',
    'level2',
    'level1',
    'LOAD',
    null,
    null,
    'fareinfo',
    null,
    null,
    'fareinfo',
    0,
    'UPDATE_COL',
    'DEL_ROW',
    1,
    'SPECIFIED',
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_table WHERE transform_id = 'tr_fareinfo'
);

INSERT INTO sym_transform_table (
    transform_id,
    source_node_group_id,
    target_node_group_id,
    transform_point,
    source_catalog_name,
    source_schema_name,
    source_table_name,
    target_catalog_name,
    target_schema_name,
    target_table_name,
    update_first,
    update_action,
    delete_action,
    transform_order,
    column_policy,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_fiscaloperations',
    'level1',
    'level2',
    'EXTRACT',
    null,
    null,
    'fiscaloperations',
    null,
    null,
    'fiscaloperations',
    0,
    'UPDATE_COL',
    'DEL_ROW',
    1,
    'SPECIFIED',
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_table WHERE transform_id = 'tr_fiscaloperations'
);

INSERT INTO sym_transform_table (
    transform_id,
    source_node_group_id,
    target_node_group_id,
    transform_point,
    source_catalog_name,
    source_schema_name,
    source_table_name,
    target_catalog_name,
    target_schema_name,
    target_table_name,
    update_first,
    update_action,
    delete_action,
    transform_order,
    column_policy,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_grnz',
    'level1',
    'level2',
    'EXTRACT',
    null,
    null,
    'grnz',
    null,
    null,
    'grnz',
    0,
    'UPDATE_COL',
    'DEL_ROW',
    1,
    'SPECIFIED',
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_table WHERE transform_id = 'tr_grnz'
);

INSERT INTO sym_transform_table (
    transform_id,
    source_node_group_id,
    target_node_group_id,
    transform_point,
    source_catalog_name,
    source_schema_name,
    source_table_name,
    target_catalog_name,
    target_schema_name,
    target_table_name,
    update_first,
    update_action,
    delete_action,
    transform_order,
    column_policy,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_ious',
    'level1',
    'level2',
    'EXTRACT',
    null,
    null,
    'ious',
    null,
    null,
    'ious',
    0,
    'UPDATE_COL',
    'DEL_ROW',
    1,
    'SPECIFIED',
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_table WHERE transform_id = 'tr_ious'
);

INSERT INTO sym_transform_table (
    transform_id,
    source_node_group_id,
    target_node_group_id,
    transform_point,
    source_catalog_name,
    source_schema_name,
    source_table_name,
    target_catalog_name,
    target_schema_name,
    target_table_name,
    update_first,
    update_action,
    delete_action,
    transform_order,
    column_policy,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_modulationinfo',
    'level2',
    'level1',
    'LOAD',
    null,
    null,
    'modulationinfo',
    null,
    null,
    'modulationinfo',
    0,
    'UPDATE_COL',
    'DEL_ROW',
    1,
    'SPECIFIED',
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_table WHERE transform_id = 'tr_modulationinfo'
);

INSERT INTO sym_transform_table (
    transform_id,
    source_node_group_id,
    target_node_group_id,
    transform_point,
    source_catalog_name,
    source_schema_name,
    source_table_name,
    target_catalog_name,
    target_schema_name,
    target_table_name,
    update_first,
    update_action,
    delete_action,
    transform_order,
    column_policy,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_obu_data',
    'level1',
    'level2',
    'EXTRACT',
    null,
    null,
    'obu_data',
    null,
    null,
    'obu_data',
    0,
    'UPDATE_COL',
    'DEL_ROW',
    1,
    'SPECIFIED',
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_table WHERE transform_id = 'tr_obu_data'
);

INSERT INTO sym_transform_table (
    transform_id,
    source_node_group_id,
    target_node_group_id,
    transform_point,
    source_catalog_name,
    source_schema_name,
    source_table_name,
    target_catalog_name,
    target_schema_name,
    target_table_name,
    update_first,
    update_action,
    delete_action,
    transform_order,
    column_policy,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_removedvehicles',
    'level1',
    'level2',
    'EXTRACT',
    null,
    null,
    'removedvehicles',
    null,
    null,
    'removedvehicles',
    0,
    'UPDATE_COL',
    'DEL_ROW',
    1,
    'SPECIFIED',
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_table WHERE transform_id = 'tr_removedvehicles'
);

INSERT INTO sym_transform_table (
    transform_id,
    source_node_group_id,
    target_node_group_id,
    transform_point,
    source_catalog_name,
    source_schema_name,
    source_table_name,
    target_catalog_name,
    target_schema_name,
    target_table_name,
    update_first,
    update_action,
    delete_action,
    transform_order,
    column_policy,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_roaming_transactions',
    'level1',
    'level2',
    'EXTRACT',
    null,
    null,
    'roaming_transactions',
    null,
    null,
    'roaming_transactions',
    0,
    'UPDATE_COL',
    'DEL_ROW',
    1,
    'SPECIFIED',
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_table WHERE transform_id = 'tr_roaming_transactions'
);

INSERT INTO sym_transform_table (
    transform_id,
    source_node_group_id,
    target_node_group_id,
    transform_point,
    source_catalog_name,
    source_schema_name,
    source_table_name,
    target_catalog_name,
    target_schema_name,
    target_table_name,
    update_first,
    update_action,
    delete_action,
    transform_order,
    column_policy,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_staff_card',
    'level2',
    'level1',
    'LOAD',
    null,
    null,
    'staff_card',
    null,
    null,
    'staff_card',
    0,
    'UPDATE_COL',
    'DEL_ROW',
    1,
    'SPECIFIED',
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_table WHERE transform_id = 'tr_staff_card'
);

INSERT INTO sym_transform_table (
    transform_id,
    source_node_group_id,
    target_node_group_id,
    transform_point,
    source_catalog_name,
    source_schema_name,
    source_table_name,
    target_catalog_name,
    target_schema_name,
    target_table_name,
    update_first,
    update_action,
    delete_action,
    transform_order,
    column_policy,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_transactions',
    'level1',
    'level2',
    'EXTRACT',
    null,
    null,
    'transactions',
    null,
    null,
    'transactions',
    0,
    'UPDATE_COL',
    'DEL_ROW',
    1,
    'SPECIFIED',
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_table WHERE transform_id = 'tr_transactions'
);

INSERT INTO sym_transform_table (
    transform_id,
    source_node_group_id,
    target_node_group_id,
    transform_point,
    source_catalog_name,
    source_schema_name,
    source_table_name,
    target_catalog_name,
    target_schema_name,
    target_table_name,
    update_first,
    update_action,
    delete_action,
    transform_order,
    column_policy,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_transactions_ex',
    'level1',
    'level2',
    'EXTRACT',
    null,
    null,
    'transactions_ex',
    null,
    null,
    'transactions_ex',
    0,
    'UPDATE_COL',
    'DEL_ROW',
    1,
    'SPECIFIED',
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_table WHERE transform_id = 'tr_transactions_ex'
);

INSERT INTO sym_transform_table (
    transform_id,
    source_node_group_id,
    target_node_group_id,
    transform_point,
    source_catalog_name,
    source_schema_name,
    source_table_name,
    target_catalog_name,
    target_schema_name,
    target_table_name,
    update_first,
    update_action,
    delete_action,
    transform_order,
    column_policy,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_turn_report',
    'level1',
    'level2',
    'EXTRACT',
    null,
    null,
    'turn_report',
    null,
    null,
    'turn_report',
    0,
    'UPDATE_COL',
    'DEL_ROW',
    1,
    'SPECIFIED',
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_table WHERE transform_id = 'tr_turn_report'
);

INSERT INTO sym_transform_table (
    transform_id,
    source_node_group_id,
    target_node_group_id,
    transform_point,
    source_catalog_name,
    source_schema_name,
    source_table_name,
    target_catalog_name,
    target_schema_name,
    target_table_name,
    update_first,
    update_action,
    delete_action,
    transform_order,
    column_policy,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_turn_report_ex',
    'level1',
    'level2',
    'EXTRACT',
    null,
    null,
    'turn_report_ex',
    null,
    null,
    'turn_report_ex',
    0,
    'UPDATE_COL',
    'DEL_ROW',
    1,
    'SPECIFIED',
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_table WHERE transform_id = 'tr_turn_report_ex'
);

INSERT INTO sym_transform_table (
    transform_id,
    source_node_group_id,
    target_node_group_id,
    transform_point,
    source_catalog_name,
    source_schema_name,
    source_table_name,
    target_catalog_name,
    target_schema_name,
    target_table_name,
    update_first,
    update_action,
    delete_action,
    transform_order,
    column_policy,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_turns',
    'level1',
    'level2',
    'EXTRACT',
    null,
    null,
    'turns',
    null,
    null,
    'turns',
    0,
    'UPDATE_COL',
    'DEL_ROW',
    1,
    'SPECIFIED',
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_table WHERE transform_id = 'tr_turns'
);

INSERT INTO sym_transform_table (
    transform_id,
    source_node_group_id,
    target_node_group_id,
    transform_point,
    source_catalog_name,
    source_schema_name,
    source_table_name,
    target_catalog_name,
    target_schema_name,
    target_table_name,
    update_first,
    update_action,
    delete_action,
    transform_order,
    column_policy,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_roaming_versions',
    'level2',
    'level1',
    'LOAD',
    null,
    null,
    '_roaming_versions',
    null,
    null,
    '_roaming_versions',
    1,
    'UPDATE_COL',
    'DEL_ROW',
    1,
    'SPECIFIED',
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_table WHERE transform_id = 'tr_roaming_versions'
);

INSERT INTO sym_transform_table (
    transform_id,
    source_node_group_id,
    target_node_group_id,
    transform_point,
    source_catalog_name,
    source_schema_name,
    source_table_name,
    target_catalog_name,
    target_schema_name,
    target_table_name,
    update_first,
    update_action,
    delete_action,
    transform_order,
    column_policy,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_subscribers',
    'level2',
    'level1',
    'LOAD',
    null,
    null,
    'subscribers',
    null,
    null,
    'subscribers',
    0,
    'UPDATE_COL',
    'DEL_ROW',
    1,
    'SPECIFIED',
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_table WHERE transform_id = 'tr_subscribers'
);

INSERT INTO sym_transform_table (
    transform_id,
    source_node_group_id,
    target_node_group_id,
    transform_point,
    source_catalog_name,
    source_schema_name,
    source_table_name,
    target_catalog_name,
    target_schema_name,
    target_table_name,
    update_first,
    update_action,
    delete_action,
    transform_order,
    column_policy,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_ets_providers',
    'level2',
    'level1',
    'LOAD',
    null,
    null,
    '_ETS_providers',
    null,
    null,
    '_ETS_providers',
    1,
    'UPDATE_COL',
    'DEL_ROW',
    1,
    'SPECIFIED',
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_table WHERE transform_id = 'tr_ets_providers'
);

INSERT INTO sym_transform_table (
    transform_id,
    source_node_group_id,
    target_node_group_id,
    transform_point,
    source_catalog_name,
    source_schema_name,
    source_table_name,
    target_catalog_name,
    target_schema_name,
    target_table_name,
    update_first,
    update_action,
    delete_action,
    transform_order,
    column_policy,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_roaming_subscribers',
    'level2',
    'level1',
    'LOAD',
    null,
    null,
    '_roaming_subscribers',
    null,
    null,
    '_roaming_subscribers',
    1,
    'UPDATE_COL',
    'DEL_ROW',
    1,
    'SPECIFIED',
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_table WHERE transform_id = 'tr_roaming_subscribers'
);

INSERT INTO sym_transform_table (
    transform_id,
    source_node_group_id,
    target_node_group_id,
    transform_point,
    source_catalog_name,
    source_schema_name,
    source_table_name,
    target_catalog_name,
    target_schema_name,
    target_table_name,
    update_first,
    update_action,
    delete_action,
    transform_order,
    column_policy,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_photos',
    'level1',
    'level2',
    'EXTRACT',
    null,
    null,
    'photos',
    null,
    null,
    'photos',
    0,
    'UPDATE_COL',
    'DEL_ROW',
    1,
    'SPECIFIED',
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_table WHERE transform_id = 'tr_photos'
);

INSERT INTO sym_transform_table (
    transform_id,
    source_node_group_id,
    target_node_group_id,
    transform_point,
    source_catalog_name,
    source_schema_name,
    source_table_name,
    target_catalog_name,
    target_schema_name,
    target_table_name,
    update_first,
    update_action,
    delete_action,
    transform_order,
    column_policy,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_transaction_items',
    'level1',
    'level2',
    'EXTRACT',
    null,
    null,
    'transaction_items',
    null,
    null,
    'transaction_items',
    0,
    'UPDATE_COL',
    'DEL_ROW',
    1,
    'SPECIFIED',
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_table WHERE transform_id = 'tr_transaction_items'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_alarms',
    '*',
    'concession',
    'concession',
    1,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_alarms' AND include_on = '*' AND target_column_name = 'concession'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_alarms',
    '*',
    'dt',
    'dt',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_alarms' AND include_on = '*' AND target_column_name = 'dt'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_alarms',
    '*',
    'id',
    'id',
    0,
    'identity',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_alarms' AND include_on = '*' AND target_column_name = 'id'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_alarms',
    '*',
    'lane',
    'lane',
    1,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_alarms' AND include_on = '*' AND target_column_name = 'lane'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_alarms',
    '*',
    'network',
    'network',
    1,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_alarms' AND include_on = '*' AND target_column_name = 'network'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_alarms',
    '*',
    'operationcode',
    'operationcode',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_alarms' AND include_on = '*' AND target_column_name = 'operationcode'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_alarms',
    '*',
    'operator_id',
    'operator_id',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_alarms' AND include_on = '*' AND target_column_name = 'operator_id'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_alarms',
    '*',
    'passageobservationcode',
    'passageobservationcode',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_alarms' AND include_on = '*' AND target_column_name = 'passageobservationcode'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_alarms',
    '*',
    'plaza',
    'plaza',
    1,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_alarms' AND include_on = '*' AND target_column_name = 'plaza'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_alarms',
    '*',
    'transaction_id',
    'transaction_id',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_alarms' AND include_on = '*' AND target_column_name = 'transaction_id'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_alarms',
    '*',
    'turn_id',
    'turn_id',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_alarms' AND include_on = '*' AND target_column_name = 'turn_id'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_alarms',
    '*',
    'uuid',
    'uuid',
    1,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_alarms' AND include_on = '*' AND target_column_name = 'uuid'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_ets_providers',
    '*',
    'AC_CRKeyReference',
    'AC_CRKeyReference',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_ets_providers' AND include_on = '*' AND target_column_name = 'AC_CRKeyReference'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_ets_providers',
    '*',
    'AC_CR_Needed',
    'AC_CR_Needed',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_ets_providers' AND include_on = '*' AND target_column_name = 'AC_CR_Needed'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_ets_providers',
    '*',
    'ClassList',
    'ClassList',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_ets_providers' AND include_on = '*' AND target_column_name = 'ClassList'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_ets_providers',
    '*',
    'Class_Control_needed',
    'Class_Control_needed',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_ets_providers' AND include_on = '*' AND target_column_name = 'Class_Control_needed'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_ets_providers',
    '*',
    'Contract_authenticator',
    'Contract_authenticator',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_ets_providers' AND include_on = '*' AND target_column_name = 'Contract_authenticator'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_ets_providers',
    '*',
    'EFCContextMark',
    'EFCContextMark',
    1,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_ets_providers' AND include_on = '*' AND target_column_name = 'EFCContextMark'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_ets_providers',
    '*',
    'ETSProviderId',
    'ETSProviderId',
    1,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_ets_providers' AND include_on = '*' AND target_column_name = 'ETSProviderId'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_ets_providers',
    '*',
    'EquipmentClass',
    'EquipmentClass',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_ets_providers' AND include_on = '*' AND target_column_name = 'EquipmentClass'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_ets_providers',
    '*',
    'Equipment_status',
    'Equipment_status',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_ets_providers' AND include_on = '*' AND target_column_name = 'Equipment_status'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_ets_providers',
    '*',
    'IsLocal',
    'IsLocal',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_ets_providers' AND include_on = '*' AND target_column_name = 'IsLocal'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_ets_providers',
    '*',
    'Issuer_authenticator_Key',
    'Issuer_authenticator_Key',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_ets_providers' AND include_on = '*' AND target_column_name = 'Issuer_authenticator_Key'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_ets_providers',
    '*',
    'Issuer_authenticator_attribute',
    'Issuer_authenticator_attribute',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_ets_providers' AND include_on = '*' AND target_column_name = 'Issuer_authenticator_attribute'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_ets_providers',
    '*',
    'Issuer_authenticator_treatment',
    'Issuer_authenticator_treatment',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_ets_providers' AND include_on = '*' AND target_column_name = 'Issuer_authenticator_treatment'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_ets_providers',
    '*',
    'ManufacturerID',
    'ManufacturerID',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_ets_providers' AND include_on = '*' AND target_column_name = 'ManufacturerID'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_ets_providers',
    '*',
    'OperatorKeyRef',
    'OperatorKeyRef',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_ets_providers' AND include_on = '*' AND target_column_name = 'OperatorKeyRef'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_ets_providers',
    '*',
    'Operator_authenticator_Key',
    'Operator_authenticator_Key',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_ets_providers' AND include_on = '*' AND target_column_name = 'Operator_authenticator_Key'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_ets_providers',
    '*',
    'Operator_authenticator_treat',
    'Operator_authenticator_treat',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_ets_providers' AND include_on = '*' AND target_column_name = 'Operator_authenticator_treat'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_ets_providers',
    '*',
    'PaymentMeansExpiryDate',
    'PaymentMeansExpiryDate',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_ets_providers' AND include_on = '*' AND target_column_name = 'PaymentMeansExpiryDate'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_ets_providers',
    '*',
    'ProductLabel',
    'ProductLabel',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_ets_providers' AND include_on = '*' AND target_column_name = 'ProductLabel'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_ets_providers',
    '*',
    'Receiptdata_authenticator',
    'Receiptdata_authenticator',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_ets_providers' AND include_on = '*' AND target_column_name = 'Receiptdata_authenticator'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_ets_providers',
    '*',
    'RndOBU',
    'RndOBU',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_ets_providers' AND include_on = '*' AND target_column_name = 'RndOBU'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_ets_providers',
    '*',
    'SetMMI',
    'SetMMI',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_ets_providers' AND include_on = '*' AND target_column_name = 'SetMMI'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_ets_providers',
    '*',
    'TableVersion',
    'TableVersion',
    1,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_ets_providers' AND include_on = '*' AND target_column_name = 'TableVersion'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_ets_providers',
    '*',
    'VehicleAxles',
    'VehicleAxles',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_ets_providers' AND include_on = '*' AND target_column_name = 'VehicleAxles'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_ets_providers',
    '*',
    'VehicleClass',
    'VehicleClass',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_ets_providers' AND include_on = '*' AND target_column_name = 'VehicleClass'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_ets_providers',
    '*',
    'VehicleDimensions',
    'VehicleDimensions',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_ets_providers' AND include_on = '*' AND target_column_name = 'VehicleDimensions'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_ets_providers',
    '*',
    'VehicleLicencePlateNumber',
    'VehicleLicencePlateNumber',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_ets_providers' AND include_on = '*' AND target_column_name = 'VehicleLicencePlateNumber'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_ets_providers',
    '*',
    'VehicleSpecificCharacteristics',
    'VehicleSpecificCharacteristics',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_ets_providers' AND include_on = '*' AND target_column_name = 'VehicleSpecificCharacteristics'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_ets_providers',
    '*',
    'VehicleWeightLimits',
    'VehicleWeightLimits',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_ets_providers' AND include_on = '*' AND target_column_name = 'VehicleWeightLimits'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_fareinfo',
    '*',
    'application_dt',
    'application_dt',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_fareinfo' AND include_on = '*' AND target_column_name = 'application_dt'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_fareinfo',
    '*',
    'creation_dt',
    'creation_dt',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_fareinfo' AND include_on = '*' AND target_column_name = 'creation_dt'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_fareinfo',
    '*',
    'exit_network',
    'exit_network',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_fareinfo' AND include_on = '*' AND target_column_name = 'exit_network'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_fareinfo',
    '*',
    'exit_plaza',
    'exit_plaza',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_fareinfo' AND include_on = '*' AND target_column_name = 'exit_plaza'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_fareinfo',
    '*',
    'id',
    'id',
    1,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_fareinfo' AND include_on = '*' AND target_column_name = 'id'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_fareinfo',
    '*',
    'version',
    'table_version',
    1,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_fareinfo' AND include_on = '*' AND target_column_name = 'version'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_fiscaloperations',
    '*',
    'TurnUUID',
    'TurnUUID',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_fiscaloperations' AND include_on = '*' AND target_column_name = 'TurnUUID'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_fiscaloperations',
    '*',
    'UUID',
    'UUID',
    1,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_fiscaloperations' AND include_on = '*' AND target_column_name = 'UUID'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_fiscaloperations',
    '*',
    'auth_number',
    'auth_number',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_fiscaloperations' AND include_on = '*' AND target_column_name = 'auth_number'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_fiscaloperations',
    '*',
    'balance_after',
    'balance_after',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_fiscaloperations' AND include_on = '*' AND target_column_name = 'balance_after'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_fiscaloperations',
    '*',
    'balance_before',
    'balance_before',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_fiscaloperations' AND include_on = '*' AND target_column_name = 'balance_before'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_fiscaloperations',
    '*',
    'card_id',
    'card_id',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_fiscaloperations' AND include_on = '*' AND target_column_name = 'card_id'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_fiscaloperations',
    '*',
    'concession',
    'concession',
    1,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_fiscaloperations' AND include_on = '*' AND target_column_name = 'concession'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_fiscaloperations',
    '*',
    'dt',
    'dt',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_fiscaloperations' AND include_on = '*' AND target_column_name = 'dt'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_fiscaloperations',
    '*',
    'lane',
    'lane',
    1,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_fiscaloperations' AND include_on = '*' AND target_column_name = 'lane'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_fiscaloperations',
    '*',
    'money',
    'money',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_fiscaloperations' AND include_on = '*' AND target_column_name = 'money'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_fiscaloperations',
    '*',
    'mop_number',
    'mop_number',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_fiscaloperations' AND include_on = '*' AND target_column_name = 'mop_number'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_fiscaloperations',
    '*',
    'mop_type',
    'mop_type',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_fiscaloperations' AND include_on = '*' AND target_column_name = 'mop_type'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_fiscaloperations',
    '*',
    'network',
    'network',
    1,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_fiscaloperations' AND include_on = '*' AND target_column_name = 'network'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_fiscaloperations',
    '*',
    'operationcode',
    'operationcode',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_fiscaloperations' AND include_on = '*' AND target_column_name = 'operationcode'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_fiscaloperations',
    '*',
    'orig_id',
    'id',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_fiscaloperations' AND include_on = '*' AND target_column_name = 'orig_id'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_fiscaloperations',
    '*',
    'plaza',
    'plaza',
    1,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_fiscaloperations' AND include_on = '*' AND target_column_name = 'plaza'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_fiscaloperations',
    '*',
    'prev_id',
    'prev_id',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_fiscaloperations' AND include_on = '*' AND target_column_name = 'prev_id'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_fiscaloperations',
    '*',
    'receipt_number',
    'receipt_number',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_fiscaloperations' AND include_on = '*' AND target_column_name = 'receipt_number'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_fiscaloperations',
    '*',
    'response_code',
    'response_code',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_fiscaloperations' AND include_on = '*' AND target_column_name = 'response_code'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_fiscaloperations',
    '*',
    'rrn',
    'rrn',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_fiscaloperations' AND include_on = '*' AND target_column_name = 'rrn'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_fiscaloperations',
    '*',
    'terminal_id',
    'terminal_id',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_fiscaloperations' AND include_on = '*' AND target_column_name = 'terminal_id'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_grnz',
    '*',
    'anpr_id',
    'anpr_id',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_grnz' AND include_on = '*' AND target_column_name = 'anpr_id'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_grnz',
    '*',
    'dt_incoming',
    'dt_incoming',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_grnz' AND include_on = '*' AND target_column_name = 'dt_incoming'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_grnz',
    '*',
    'recognition_time',
    'recognition_time',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_grnz' AND include_on = '*' AND target_column_name = 'recognition_time'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_grnz',
    '*',
    'recognized_plate',
    'recognized_plate',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_grnz' AND include_on = '*' AND target_column_name = 'recognized_plate'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_grnz',
    '*',
    'vehicleuuid',
    'vehicleuuid',
    1,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_grnz' AND include_on = '*' AND target_column_name = 'vehicleuuid'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_ious',
    '*',
    'concession',
    'concession',
    1,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_ious' AND include_on = '*' AND target_column_name = 'concession'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_ious',
    '*',
    'country',
    'country',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_ious' AND include_on = '*' AND target_column_name = 'country'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_ious',
    '*',
    'document_number',
    'document_number',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_ious' AND include_on = '*' AND target_column_name = 'document_number'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_ious',
    '*',
    'document_type',
    'document_type',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_ious' AND include_on = '*' AND target_column_name = 'document_type'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_ious',
    '*',
    'dt',
    'dt',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_ious' AND include_on = '*' AND target_column_name = 'dt'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_ious',
    '*',
    'id',
    'id',
    0,
    'identity',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_ious' AND include_on = '*' AND target_column_name = 'id'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_ious',
    '*',
    'iou_number',
    'iou_number',
    1,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_ious' AND include_on = '*' AND target_column_name = 'iou_number'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_ious',
    '*',
    'lane',
    'lane',
    1,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_ious' AND include_on = '*' AND target_column_name = 'lane'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_ious',
    '*',
    'name',
    'name',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_ious' AND include_on = '*' AND target_column_name = 'name'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_ious',
    '*',
    'network',
    'network',
    1,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_ious' AND include_on = '*' AND target_column_name = 'network'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_ious',
    '*',
    'patronymic',
    'patronymic',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_ious' AND include_on = '*' AND target_column_name = 'patronymic'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_ious',
    '*',
    'payment_date',
    'payment_date',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_ious' AND include_on = '*' AND target_column_name = 'payment_date'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_ious',
    '*',
    'pending',
    'pending',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_ious' AND include_on = '*' AND target_column_name = 'pending'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_ious',
    '*',
    'plate',
    'plate',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_ious' AND include_on = '*' AND target_column_name = 'plate'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_ious',
    '*',
    'plaza',
    'plaza',
    1,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_ious' AND include_on = '*' AND target_column_name = 'plaza'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_ious',
    '*',
    'surname',
    'surname',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_ious' AND include_on = '*' AND target_column_name = 'surname'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_modulationinfo',
    '*',
    'application_dt',
    'application_dt',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_modulationinfo' AND include_on = '*' AND target_column_name = 'application_dt'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_modulationinfo',
    '*',
    'creation_dt',
    'creation_dt',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_modulationinfo' AND include_on = '*' AND target_column_name = 'creation_dt'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_modulationinfo',
    '*',
    'id',
    'id',
    1,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_modulationinfo' AND include_on = '*' AND target_column_name = 'id'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_modulationinfo',
    '*',
    'version',
    'table_version',
    1,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_modulationinfo' AND include_on = '*' AND target_column_name = 'version'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_obu_data',
    '*',
    'concession',
    'concession',
    1,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_obu_data' AND include_on = '*' AND target_column_name = 'concession'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_obu_data',
    '*',
    'data',
    'data',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_obu_data' AND include_on = '*' AND target_column_name = 'data'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_obu_data',
    '*',
    'dt',
    'dt',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_obu_data' AND include_on = '*' AND target_column_name = 'dt'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_obu_data',
    '*',
    'id',
    'id',
    0,
    'identity',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_obu_data' AND include_on = '*' AND target_column_name = 'id'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_obu_data',
    '*',
    'lane',
    'lane',
    1,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_obu_data' AND include_on = '*' AND target_column_name = 'lane'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_obu_data',
    '*',
    'network',
    'network',
    1,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_obu_data' AND include_on = '*' AND target_column_name = 'network'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_obu_data',
    '*',
    'operator_id',
    'operator_id',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_obu_data' AND include_on = '*' AND target_column_name = 'operator_id'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_obu_data',
    '*',
    'plaza',
    'plaza',
    1,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_obu_data' AND include_on = '*' AND target_column_name = 'plaza'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_obu_data',
    '*',
    'transaction_id',
    'transaction_id',
    1,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_obu_data' AND include_on = '*' AND target_column_name = 'transaction_id'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_obu_data',
    '*',
    'turnuuid',
    'turnuuid',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_obu_data' AND include_on = '*' AND target_column_name = 'turnuuid'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_photos',
    '*',
    'dt',
    'dt',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_photos' AND include_on = '*' AND target_column_name = 'dt'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_photos',
    '*',
    'orig_id',
    'id',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_photos' AND include_on = '*' AND target_column_name = 'orig_id'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_photos',
    '*',
    'photo',
    'photo',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_photos' AND include_on = '*' AND target_column_name = 'photo'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_photos',
    '*',
    'prev_id',
    'prev_id',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_photos' AND include_on = '*' AND target_column_name = 'prev_id'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_photos',
    '*',
    'vehicleuuid',
    'vehicleuuid',
    1,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_photos' AND include_on = '*' AND target_column_name = 'vehicleuuid'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_removedvehicles',
    '*',
    'UUID',
    'UUID',
    1,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_removedvehicles' AND include_on = '*' AND target_column_name = 'UUID'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_removedvehicles',
    '*',
    'class',
    'class',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_removedvehicles' AND include_on = '*' AND target_column_name = 'class'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_removedvehicles',
    '*',
    'country',
    'country',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_removedvehicles' AND include_on = '*' AND target_column_name = 'country'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_removedvehicles',
    '*',
    'device_delete_vehicle',
    'device_delete_vehicle',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_removedvehicles' AND include_on = '*' AND target_column_name = 'device_delete_vehicle'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_removedvehicles',
    '*',
    'dt',
    'dt',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_removedvehicles' AND include_on = '*' AND target_column_name = 'dt'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_removedvehicles',
    '*',
    'lane',
    'lane',
    1,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_removedvehicles' AND include_on = '*' AND target_column_name = 'lane'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_removedvehicles',
    '*',
    'network',
    'network',
    1,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_removedvehicles' AND include_on = '*' AND target_column_name = 'network'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_removedvehicles',
    '*',
    'orig_id',
    'id',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_removedvehicles' AND include_on = '*' AND target_column_name = 'orig_id'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_removedvehicles',
    '*',
    'plaza',
    'plaza',
    1,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_removedvehicles' AND include_on = '*' AND target_column_name = 'plaza'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_removedvehicles',
    '*',
    'prev_id',
    'prev_id',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_removedvehicles' AND include_on = '*' AND target_column_name = 'prev_id'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_removedvehicles',
    '*',
    'society',
    'society',
    1,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_removedvehicles' AND include_on = '*' AND target_column_name = 'society'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_roaming_subscribers',
    '*',
    'Concession',
    'Concession',
    1,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_roaming_subscribers' AND include_on = '*' AND target_column_name = 'Concession'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_roaming_subscribers',
    '*',
    'Country',
    'Country',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_roaming_subscribers' AND include_on = '*' AND target_column_name = 'Country'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_roaming_subscribers',
    '*',
    'EFCContextMark',
    'EFCContextMark',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_roaming_subscribers' AND include_on = '*' AND target_column_name = 'EFCContextMark'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_roaming_subscribers',
    '*',
    'ETSProviderId',
    'ETSProviderId',
    1,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_roaming_subscribers' AND include_on = '*' AND target_column_name = 'ETSProviderId'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_roaming_subscribers',
    '*',
    'Expirydate',
    'Expirydate',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_roaming_subscribers' AND include_on = '*' AND target_column_name = 'Expirydate'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_roaming_subscribers',
    '*',
    'Lane',
    'Lane',
    1,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_roaming_subscribers' AND include_on = '*' AND target_column_name = 'Lane'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_roaming_subscribers',
    '*',
    'Network',
    'Network',
    1,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_roaming_subscribers' AND include_on = '*' AND target_column_name = 'Network'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_roaming_subscribers',
    '*',
    'ObuMediaType',
    'ObuMediaType',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_roaming_subscribers' AND include_on = '*' AND target_column_name = 'ObuMediaType'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_roaming_subscribers',
    '*',
    'PAN',
    'PAN',
    1,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_roaming_subscribers' AND include_on = '*' AND target_column_name = 'PAN'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_roaming_subscribers',
    '*',
    'Plaza',
    'Plaza',
    1,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_roaming_subscribers' AND include_on = '*' AND target_column_name = 'Plaza'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_roaming_subscribers',
    '*',
    'StatusColor',
    'StatusColor',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_roaming_subscribers' AND include_on = '*' AND target_column_name = 'StatusColor'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_roaming_subscribers',
    '*',
    'StatusInvalid',
    'StatusInvalid',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_roaming_subscribers' AND include_on = '*' AND target_column_name = 'StatusInvalid'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_roaming_subscribers',
    '*',
    'StatusSection',
    'StatusSection',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_roaming_subscribers' AND include_on = '*' AND target_column_name = 'StatusSection'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_roaming_subscribers',
    '*',
    'VehicleClass',
    'VehicleClass',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_roaming_subscribers' AND include_on = '*' AND target_column_name = 'VehicleClass'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_roaming_transactions',
    '*',
    'AuthenticationKeyResult',
    'AuthenticationKeyResult',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_roaming_transactions' AND include_on = '*' AND target_column_name = 'AuthenticationKeyResult'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_roaming_transactions',
    '*',
    'ChargePointId',
    'ChargePointId',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_roaming_transactions' AND include_on = '*' AND target_column_name = 'ChargePointId'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_roaming_transactions',
    '*',
    'ChargePointIdEntry',
    'ChargePointIdEntry',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_roaming_transactions' AND include_on = '*' AND target_column_name = 'ChargePointIdEntry'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_roaming_transactions',
    '*',
    'ChargedVehicleClass',
    'ChargedVehicleClass',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_roaming_transactions' AND include_on = '*' AND target_column_name = 'ChargedVehicleClass'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_roaming_transactions',
    '*',
    'DateTime',
    'DateTime',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_roaming_transactions' AND include_on = '*' AND target_column_name = 'DateTime'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_roaming_transactions',
    '*',
    'DateTimeEntry',
    'DateTimeEntry',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_roaming_transactions' AND include_on = '*' AND target_column_name = 'DateTimeEntry'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_roaming_transactions',
    '*',
    'EFCContextMark',
    'EFCContextMark',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_roaming_transactions' AND include_on = '*' AND target_column_name = 'EFCContextMark'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_roaming_transactions',
    '*',
    'ETSProviderId',
    'ETSProviderId',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_roaming_transactions' AND include_on = '*' AND target_column_name = 'ETSProviderId'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_roaming_transactions',
    '*',
    'ETSProvidersVersion',
    'ETSProvidersVersion',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_roaming_transactions' AND include_on = '*' AND target_column_name = 'ETSProvidersVersion'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_roaming_transactions',
    '*',
    'LaneId',
    'LaneId',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_roaming_transactions' AND include_on = '*' AND target_column_name = 'LaneId'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_roaming_transactions',
    '*',
    'LaneIdEntry',
    'LaneIdEntry',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_roaming_transactions' AND include_on = '*' AND target_column_name = 'LaneIdEntry'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_roaming_transactions',
    '*',
    'PaymentMeans',
    'PaymentMeans',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_roaming_transactions' AND include_on = '*' AND target_column_name = 'PaymentMeans'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_roaming_transactions',
    '*',
    'READDATA',
    'READDATA',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_roaming_transactions' AND include_on = '*' AND target_column_name = 'READDATA'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_roaming_transactions',
    '*',
    'RoamingSubscribersVersion',
    'RoamingSubscribersVersion',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_roaming_transactions' AND include_on = '*' AND target_column_name = 'RoamingSubscribersVersion'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_roaming_transactions',
    '*',
    'RoamingSubscribersVersionDelta',
    'RoamingSubscribersVersionDelta',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_roaming_transactions' AND include_on = '*' AND target_column_name = 'RoamingSubscribersVersionDelta'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_roaming_transactions',
    '*',
    'SectionId',
    'SectionId',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_roaming_transactions' AND include_on = '*' AND target_column_name = 'SectionId'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_roaming_transactions',
    '*',
    'TollChargerId',
    'TollChargerId',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_roaming_transactions' AND include_on = '*' AND target_column_name = 'TollChargerId'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_roaming_transactions',
    '*',
    'TransactionAmount',
    'TransactionAmount',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_roaming_transactions' AND include_on = '*' AND target_column_name = 'TransactionAmount'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_roaming_transactions',
    '*',
    'TransactionUUID',
    'TransactionUUID',
    1,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_roaming_transactions' AND include_on = '*' AND target_column_name = 'TransactionUUID'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_roaming_transactions',
    '*',
    'TypeofReading',
    'TypeofReading',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_roaming_transactions' AND include_on = '*' AND target_column_name = 'TypeofReading'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_roaming_transactions',
    '*',
    'VST',
    'VST',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_roaming_transactions' AND include_on = '*' AND target_column_name = 'VST'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_roaming_transactions',
    '*',
    'VehicleUUID',
    'VehicleUUID',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_roaming_transactions' AND include_on = '*' AND target_column_name = 'VehicleUUID'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_roaming_versions',
    '*',
    'DT',
    'DT',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_roaming_versions' AND include_on = '*' AND target_column_name = 'DT'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_roaming_versions',
    '*',
    'ETSProviderId',
    'ETSProviderId',
    1,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_roaming_versions' AND include_on = '*' AND target_column_name = 'ETSProviderId'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_roaming_versions',
    '*',
    'ETSProvidersVersion',
    'ETSProvidersVersion',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_roaming_versions' AND include_on = '*' AND target_column_name = 'ETSProvidersVersion'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_roaming_versions',
    '*',
    'RoamingSubscribersVersion',
    'RoamingSubscribersVersion',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_roaming_versions' AND include_on = '*' AND target_column_name = 'RoamingSubscribersVersion'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_roaming_versions',
    '*',
    'RoamingSubscribersVersionDelta',
    'RoamingSubscribersVersionDelta',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_roaming_versions' AND include_on = '*' AND target_column_name = 'RoamingSubscribersVersionDelta'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_staff_card',
    '*',
    'dt',
    'dt',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_staff_card' AND include_on = '*' AND target_column_name = 'dt'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_staff_card',
    '*',
    'exp_dt',
    'exp_dt',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_staff_card' AND include_on = '*' AND target_column_name = 'exp_dt'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_staff_card',
    '*',
    'id',
    'id',
    0,
    'identity',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_staff_card' AND include_on = '*' AND target_column_name = 'id'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_staff_card',
    '*',
    'issuerid',
    'issuerid',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_staff_card' AND include_on = '*' AND target_column_name = 'issuerid'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_staff_card',
    '*',
    'owner_id',
    'owner_id',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_staff_card' AND include_on = '*' AND target_column_name = 'owner_id'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_staff_card',
    '*',
    'pin',
    'pin',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_staff_card' AND include_on = '*' AND target_column_name = 'pin'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_staff_card',
    '*',
    'secu_level',
    'secu_level',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_staff_card' AND include_on = '*' AND target_column_name = 'secu_level'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_staff_card',
    '*',
    'serial_number',
    'serial_number',
    1,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_staff_card' AND include_on = '*' AND target_column_name = 'serial_number'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_staff_card',
    '*',
    'status',
    'status',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_staff_card' AND include_on = '*' AND target_column_name = 'status'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_staff_card',
    '*',
    'table_version',
    'table_version',
    1,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_staff_card' AND include_on = '*' AND target_column_name = 'table_version'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_subscribers',
    '*',
    'amount',
    'amount',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_subscribers' AND include_on = '*' AND target_column_name = 'amount'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_subscribers',
    '*',
    'blacklisted',
    'blacklisted',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_subscribers' AND include_on = '*' AND target_column_name = 'blacklisted'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_subscribers',
    '*',
    'expiry_dt',
    'expiry_dt',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_subscribers' AND include_on = '*' AND target_column_name = 'expiry_dt'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_subscribers',
    '*',
    'id',
    'id',
    1,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_subscribers' AND include_on = '*' AND target_column_name = 'id'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_subscribers',
    '*',
    'iin',
    'iin',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_subscribers' AND include_on = '*' AND target_column_name = 'iin'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_subscribers',
    '*',
    'insertl2_dt',
    'insertl2_dt',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_subscribers' AND include_on = '*' AND target_column_name = 'insertl2_dt'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_subscribers',
    '*',
    'journey_restriction_code',
    'journey_restriction_code',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_subscribers' AND include_on = '*' AND target_column_name = 'journey_restriction_code'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_subscribers',
    '*',
    'max_class_allowed',
    'max_class_allowed',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_subscribers' AND include_on = '*' AND target_column_name = 'max_class_allowed'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_subscribers',
    '*',
    'media',
    'media',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_subscribers' AND include_on = '*' AND target_column_name = 'media'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_subscribers',
    '*',
    'media_uid',
    'media_uid',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_subscribers' AND include_on = '*' AND target_column_name = 'media_uid'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_subscribers',
    '*',
    'pan',
    'pan',
    1,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_subscribers' AND include_on = '*' AND target_column_name = 'pan'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_subscribers',
    '*',
    'product_code',
    'product_code',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_subscribers' AND include_on = '*' AND target_column_name = 'product_code'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_subscribers',
    '*',
    'product_type',
    'product_type',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_subscribers' AND include_on = '*' AND target_column_name = 'product_type'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_subscribers',
    '*',
    'table_version',
    'table_version',
    1,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_subscribers' AND include_on = '*' AND target_column_name = 'table_version'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_subscribers',
    '*',
    'validity_dt',
    'validity_dt',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_subscribers' AND include_on = '*' AND target_column_name = 'validity_dt'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_transactions',
    '*',
    'UUID',
    'UUID',
    1,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_transactions' AND include_on = '*' AND target_column_name = 'UUID'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_transactions',
    '*',
    'anpr_id',
    'anpr_id',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_transactions' AND include_on = '*' AND target_column_name = 'anpr_id'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_transactions',
    '*',
    'auth_number',
    'auth_number',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_transactions' AND include_on = '*' AND target_column_name = 'auth_number'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_transactions',
    '*',
    'balance_after',
    'balance_after',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_transactions' AND include_on = '*' AND target_column_name = 'balance_after'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_transactions',
    '*',
    'balance_before',
    'balance_before',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_transactions' AND include_on = '*' AND target_column_name = 'balance_before'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_transactions',
    '*',
    'card_id',
    'card_id',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_transactions' AND include_on = '*' AND target_column_name = 'card_id'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_transactions',
    '*',
    'country',
    'country',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_transactions' AND include_on = '*' AND target_column_name = 'country'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_transactions',
    '*',
    'device_add_vehicle',
    'device_add_vehicle',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_transactions' AND include_on = '*' AND target_column_name = 'device_add_vehicle'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_transactions',
    '*',
    'device_set_class',
    'device_set_class',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_transactions' AND include_on = '*' AND target_column_name = 'device_set_class'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_transactions',
    '*',
    'dt',
    'dt',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_transactions' AND include_on = '*' AND target_column_name = 'dt'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_transactions',
    '*',
    'entry_dt',
    'entry_dt',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_transactions' AND include_on = '*' AND target_column_name = 'entry_dt'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_transactions',
    '*',
    'entry_lane',
    'entry_lane',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_transactions' AND include_on = '*' AND target_column_name = 'entry_lane'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_transactions',
    '*',
    'entry_plaza',
    'entry_plaza',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_transactions' AND include_on = '*' AND target_column_name = 'entry_plaza'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_transactions',
    '*',
    'fare',
    'fare',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_transactions' AND include_on = '*' AND target_column_name = 'fare'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_transactions',
    '*',
    'fare_table_version',
    'fare_table_version',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_transactions' AND include_on = '*' AND target_column_name = 'fare_table_version'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_transactions',
    '*',
    'fare_type',
    'fare_type',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_transactions' AND include_on = '*' AND target_column_name = 'fare_type'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_transactions',
    '*',
    'insertl1_dt',
    'insertl1_dt',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_transactions' AND include_on = '*' AND target_column_name = 'insertl1_dt'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_transactions',
    '*',
    'iou_number',
    'iou_number',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_transactions' AND include_on = '*' AND target_column_name = 'iou_number'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_transactions',
    '*',
    'lane',
    'lane',
    1,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_transactions' AND include_on = '*' AND target_column_name = 'lane'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_transactions',
    '*',
    'lane_mode',
    'lane_mode',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_transactions' AND include_on = '*' AND target_column_name = 'lane_mode'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_transactions',
    '*',
    'modulation_code',
    'modulation_code',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_transactions' AND include_on = '*' AND target_column_name = 'modulation_code'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_transactions',
    '*',
    'modulation_table_version',
    'modulation_table_version',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_transactions' AND include_on = '*' AND target_column_name = 'modulation_table_version'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_transactions',
    '*',
    'mop_expires',
    'mop_expires',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_transactions' AND include_on = '*' AND target_column_name = 'mop_expires'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_transactions',
    '*',
    'mop_number',
    'mop_number',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_transactions' AND include_on = '*' AND target_column_name = 'mop_number'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_transactions',
    '*',
    'mop_observ_code',
    'mop_observ_code',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_transactions' AND include_on = '*' AND target_column_name = 'mop_observ_code'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_transactions',
    '*',
    'mop_type',
    'mop_type',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_transactions' AND include_on = '*' AND target_column_name = 'mop_type'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_transactions',
    '*',
    'network',
    'network',
    1,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_transactions' AND include_on = '*' AND target_column_name = 'network'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_transactions',
    '*',
    'operatorid',
    'operatorid',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_transactions' AND include_on = '*' AND target_column_name = 'operatorid'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_transactions',
    '*',
    'orig_id',
    'id',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_transactions' AND include_on = '*' AND target_column_name = 'orig_id'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_transactions',
    '*',
    'pasage_observ_code',
    'pasage_observ_code',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_transactions' AND include_on = '*' AND target_column_name = 'pasage_observ_code'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_transactions',
    '*',
    'passage_type',
    'passage_type',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_transactions' AND include_on = '*' AND target_column_name = 'passage_type'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_transactions',
    '*',
    'plaza',
    'plaza',
    1,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_transactions' AND include_on = '*' AND target_column_name = 'plaza'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_transactions',
    '*',
    'post_classification',
    'post_classification',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_transactions' AND include_on = '*' AND target_column_name = 'post_classification'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_transactions',
    '*',
    'pre_classification',
    'pre_classification',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_transactions' AND include_on = '*' AND target_column_name = 'pre_classification'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_transactions',
    '*',
    'prev_id',
    'prev_id',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_transactions' AND include_on = '*' AND target_column_name = 'prev_id'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_transactions',
    '*',
    'receipt_number',
    'receipt_number',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_transactions' AND include_on = '*' AND target_column_name = 'receipt_number'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_transactions',
    '*',
    'recognition_time',
    'recognition_time',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_transactions' AND include_on = '*' AND target_column_name = 'recognition_time'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_transactions',
    '*',
    'recognized_plate',
    'recognized_plate',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_transactions' AND include_on = '*' AND target_column_name = 'recognized_plate'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_transactions',
    '*',
    'response_code',
    'response_code',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_transactions' AND include_on = '*' AND target_column_name = 'response_code'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_transactions',
    '*',
    'rrn',
    'rrn',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_transactions' AND include_on = '*' AND target_column_name = 'rrn'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_transactions',
    '*',
    'society',
    'society',
    1,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_transactions' AND include_on = '*' AND target_column_name = 'society'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_transactions',
    '*',
    'start_payment_dt',
    'start_payment_dt',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_transactions' AND include_on = '*' AND target_column_name = 'start_payment_dt'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_transactions',
    '*',
    'terminal_id',
    'terminal_id',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_transactions' AND include_on = '*' AND target_column_name = 'terminal_id'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_transactions',
    '*',
    'transaction_count',
    'transaction_count',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_transactions' AND include_on = '*' AND target_column_name = 'transaction_count'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_transactions',
    '*',
    'turnuuid',
    'turnuuid',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_transactions' AND include_on = '*' AND target_column_name = 'turnuuid'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_transactions',
    '*',
    'vehicle_class',
    'vehicle_class',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_transactions' AND include_on = '*' AND target_column_name = 'vehicle_class'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_transactions',
    '*',
    'vehicleuuid',
    'vehicleuuid',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_transactions' AND include_on = '*' AND target_column_name = 'vehicleuuid'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_transactions_ex',
    '*',
    'UUID',
    'UUID',
    1,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_transactions_ex' AND include_on = '*' AND target_column_name = 'UUID'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_transactions_ex',
    '*',
    'eklz',
    'eklz',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_transactions_ex' AND include_on = '*' AND target_column_name = 'eklz'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_transactions_ex',
    '*',
    'kkm',
    'kkm',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_transactions_ex' AND include_on = '*' AND target_column_name = 'kkm'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_transactions_ex',
    '*',
    'rse',
    'rse',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_transactions_ex' AND include_on = '*' AND target_column_name = 'rse'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_turn_report',
    '*',
    'UUID',
    'UUID',
    1,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_turn_report' AND include_on = '*' AND target_column_name = 'UUID'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_turn_report',
    '*',
    'bd_money',
    'bd_money',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_turn_report' AND include_on = '*' AND target_column_name = 'bd_money'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_turn_report',
    '*',
    'begin_money',
    'begin_money',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_turn_report' AND include_on = '*' AND target_column_name = 'begin_money'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_turn_report',
    '*',
    'cash',
    'cash',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_turn_report' AND include_on = '*' AND target_column_name = 'cash'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_turn_report',
    '*',
    'cash_receipt_count',
    'cash_receipt_count',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_turn_report' AND include_on = '*' AND target_column_name = 'cash_receipt_count'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_turn_report',
    '*',
    'cash_return',
    'cash_return',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_turn_report' AND include_on = '*' AND target_column_name = 'cash_return'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_turn_report',
    '*',
    'cash_return_count',
    'cash_return_count',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_turn_report' AND include_on = '*' AND target_column_name = 'cash_return_count'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_turn_report',
    '*',
    'country',
    'country',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_turn_report' AND include_on = '*' AND target_column_name = 'country'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_turn_report',
    '*',
    'ctape_count',
    'ctape_count',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_turn_report' AND include_on = '*' AND target_column_name = 'ctape_count'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_turn_report',
    '*',
    'dt_close',
    'dt_close',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_turn_report' AND include_on = '*' AND target_column_name = 'dt_close'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_turn_report',
    '*',
    'dt_open',
    'dt_open',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_turn_report' AND include_on = '*' AND target_column_name = 'dt_open'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_turn_report',
    '*',
    'dt_operday',
    'dt_operday',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_turn_report' AND include_on = '*' AND target_column_name = 'dt_operday'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_turn_report',
    '*',
    'end_money',
    'end_money',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_turn_report' AND include_on = '*' AND target_column_name = 'end_money'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_turn_report',
    '*',
    'first_recpt_num',
    'first_recpt_num',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_turn_report' AND include_on = '*' AND target_column_name = 'first_recpt_num'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_turn_report',
    '*',
    'fisc_cash',
    'fisc_cash',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_turn_report' AND include_on = '*' AND target_column_name = 'fisc_cash'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_turn_report',
    '*',
    'fisc_cash_return',
    'fisc_cash_return',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_turn_report' AND include_on = '*' AND target_column_name = 'fisc_cash_return'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_turn_report',
    '*',
    'fisc_money',
    'fisc_money',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_turn_report' AND include_on = '*' AND target_column_name = 'fisc_money'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_turn_report',
    '*',
    'fisc_noncash',
    'fisc_noncash',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_turn_report' AND include_on = '*' AND target_column_name = 'fisc_noncash'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_turn_report',
    '*',
    'fisc_noncash_return',
    'fisc_noncash_return',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_turn_report' AND include_on = '*' AND target_column_name = 'fisc_noncash_return'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_turn_report',
    '*',
    'lane',
    'lane',
    1,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_turn_report' AND include_on = '*' AND target_column_name = 'lane'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_turn_report',
    '*',
    'last_recpt_num',
    'last_recpt_num',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_turn_report' AND include_on = '*' AND target_column_name = 'last_recpt_num'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_turn_report',
    '*',
    'network',
    'network',
    1,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_turn_report' AND include_on = '*' AND target_column_name = 'network'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_turn_report',
    '*',
    'noncash',
    'noncash',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_turn_report' AND include_on = '*' AND target_column_name = 'noncash'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_turn_report',
    '*',
    'noncash_receipt_count',
    'noncash_receipt_count',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_turn_report' AND include_on = '*' AND target_column_name = 'noncash_receipt_count'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_turn_report',
    '*',
    'noncash_return',
    'noncash_return',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_turn_report' AND include_on = '*' AND target_column_name = 'noncash_return'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_turn_report',
    '*',
    'noncash_return_count',
    'noncash_return_count',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_turn_report' AND include_on = '*' AND target_column_name = 'noncash_return_count'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_turn_report',
    '*',
    'orig_id',
    'id',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_turn_report' AND include_on = '*' AND target_column_name = 'orig_id'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_turn_report',
    '*',
    'passage_count',
    'passage_count',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_turn_report' AND include_on = '*' AND target_column_name = 'passage_count'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_turn_report',
    '*',
    'plaza',
    'plaza',
    1,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_turn_report' AND include_on = '*' AND target_column_name = 'plaza'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_turn_report',
    '*',
    'prev_id',
    'prev_id',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_turn_report' AND include_on = '*' AND target_column_name = 'prev_id'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_turn_report',
    '*',
    'society',
    'society',
    1,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_turn_report' AND include_on = '*' AND target_column_name = 'society'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_turn_report',
    '*',
    'total_receipt_count',
    'total_receipt_count',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_turn_report' AND include_on = '*' AND target_column_name = 'total_receipt_count'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_turn_report',
    '*',
    'turn_number',
    'turn_number',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_turn_report' AND include_on = '*' AND target_column_name = 'turn_number'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_turn_report',
    '*',
    'turnbegin_cash',
    'turnbegin_cash',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_turn_report' AND include_on = '*' AND target_column_name = 'turnbegin_cash'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_turn_report',
    '*',
    'turnbegin_noncash',
    'turnbegin_noncash',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_turn_report' AND include_on = '*' AND target_column_name = 'turnbegin_noncash'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_turn_report',
    '*',
    'turnbegin_return_cash',
    'turnbegin_return_cash',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_turn_report' AND include_on = '*' AND target_column_name = 'turnbegin_return_cash'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_turn_report',
    '*',
    'turnbegin_return_noncash',
    'turnbegin_return_noncash',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_turn_report' AND include_on = '*' AND target_column_name = 'turnbegin_return_noncash'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_turn_report_ex',
    '*',
    'UUID',
    'UUID',
    1,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_turn_report_ex' AND include_on = '*' AND target_column_name = 'UUID'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_turn_report_ex',
    '*',
    'eklz',
    'eklz',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_turn_report_ex' AND include_on = '*' AND target_column_name = 'eklz'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_turn_report_ex',
    '*',
    'kkm',
    'kkm',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_turn_report_ex' AND include_on = '*' AND target_column_name = 'kkm'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_turn_report_ex',
    '*',
    'zreport_no',
    'zreport_no',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_turn_report_ex' AND include_on = '*' AND target_column_name = 'zreport_no'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_turns',
    '*',
    'UUID',
    'UUID',
    1,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_turns' AND include_on = '*' AND target_column_name = 'UUID'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_turns',
    '*',
    'begin_money',
    'begin_money',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_turns' AND include_on = '*' AND target_column_name = 'begin_money'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_turns',
    '*',
    'begindt',
    'begindt',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_turns' AND include_on = '*' AND target_column_name = 'begindt'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_turns',
    '*',
    'country',
    'country',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_turns' AND include_on = '*' AND target_column_name = 'country'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_turns',
    '*',
    'dt',
    'dt',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_turns' AND include_on = '*' AND target_column_name = 'dt'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_turns',
    '*',
    'first_recpt_num',
    'first_recpt_num',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_turns' AND include_on = '*' AND target_column_name = 'first_recpt_num'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_turns',
    '*',
    'lane',
    'lane',
    1,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_turns' AND include_on = '*' AND target_column_name = 'lane'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_turns',
    '*',
    'lane_mode',
    'lane_mode',
    1,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_turns' AND include_on = '*' AND target_column_name = 'lane_mode'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_turns',
    '*',
    'network',
    'network',
    1,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_turns' AND include_on = '*' AND target_column_name = 'network'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_turns',
    '*',
    'operatorid',
    'operatorid',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_turns' AND include_on = '*' AND target_column_name = 'operatorid'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_turns',
    '*',
    'orig_id',
    'id',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_turns' AND include_on = '*' AND target_column_name = 'orig_id'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_turns',
    '*',
    'plaza',
    'plaza',
    1,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_turns' AND include_on = '*' AND target_column_name = 'plaza'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_turns',
    '*',
    'prev_id',
    'prev_id',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_turns' AND include_on = '*' AND target_column_name = 'prev_id'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_turns',
    '*',
    'society',
    'society',
    1,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_turns' AND include_on = '*' AND target_column_name = 'society'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_turns',
    '*',
    'state',
    'state',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_turns' AND include_on = '*' AND target_column_name = 'state'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_transactions',
    '*',
    'device_id',
    'device_id',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_transactions' AND include_on = '*' AND target_column_name = 'device_id'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_turn_report_ex',
    '*',
    'fiscal_sign',
    'fiscal_sign',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_turn_report_ex' AND include_on = '*' AND target_column_name = 'fiscal_sign'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_turn_report_ex',
    '*',
    'fd_not_sent_dt',
    'fd_not_sent_dt',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_turn_report_ex' AND include_on = '*' AND target_column_name = 'fd_not_sent_dt'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_turn_report_ex',
    '*',
    'fd_number',
    'fd_number',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_turn_report_ex' AND include_on = '*' AND target_column_name = 'fd_number'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_turn_report_ex',
    '*',
    'fd_not_sent_first_index',
    'fd_not_sent_first_index',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_turn_report_ex' AND include_on = '*' AND target_column_name = 'fd_not_sent_first_index'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_turn_report_ex',
    '*',
    'fd_not_sent_count',
    'fd_not_sent_count',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_turn_report_ex' AND include_on = '*' AND target_column_name = 'fd_not_sent_count'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_turn_report_ex',
    '*',
    'fd_count',
    'fd_count',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_turn_report_ex' AND include_on = '*' AND target_column_name = 'fd_count'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_turn_report_ex',
    '*',
    'non_nullable_end_incoming',
    'non_nullable_end_incoming',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_turn_report_ex' AND include_on = '*' AND target_column_name = 'non_nullable_end_incoming'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_turn_report_ex',
    '*',
    'non_nullable_begin_incoming',
    'non_nullable_begin_incoming',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_turn_report_ex' AND include_on = '*' AND target_column_name = 'non_nullable_begin_incoming'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_transactions_ex',
    '*',
    'nfd',
    'nfd',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_transactions_ex' AND include_on = '*' AND target_column_name = 'nfd'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_turn_report_ex',
    '*',
    'device_id',
    'device_id',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_turn_report_ex' AND include_on = '*' AND target_column_name = 'device_id'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_turn_report',
    '*',
    'device_id',
    'device_id',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_turn_report' AND include_on = '*' AND target_column_name = 'device_id'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_turns',
    '*',
    'device_id',
    'device_id',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_turns' AND include_on = '*' AND target_column_name = 'device_id'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_transaction_items',
    '*',
    'uuid',
    'uuid',
    1,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_transaction_items' AND include_on = '*' AND target_column_name = 'uuid'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_transaction_items',
    '*',
    'vehicleuuid',
    'vehicleuuid',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_transaction_items' AND include_on = '*' AND target_column_name = 'vehicleuuid'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_transaction_items',
    '*',
    'plate',
    'plate',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_transaction_items' AND include_on = '*' AND target_column_name = 'plate'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_transaction_items',
    '*',
    'fare',
    'fare',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_transaction_items' AND include_on = '*' AND target_column_name = 'fare'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_transaction_items',
    '*',
    'vehicle_class',
    'vehicle_class',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_transaction_items' AND include_on = '*' AND target_column_name = 'vehicle_class'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_transaction_items',
    '*',
    'seq_number',
    'seq_number',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_transaction_items' AND include_on = '*' AND target_column_name = 'seq_number'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_transaction_items',
    '*',
    'ext_data',
    'ext_data',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_transaction_items' AND include_on = '*' AND target_column_name = 'ext_data'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_transaction_items',
    '*',
    'insertl1_dt',
    'insertl1_dt',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_transaction_items' AND include_on = '*' AND target_column_name = 'insertl1_dt'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_transaction_items',
    '*',
    'is_tractor_truck',
    'is_tractor_truck',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_transaction_items' AND include_on = '*' AND target_column_name = 'is_tractor_truck'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_turn_report',
    '*',
    'operatorid',
    'operatorid',
    0,
    'copy',
    null,
    1,
    null,
    'Vlasov',
    null,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_turn_report' AND include_on = '*' AND target_column_name = 'operatorid'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_grnz',
    '*',
    'is_back',
    'is_back',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_grnz' AND include_on = '*' AND target_column_name = 'is_back'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_grnz',
    '*',
    'country',
    'country',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_grnz' AND include_on = '*' AND target_column_name = 'country'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_grnz',
    '*',
    'reliability',
    'reliability',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_grnz' AND include_on = '*' AND target_column_name = 'reliability'
);

INSERT INTO sym_transform_column (
    transform_id,
    include_on,
    target_column_name,
    source_column_name,
    pk,
    transform_type,
    transform_expression,
    transform_order,
    create_time,
    last_update_by,
    last_update_time,
    description
)
SELECT
    'tr_photos',
    '*',
    'type',
    'type',
    0,
    'copy',
    null,
    1,
    SYSDATE,
    'vlasov',
    SYSDATE,
    null
FROM dual
WHERE NOT EXISTS (
    SELECT 1 FROM sym_transform_column WHERE transform_id = 'tr_photos' AND include_on = '*' AND target_column_name = 'type'
);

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
