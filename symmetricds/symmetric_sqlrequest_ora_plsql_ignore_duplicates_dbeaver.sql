-- Исправленный вариант для Oracle / DBeaver / SQL Developer.
-- Логика: каждая вставка выполняется отдельно.
-- Если строка уже существует и возникает DUP_VAL_ON_INDEX, ошибка игнорируется.
-- Остальные ошибки, например FK/ORA-00942/ORA-01722, НЕ скрываются.
-- Запуск в DBeaver: Alt+X / Execute SQL Script, не Ctrl+Enter.

-- INSERT #1
BEGIN
    INSERT INTO sym_node_group (node_group_id, description, create_time, last_update_by, last_update_time) VALUES ('level2', 'Level SVP2', SYSDATE, 'vlasov', SYSDATE)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #2
BEGIN
    INSERT INTO sym_node_group (node_group_id, description, create_time, last_update_by, last_update_time) VALUES ('level1', 'Level LC', SYSDATE, 'vlasov', SYSDATE)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #3
BEGIN
    INSERT INTO sym_node_group_link (source_node_group_id, target_node_group_id, data_event_action, sync_config_enabled, is_reversible, create_time, last_update_by, last_update_time) VALUES ('level1', 'level2', 'P', 1, 0, SYSDATE, 'vlasov', SYSDATE)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #4
BEGIN
    INSERT INTO sym_node_group_link (source_node_group_id, target_node_group_id, data_event_action, sync_config_enabled, is_reversible, create_time, last_update_by, last_update_time) VALUES ('level2', 'level1', 'W', 1, 0, SYSDATE, 'vlasov', SYSDATE)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #5
BEGIN
    INSERT INTO sym_router (router_id, target_catalog_name, target_schema_name, target_table_name, source_node_group_id, target_node_group_id, router_type, router_expression, sync_on_update, sync_on_insert, sync_on_delete, use_source_catalog_schema, create_time, last_update_by, last_update_time, description)
    VALUES ('1_2_identity', null, null, null, 'level1', 'level2', 'default', null, 1, 1, 1, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #6
BEGIN
    INSERT INTO sym_router (router_id, target_catalog_name, target_schema_name, target_table_name, source_node_group_id, target_node_group_id, router_type, router_expression, sync_on_update, sync_on_insert, sync_on_delete, use_source_catalog_schema, create_time, last_update_by, last_update_time, description)
    VALUES ('2_1_identity', null, null, null, 'level2', 'level1', 'default', null, 1, 1, 1, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #7
BEGIN
    INSERT INTO sym_channel (channel_id, processing_order, max_batch_size, max_batch_to_send, max_data_to_route, extract_period_millis, enabled, use_old_data_to_route, use_row_data_to_route, use_pk_data_to_route, reload_flag, file_sync_flag, contains_big_lob, batch_algorithm, data_loader_type, description, queue, max_network_kbps, data_event_action, create_time, last_update_by, last_update_time) VALUES ('alarms', 1, 100000, 60, 100000, 0, 1, 1, 1, 1, 0, 0, 0, 'default', 'default', 'alarms from lane', 'default', 0.000, null, SYSDATE, 'vlasov', SYSDATE)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #8
BEGIN
    INSERT INTO sym_channel (channel_id, processing_order, max_batch_size, max_batch_to_send, max_data_to_route, extract_period_millis, enabled, use_old_data_to_route, use_row_data_to_route, use_pk_data_to_route, reload_flag, file_sync_flag, contains_big_lob, batch_algorithm, data_loader_type, description, queue, max_network_kbps, data_event_action, create_time, last_update_by, last_update_time) VALUES ('codes', 1, 100000, 60, 100000, 0, 1, 1, 1, 1, 0, 0, 0, 'default', 'default', 'constant data from level2', 'default', 0.000, null, SYSDATE, 'vlasov', SYSDATE)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #9
BEGIN
    INSERT INTO sym_channel (channel_id, processing_order, max_batch_size, max_batch_to_send, max_data_to_route, extract_period_millis, enabled, use_old_data_to_route, use_row_data_to_route, use_pk_data_to_route, reload_flag, file_sync_flag, contains_big_lob, batch_algorithm, data_loader_type, description, queue, max_network_kbps, data_event_action, create_time, last_update_by, last_update_time) VALUES ('config', 0, 2000, 100, 10000, 0, 1, 1, 1, 1, 0, 0, 1, 'default', 'default', null, 'default', 0.000, null, SYSDATE, 'vlasov', SYSDATE)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #10
BEGIN
    INSERT INTO sym_channel (channel_id, processing_order, max_batch_size, max_batch_to_send, max_data_to_route, extract_period_millis, enabled, use_old_data_to_route, use_row_data_to_route, use_pk_data_to_route, reload_flag, file_sync_flag, contains_big_lob, batch_algorithm, data_loader_type, description, queue, max_network_kbps, data_event_action, create_time, last_update_by, last_update_time) VALUES ('counters', 1, 100000, 60, 100000, 0, 1, 1, 1, 1, 0, 0, 0, 'default', 'default', 'counters from lane', 'default', 0.000, null, SYSDATE, 'vlasov', SYSDATE)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #11
BEGIN
    INSERT INTO sym_channel (channel_id, processing_order, max_batch_size, max_batch_to_send, max_data_to_route, extract_period_millis, enabled, use_old_data_to_route, use_row_data_to_route, use_pk_data_to_route, reload_flag, file_sync_flag, contains_big_lob, batch_algorithm, data_loader_type, description, queue, max_network_kbps, data_event_action, create_time, last_update_by, last_update_time) VALUES ('default', 99999, 1000, 100, 10000, 0, 1, 1, 1, 1, 0, 0, 0, 'default', 'default', null, 'default', 0.000, null, SYSDATE, 'vlasov', SYSDATE)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #12
BEGIN
    INSERT INTO sym_channel (channel_id, processing_order, max_batch_size, max_batch_to_send, max_data_to_route, extract_period_millis, enabled, use_old_data_to_route, use_row_data_to_route, use_pk_data_to_route, reload_flag, file_sync_flag, contains_big_lob, batch_algorithm, data_loader_type, description, queue, max_network_kbps, data_event_action, create_time, last_update_by, last_update_time) VALUES ('dynamic', 99999, 1000, 100, 10000, 0, 1, 1, 1, 1, 0, 0, 0, 'default', 'default', null, 'default', 0.000, null, SYSDATE, 'vlasov', SYSDATE)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #13
BEGIN
    INSERT INTO sym_channel (channel_id, processing_order, max_batch_size, max_batch_to_send, max_data_to_route, extract_period_millis, enabled, use_old_data_to_route, use_row_data_to_route, use_pk_data_to_route, reload_flag, file_sync_flag, contains_big_lob, batch_algorithm, data_loader_type, description, queue, max_network_kbps, data_event_action, create_time, last_update_by, last_update_time) VALUES ('filesync', 3, 100, 100, 10000, 0, 1, 1, 1, 1, 0, 1, 0, 'nontransactional', 'default', null, 'default', 0.000, null, SYSDATE, 'vlasov', SYSDATE)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #14
BEGIN
    INSERT INTO sym_channel (channel_id, processing_order, max_batch_size, max_batch_to_send, max_data_to_route, extract_period_millis, enabled, use_old_data_to_route, use_row_data_to_route, use_pk_data_to_route, reload_flag, file_sync_flag, contains_big_lob, batch_algorithm, data_loader_type, description, queue, max_network_kbps, data_event_action, create_time, last_update_by, last_update_time) VALUES ('filesync_reload', 1, 10000, 100, 10000, 0, 1, 1, 1, 1, 1, 1, 0, 'nontransactional', 'default', null, 'default', 0.000, null, SYSDATE, 'vlasov', SYSDATE)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #15
BEGIN
    INSERT INTO sym_channel (channel_id, processing_order, max_batch_size, max_batch_to_send, max_data_to_route, extract_period_millis, enabled, use_old_data_to_route, use_row_data_to_route, use_pk_data_to_route, reload_flag, file_sync_flag, contains_big_lob, batch_algorithm, data_loader_type, description, queue, max_network_kbps, data_event_action, create_time, last_update_by, last_update_time) VALUES ('heartbeat', 2, 100, 100, 10000, 0, 1, 1, 1, 1, 0, 0, 0, 'default', 'default', null, 'default', 0.000, null, SYSDATE, 'vlasov', SYSDATE)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #16
BEGIN
    INSERT INTO sym_channel (channel_id, processing_order, max_batch_size, max_batch_to_send, max_data_to_route, extract_period_millis, enabled, use_old_data_to_route, use_row_data_to_route, use_pk_data_to_route, reload_flag, file_sync_flag, contains_big_lob, batch_algorithm, data_loader_type, description, queue, max_network_kbps, data_event_action, create_time, last_update_by, last_update_time) VALUES ('journeys', 1, 100000, 60, 100000, 0, 1, 1, 1, 1, 0, 0, 0, 'default', 'default', 'journeys information', 'default', 0.000, null, SYSDATE, 'vlasov', SYSDATE)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #17
BEGIN
    INSERT INTO sym_channel (channel_id, processing_order, max_batch_size, max_batch_to_send, max_data_to_route, extract_period_millis, enabled, use_old_data_to_route, use_row_data_to_route, use_pk_data_to_route, reload_flag, file_sync_flag, contains_big_lob, batch_algorithm, data_loader_type, description, queue, max_network_kbps, data_event_action, create_time, last_update_by, last_update_time) VALUES ('monitor', 2, 100, 100, 500000, 0, 1, 1, 1, 1, 0, 0, 1, 'default', 'default', null, 'default', 0.000, null, SYSDATE, 'vlasov', SYSDATE)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #18
BEGIN
    INSERT INTO sym_channel (channel_id, processing_order, max_batch_size, max_batch_to_send, max_data_to_route, extract_period_millis, enabled, use_old_data_to_route, use_row_data_to_route, use_pk_data_to_route, reload_flag, file_sync_flag, contains_big_lob, batch_algorithm, data_loader_type, description, queue, max_network_kbps, data_event_action, create_time, last_update_by, last_update_time) VALUES ('obe', 1, 100000, 60, 100000, 0, 1, 1, 1, 1, 0, 0, 0, 'default', 'default', 'obe information', 'default', 0.000, null, SYSDATE, 'vlasov', SYSDATE)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #19
BEGIN
    INSERT INTO sym_channel (channel_id, processing_order, max_batch_size, max_batch_to_send, max_data_to_route, extract_period_millis, enabled, use_old_data_to_route, use_row_data_to_route, use_pk_data_to_route, reload_flag, file_sync_flag, contains_big_lob, batch_algorithm, data_loader_type, description, queue, max_network_kbps, data_event_action, create_time, last_update_by, last_update_time) VALUES ('parameters', 1, 100000, 60, 100000, 0, 1, 1, 1, 1, 0, 0, 0, 'default', 'default', 'lane parameters', 'default', 0.000, null, SYSDATE, 'vlasov', SYSDATE)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #20
BEGIN
    INSERT INTO sym_channel (channel_id, processing_order, max_batch_size, max_batch_to_send, max_data_to_route, extract_period_millis, enabled, use_old_data_to_route, use_row_data_to_route, use_pk_data_to_route, reload_flag, file_sync_flag, contains_big_lob, batch_algorithm, data_loader_type, description, queue, max_network_kbps, data_event_action, create_time, last_update_by, last_update_time) VALUES ('photos', 1, 10, 10, 50, 0, 1, 0, 1, 1, 0, 0, 1, 'nontransactional', 'default', 'photos', 'default', 0.000, null, SYSDATE, 'vlasov', SYSDATE)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #21
BEGIN
    INSERT INTO sym_channel (channel_id, processing_order, max_batch_size, max_batch_to_send, max_data_to_route, extract_period_millis, enabled, use_old_data_to_route, use_row_data_to_route, use_pk_data_to_route, reload_flag, file_sync_flag, contains_big_lob, batch_algorithm, data_loader_type, description, queue, max_network_kbps, data_event_action, create_time, last_update_by, last_update_time) VALUES ('plates', 1, 100, 1000, 100000, 0, 1, 1, 1, 1, 0, 0, 0, 'default', 'default', 'blacklisted plates', 'default', 0.000, null, SYSDATE, 'vlasov', SYSDATE)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #22
BEGIN
    INSERT INTO sym_channel (channel_id, processing_order, max_batch_size, max_batch_to_send, max_data_to_route, extract_period_millis, enabled, use_old_data_to_route, use_row_data_to_route, use_pk_data_to_route, reload_flag, file_sync_flag, contains_big_lob, batch_algorithm, data_loader_type, description, queue, max_network_kbps, data_event_action, create_time, last_update_by, last_update_time) VALUES ('reload', 1, 10000, 1, 10000, 0, 1, 1, 1, 1, 1, 0, 0, 'default', 'default', null, 'default', 0.000, null, SYSDATE, 'vlasov', SYSDATE)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #23
BEGIN
    INSERT INTO sym_channel (channel_id, processing_order, max_batch_size, max_batch_to_send, max_data_to_route, extract_period_millis, enabled, use_old_data_to_route, use_row_data_to_route, use_pk_data_to_route, reload_flag, file_sync_flag, contains_big_lob, batch_algorithm, data_loader_type, description, queue, max_network_kbps, data_event_action, create_time, last_update_by, last_update_time) VALUES ('reports', 1, 500, 500, 5000, 0, 1, 1, 1, 1, 0, 0, 0, 'nontransactional', 'default', 'fiscal reports data from lane', 'default', 0.000, null, SYSDATE, 'vlasov', SYSDATE)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #24
BEGIN
    INSERT INTO sym_channel (channel_id, processing_order, max_batch_size, max_batch_to_send, max_data_to_route, extract_period_millis, enabled, use_old_data_to_route, use_row_data_to_route, use_pk_data_to_route, reload_flag, file_sync_flag, contains_big_lob, batch_algorithm, data_loader_type, description, queue, max_network_kbps, data_event_action, create_time, last_update_by, last_update_time) VALUES ('roaming_lists', 1, 2000000, 20, 2000000, 0, 1, 0, 0, 1, 0, 0, 0, 'default', 'default', 'roaming lists from L3', 'default', 0.000, null, SYSDATE, 'vlasov', SYSDATE)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #25
BEGIN
    INSERT INTO sym_channel (channel_id, processing_order, max_batch_size, max_batch_to_send, max_data_to_route, extract_period_millis, enabled, use_old_data_to_route, use_row_data_to_route, use_pk_data_to_route, reload_flag, file_sync_flag, contains_big_lob, batch_algorithm, data_loader_type, description, queue, max_network_kbps, data_event_action, create_time, last_update_by, last_update_time) VALUES ('roaming_trans', 1, 50, 500, 10000, 0, 1, 1, 1, 1, 0, 0, 0, 'default', 'default', 'roaming transactional data from lane', 'default', 0.000, null, SYSDATE, 'vlasov', SYSDATE)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #26
BEGIN
    INSERT INTO sym_channel (channel_id, processing_order, max_batch_size, max_batch_to_send, max_data_to_route, extract_period_millis, enabled, use_old_data_to_route, use_row_data_to_route, use_pk_data_to_route, reload_flag, file_sync_flag, contains_big_lob, batch_algorithm, data_loader_type, description, queue, max_network_kbps, data_event_action, create_time, last_update_by, last_update_time) VALUES ('staff', 1, 100000, 60, 100000, 0, 1, 1, 1, 1, 0, 0, 0, 'default', 'default', 'staff data from level2', 'default', 0.000, null, SYSDATE, 'vlasov', SYSDATE)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #27
BEGIN
    INSERT INTO sym_channel (channel_id, processing_order, max_batch_size, max_batch_to_send, max_data_to_route, extract_period_millis, enabled, use_old_data_to_route, use_row_data_to_route, use_pk_data_to_route, reload_flag, file_sync_flag, contains_big_lob, batch_algorithm, data_loader_type, description, queue, max_network_kbps, data_event_action, create_time, last_update_by, last_update_time) VALUES ('tariffs', 1, 10000, 60, 100000, 0, 1, 1, 1, 1, 0, 0, 0, 'default', 'default', 'tariffs data from level2', 'default', 0.000, null, SYSDATE, 'vlasov', SYSDATE)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #28
BEGIN
    INSERT INTO sym_channel (channel_id, processing_order, max_batch_size, max_batch_to_send, max_data_to_route, extract_period_millis, enabled, use_old_data_to_route, use_row_data_to_route, use_pk_data_to_route, reload_flag, file_sync_flag, contains_big_lob, batch_algorithm, data_loader_type, description, queue, max_network_kbps, data_event_action, create_time, last_update_by, last_update_time) VALUES ('titles', 1, 5000, 20, 100000, 0, 1, 1, 1, 1, 0, 0, 0, 'nontransactional', 'default', 'titles (csc and obu) data from level2', 'default', 0.000, null, SYSDATE, 'vlasov', SYSDATE)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #29
BEGIN
    INSERT INTO sym_channel (channel_id, processing_order, max_batch_size, max_batch_to_send, max_data_to_route, extract_period_millis, enabled, use_old_data_to_route, use_row_data_to_route, use_pk_data_to_route, reload_flag, file_sync_flag, contains_big_lob, batch_algorithm, data_loader_type, description, queue, max_network_kbps, data_event_action, create_time, last_update_by, last_update_time) VALUES ('transactions', 1, 100, 500, 20000, 0, 1, 1, 1, 1, 0, 0, 0, 'default', 'default', 'transactional data from lane', 'default', 0.000, null, SYSDATE, 'vlasov', SYSDATE)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #30
BEGIN
    INSERT INTO sym_channel (channel_id, processing_order, max_batch_size, max_batch_to_send, max_data_to_route, extract_period_millis, enabled, use_old_data_to_route, use_row_data_to_route, use_pk_data_to_route, reload_flag, file_sync_flag, contains_big_lob, batch_algorithm, data_loader_type, description, queue, max_network_kbps, data_event_action, create_time, last_update_by, last_update_time) VALUES ('vehicles', 1, 100000, 60, 100000, 0, 1, 1, 1, 1, 0, 0, 0, 'default', 'default', 'vehicles data from lane', 'default', 0.000, null, SYSDATE, 'vlasov', SYSDATE)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #31
BEGIN
    INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('ETS_providers', null, null, 'ETS_providers', 'roaming_lists', 'reload', 1, 1, 1, 0, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #32
BEGIN
    INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('alarms', null, null, 'alarms', 'alarms', 'reload', 1, 1, 0, 0, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #33
BEGIN
    INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('blacklisted_plates', null, null, 'blacklisted_plates', 'plates', 'reload', 1, 1, 1, 1, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #34
BEGIN
    INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('class_counters', null, null, 'class_counters', 'counters', 'reload', 1, 1, 0, 0, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #35
BEGIN
    INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('documentinfo', null, null, 'documentinfo', 'codes', 'reload', 1, 1, 1, 1, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #36
BEGIN
    INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('emergency_passages', null, null, 'emergency_passages', 'reports', 'reload', 1, 1, 0, 0, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #37
BEGIN
    INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('emergency_types', null, null, 'emergency_types', 'parameters', 'reload', 1, 1, 1, 1, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #38
BEGIN
    INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('farecodes', null, null, 'farecodes', 'tariffs', 'reload', 1, 1, 1, 1, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #39
BEGIN
    INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('fareinfo', null, null, 'fareinfo', 'tariffs', 'reload', 1, 1, 1, 1, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #40
BEGIN
    INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('fares', null, null, 'fares', 'tariffs', 'reload', 1, 1, 1, 1, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #41
BEGIN
    INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('fiscaloperations', null, null, 'fiscaloperations', 'transactions', 'reload', 1, 1, 0, 0, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #42
BEGIN
    INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('grnz', null, null, 'grnz', 'vehicles', 'reload', 1, 1, 0, 0, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #43
BEGIN
    INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('ious', null, null, 'ious', 'reports', 'reload', 1, 1, 0, 0, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #44
BEGIN
    INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('journeyinfo', null, null, 'journeyinfo', 'journeys', 'reload', 1, 1, 1, 1, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #45
BEGIN
    INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('journeys', null, null, 'journeys', 'journeys', 'reload', 1, 1, 1, 1, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #46
BEGIN
    INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('lane_ids', null, null, 'lane_ids', 'parameters', 'reload', 0, 0, 0, 1, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #47
BEGIN
    INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('listinfo', null, null, 'listinfo', 'parameters', 'reload', 1, 1, 1, 1, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #48
BEGIN
    INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('modulation', null, null, 'modulation', 'tariffs', 'reload', 1, 1, 1, 1, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #49
BEGIN
    INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('modulationcodes', null, null, 'modulationcodes', 'tariffs', 'reload', 1, 1, 1, 1, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #50
BEGIN
    INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('modulationinfo', null, null, 'modulationinfo', 'tariffs', 'reload', 1, 1, 1, 1, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #51
BEGIN
    INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('mop_counters', null, null, 'mop_counters', 'counters', 'reload', 1, 1, 0, 0, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #52
BEGIN
    INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('mopobservation_counters', null, null, 'mopobservation_counters', 'counters', 'reload', 1, 1, 0, 0, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #53
BEGIN
    INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('mopobservationcodes', null, null, 'mopobservationcodes', 'codes', 'reload', 1, 1, 1, 1, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #54
BEGIN
    INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('moptypes', null, null, 'moptypes', 'codes', 'reload', 1, 1, 1, 1, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #55
BEGIN
    INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('obe_cardme', null, null, 'obe_cardme', 'obe', 'reload', 1, 1, 1, 1, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #56
BEGIN
    INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('obe_issuers', null, null, 'obe_issuers', 'obe', 'reload', 1, 1, 1, 1, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #57
BEGIN
    INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('obe_models', null, null, 'obe_models', 'obe', 'reload', 1, 1, 1, 1, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #58
BEGIN
    INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('obu_data', null, null, 'obu_data', 'transactions', 'reload', 1, 1, 0, 0, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #59
BEGIN
    INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('operation_counters', null, null, 'operation_counters', 'counters', 'reload', 1, 1, 0, 0, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #60
BEGIN
    INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('operationcodes', null, null, 'operationcodes', 'codes', 'reload', 1, 1, 1, 1, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #61
BEGIN
    INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('parameterinfo', null, null, 'parameterinfo', 'parameters', 'reload', 1, 1, 1, 1, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #62
BEGIN
    INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('parameters', null, null, 'parameters', 'parameters', 'reload', 1, 1, 1, 1, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #63
BEGIN
    INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('passageobservation_counters', null, null, 'passageobservation_counters', 'counters', 'reload', 1, 1, 0, 0, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #64
BEGIN
    INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('passageobservationcodes', null, null, 'passageobservationcodes', 'codes', 'reload', 1, 1, 1, 1, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #65
BEGIN
    INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('productinfo', null, null, 'productinfo', 'codes', 'reload', 1, 1, 1, 1, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #66
BEGIN
    INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('receipt_params', null, null, 'receipt_params', 'parameters', 'reload', 1, 1, 1, 1, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #67
BEGIN
    INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('removedvehicles', null, null, 'removedvehicles', 'vehicles', 'reload', 1, 1, 0, 0, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #68
BEGIN
    INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('roaming_subscribers', null, null, 'roaming_subscribers', 'roaming_lists', 'reload', 1, 1, 1, 0, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #69
BEGIN
    INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('roaming_transactions', null, null, 'roaming_transactions', 'roaming_trans', 'reload', 1, 1, 0, 0, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #70
BEGIN
    INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('roaming_versions', null, null, 'roaming_versions', 'roaming_lists', 'reload', 1, 1, 1, 0, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #71
BEGIN
    INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('rutoll_costs', null, null, 'rutoll_costs', 'tariffs', 'reload', 1, 1, 1, 0, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #72
BEGIN
    INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('rutoll_versions', null, null, 'rutoll_versions', 'tariffs', 'reload', 1, 1, 1, 0, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #73
BEGIN
    INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('slips', null, null, 'slips', 'reports', 'reload', 1, 1, 0, 0, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #74
BEGIN
    INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('staff', null, null, 'staff', 'staff', 'reload', 1, 1, 1, 1, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #75
BEGIN
    INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('staff_card', null, null, 'staff_card', 'staff', 'reload', 1, 1, 1, 1, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #76
BEGIN
    INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('staffinfo', null, null, 'staffinfo', 'staff', 'reload', 0, 0, 0, 1, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #77
BEGIN
    INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('subscribers', null, null, 'subscribers', 'titles', 'reload', 1, 1, 1, 0, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #78
BEGIN
    INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('subscribers_ex', null, null, 'subscribers_ex', 'titles', 'reload', 1, 1, 1, 0, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #79
BEGIN
    INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('transactions', null, null, 'transactions', 'transactions', 'reload', 1, 1, 0, 0, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #80
BEGIN
    INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('transactions_ex', null, null, 'transactions_ex', 'reports', 'reload', 1, 1, 0, 0, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #81
BEGIN
    INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('travel_times', null, null, 'travel_times', 'journeys', 'reload', 1, 1, 1, 1, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #82
BEGIN
    INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('turn_report', null, null, 'turn_report', 'reports', 'reload', 1, 1, 0, 0, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #83
BEGIN
    INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('turn_report_ex', null, null, 'turn_report_ex', 'reports', 'reload', 1, 1, 0, 0, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #84
BEGIN
    INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('turns', null, null, 'turns', 'reports', 'reload', 1, 1, 0, 0, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #85
BEGIN
    INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('photos', null, null, 'photos', 'photos', 'reload', 1, 1, 0, 0, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 1, 1, 0, 0, 0, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #86
BEGIN
    INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('subscribers_generic', null, null, 'subscribers_generic', 'titles', 'reload', 1, 1, 1, 0, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #87
BEGIN
    INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('transaction_items', null, null, 'transaction_items', 'transactions', 'reload', 1, 1, 0, 0, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #88
BEGIN
    INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('alarms', '1_2_identity', 1, 300, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #89
BEGIN
    INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('blacklisted_plates', '2_1_identity', 1, 225, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #90
BEGIN
    INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('class_counters', '1_2_identity', 1, 300, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #91
BEGIN
    INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('documentinfo', '2_1_identity', 1, 210, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #92
BEGIN
    INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('emergency_passages', '1_2_identity', 1, 190, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #93
BEGIN
    INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('emergency_types', '2_1_identity', 1, 500, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #94
BEGIN
    INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('farecodes', '2_1_identity', 1, 105, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #95
BEGIN
    INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('fareinfo', '2_1_identity', 1, 105, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #96
BEGIN
    INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('fares', '2_1_identity', 1, 105, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #97
BEGIN
    INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('fiscaloperations', '1_2_identity', 1, 110, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #98
BEGIN
    INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('grnz', '1_2_identity', 1, 134, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #99
BEGIN
    INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('ious', '1_2_identity', 1, 190, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #100
BEGIN
    INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('journeyinfo', '2_1_identity', 1, 200, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #101
BEGIN
    INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('journeys', '2_1_identity', 1, 200, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #102
BEGIN
    INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('lane_ids', '2_1_identity', 1, 500, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #103
BEGIN
    INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('listinfo', '2_1_identity', 1, 500, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #104
BEGIN
    INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('modulation', '2_1_identity', 1, 105, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #105
BEGIN
    INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('modulationcodes', '2_1_identity', 1, 105, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #106
BEGIN
    INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('modulationinfo', '2_1_identity', 1, 105, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #107
BEGIN
    INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('mop_counters', '1_2_identity', 1, 300, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #108
BEGIN
    INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('mopobservation_counters', '1_2_identity', 1, 300, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #109
BEGIN
    INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('mopobservationcodes', '2_1_identity', 1, 210, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #110
BEGIN
    INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('moptypes', '2_1_identity', 1, 210, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #111
BEGIN
    INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('obe_cardme', '2_1_identity', 1, 200, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #112
BEGIN
    INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('obe_issuers', '2_1_identity', 1, 200, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #113
BEGIN
    INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('obe_models', '2_1_identity', 1, 200, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #114
BEGIN
    INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('obu_data', '1_2_identity', 1, 110, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #115
BEGIN
    INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('operation_counters', '1_2_identity', 1, 300, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #116
BEGIN
    INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('operationcodes', '2_1_identity', 1, 210, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #117
BEGIN
    INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('parameterinfo', '2_1_identity', 1, 500, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #118
BEGIN
    INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('parameters', '2_1_identity', 1, 500, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #119
BEGIN
    INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('passageobservation_counters', '1_2_identity', 1, 300, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #120
BEGIN
    INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('passageobservationcodes', '2_1_identity', 1, 210, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #121
BEGIN
    INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('productinfo', '2_1_identity', 1, 210, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #122
BEGIN
    INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('receipt_params', '2_1_identity', 1, 500, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #123
BEGIN
    INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('removedvehicles', '1_2_identity', 1, 300, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #124
BEGIN
    INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('roaming_transactions', '1_2_identity', 1, 110, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #125
BEGIN
    INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('rutoll_costs', '2_1_identity', 1, 105, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #126
BEGIN
    INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('slips', '1_2_identity', 1, 190, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #127
BEGIN
    INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('staff', '2_1_identity', 1, 205, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #128
BEGIN
    INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('staff_card', '2_1_identity', 1, 205, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #129
BEGIN
    INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('staffinfo', '2_1_identity', 0, 205, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #130
BEGIN
    INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('subscribers_ex', '2_1_identity', 1, 110, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #131
BEGIN
    INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('transactions', '1_2_identity', 1, 110, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #132
BEGIN
    INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('transactions_ex', '1_2_identity', 1, 110, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #133
BEGIN
    INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('travel_times', '2_1_identity', 1, 200, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #134
BEGIN
    INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('turn_report', '1_2_identity', 1, 200, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #135
BEGIN
    INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('turn_report_ex', '1_2_identity', 1, 200, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #136
BEGIN
    INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('turns', '1_2_identity', 1, 200, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #137
BEGIN
    INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('photos', '1_2_identity', 1, 300, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #138
BEGIN
    INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('roaming_subscribers', '2_1_identity', 1, 110, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #139
BEGIN
    INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('ETS_providers', '2_1_identity', 1, 110, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #140
BEGIN
    INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('subscribers', '2_1_identity', 1, 110, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #141
BEGIN
    INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('roaming_versions', '2_1_identity', 0, 110, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #142
BEGIN
    INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('rutoll_versions', '2_1_identity', 1, 105, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #143
BEGIN
    INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('subscribers_generic', '2_1_identity', 1, 110, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #144
BEGIN
    INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('transaction_items', '1_2_identity', 1, 120, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #145
BEGIN
    INSERT INTO sym_transform_table (transform_id, source_node_group_id, target_node_group_id, transform_point, source_catalog_name, source_schema_name, source_table_name, target_catalog_name, target_schema_name, target_table_name, update_first, update_action, delete_action, transform_order, column_policy, create_time, last_update_by, last_update_time, description) VALUES ('tr_alarms', 'level1', 'level2', 'EXTRACT', null, null, 'alarms', null, null, 'alarms', 0, 'UPDATE_COL', 'DEL_ROW', 1, 'SPECIFIED', SYSDATE, 'vlasov',SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #146
BEGIN
    INSERT INTO sym_transform_table (transform_id, source_node_group_id, target_node_group_id, transform_point, source_catalog_name, source_schema_name, source_table_name, target_catalog_name, target_schema_name, target_table_name, update_first, update_action, delete_action, transform_order, column_policy, create_time, last_update_by, last_update_time, description) VALUES ('tr_fareinfo', 'level2', 'level1', 'LOAD', null, null, 'fareinfo', null, null, 'fareinfo', 0, 'UPDATE_COL', 'DEL_ROW', 1, 'SPECIFIED', SYSDATE, 'vlasov',SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #147
BEGIN
    INSERT INTO sym_transform_table (transform_id, source_node_group_id, target_node_group_id, transform_point, source_catalog_name, source_schema_name, source_table_name, target_catalog_name, target_schema_name, target_table_name, update_first, update_action, delete_action, transform_order, column_policy, create_time, last_update_by, last_update_time, description) VALUES ('tr_fiscaloperations', 'level1', 'level2', 'EXTRACT', null, null, 'fiscaloperations', null, null, 'fiscaloperations', 0, 'UPDATE_COL', 'DEL_ROW', 1, 'SPECIFIED', SYSDATE, 'vlasov',SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #148
BEGIN
    INSERT INTO sym_transform_table (transform_id, source_node_group_id, target_node_group_id, transform_point, source_catalog_name, source_schema_name, source_table_name, target_catalog_name, target_schema_name, target_table_name, update_first, update_action, delete_action, transform_order, column_policy, create_time, last_update_by, last_update_time, description) VALUES ('tr_grnz', 'level1', 'level2', 'EXTRACT', null, null, 'grnz', null, null, 'grnz', 0, 'UPDATE_COL', 'DEL_ROW', 1, 'SPECIFIED', SYSDATE, 'vlasov',SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #149
BEGIN
    INSERT INTO sym_transform_table (transform_id, source_node_group_id, target_node_group_id, transform_point, source_catalog_name, source_schema_name, source_table_name, target_catalog_name, target_schema_name, target_table_name, update_first, update_action, delete_action, transform_order, column_policy, create_time, last_update_by, last_update_time, description) VALUES ('tr_ious', 'level1', 'level2', 'EXTRACT', null, null, 'ious', null, null, 'ious', 0, 'UPDATE_COL', 'DEL_ROW', 1, 'SPECIFIED', SYSDATE, 'vlasov',SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #150
BEGIN
    INSERT INTO sym_transform_table (transform_id, source_node_group_id, target_node_group_id, transform_point, source_catalog_name, source_schema_name, source_table_name, target_catalog_name, target_schema_name, target_table_name, update_first, update_action, delete_action, transform_order, column_policy, create_time, last_update_by, last_update_time, description) VALUES ('tr_modulationinfo', 'level2', 'level1', 'LOAD', null, null, 'modulationinfo', null, null, 'modulationinfo', 0, 'UPDATE_COL', 'DEL_ROW', 1, 'SPECIFIED', SYSDATE, 'vlasov',SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #151
BEGIN
    INSERT INTO sym_transform_table (transform_id, source_node_group_id, target_node_group_id, transform_point, source_catalog_name, source_schema_name, source_table_name, target_catalog_name, target_schema_name, target_table_name, update_first, update_action, delete_action, transform_order, column_policy, create_time, last_update_by, last_update_time, description) VALUES ('tr_obu_data', 'level1', 'level2', 'EXTRACT', null, null, 'obu_data', null, null, 'obu_data', 0, 'UPDATE_COL', 'DEL_ROW', 1, 'SPECIFIED', SYSDATE, 'vlasov',SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #152
BEGIN
    INSERT INTO sym_transform_table (transform_id, source_node_group_id, target_node_group_id, transform_point, source_catalog_name, source_schema_name, source_table_name, target_catalog_name, target_schema_name, target_table_name, update_first, update_action, delete_action, transform_order, column_policy, create_time, last_update_by, last_update_time, description) VALUES ('tr_removedvehicles', 'level1', 'level2', 'EXTRACT', null, null, 'removedvehicles', null, null, 'removedvehicles', 0, 'UPDATE_COL', 'DEL_ROW', 1, 'SPECIFIED', SYSDATE, 'vlasov',SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #153
BEGIN
    INSERT INTO sym_transform_table (transform_id, source_node_group_id, target_node_group_id, transform_point, source_catalog_name, source_schema_name, source_table_name, target_catalog_name, target_schema_name, target_table_name, update_first, update_action, delete_action, transform_order, column_policy, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_transactions', 'level1', 'level2', 'EXTRACT', null, null, 'roaming_transactions', null, null, 'roaming_transactions', 0, 'UPDATE_COL', 'DEL_ROW', 1, 'SPECIFIED', SYSDATE, 'vlasov',SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #154
BEGIN
    INSERT INTO sym_transform_table (transform_id, source_node_group_id, target_node_group_id, transform_point, source_catalog_name, source_schema_name, source_table_name, target_catalog_name, target_schema_name, target_table_name, update_first, update_action, delete_action, transform_order, column_policy, create_time, last_update_by, last_update_time, description) VALUES ('tr_staff_card', 'level2', 'level1', 'LOAD', null, null, 'staff_card', null, null, 'staff_card', 0, 'UPDATE_COL', 'DEL_ROW', 1, 'SPECIFIED', SYSDATE, 'vlasov',SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #155
BEGIN
    INSERT INTO sym_transform_table (transform_id, source_node_group_id, target_node_group_id, transform_point, source_catalog_name, source_schema_name, source_table_name, target_catalog_name, target_schema_name, target_table_name, update_first, update_action, delete_action, transform_order, column_policy, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', 'level1', 'level2', 'EXTRACT', null, null, 'transactions', null, null, 'transactions', 0, 'UPDATE_COL', 'DEL_ROW', 1, 'SPECIFIED', SYSDATE, 'vlasov',SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #156
BEGIN
    INSERT INTO sym_transform_table (transform_id, source_node_group_id, target_node_group_id, transform_point, source_catalog_name, source_schema_name, source_table_name, target_catalog_name, target_schema_name, target_table_name, update_first, update_action, delete_action, transform_order, column_policy, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions_ex', 'level1', 'level2', 'EXTRACT', null, null, 'transactions_ex', null, null, 'transactions_ex', 0, 'UPDATE_COL', 'DEL_ROW', 1, 'SPECIFIED', SYSDATE, 'vlasov',SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #157
BEGIN
    INSERT INTO sym_transform_table (transform_id, source_node_group_id, target_node_group_id, transform_point, source_catalog_name, source_schema_name, source_table_name, target_catalog_name, target_schema_name, target_table_name, update_first, update_action, delete_action, transform_order, column_policy, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', 'level1', 'level2', 'EXTRACT', null, null, 'turn_report', null, null, 'turn_report', 0, 'UPDATE_COL', 'DEL_ROW', 1, 'SPECIFIED', SYSDATE, 'vlasov',SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #158
BEGIN
    INSERT INTO sym_transform_table (transform_id, source_node_group_id, target_node_group_id, transform_point, source_catalog_name, source_schema_name, source_table_name, target_catalog_name, target_schema_name, target_table_name, update_first, update_action, delete_action, transform_order, column_policy, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report_ex', 'level1', 'level2', 'EXTRACT', null, null, 'turn_report_ex', null, null, 'turn_report_ex', 0, 'UPDATE_COL', 'DEL_ROW', 1, 'SPECIFIED', SYSDATE, 'vlasov',SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #159
BEGIN
    INSERT INTO sym_transform_table (transform_id, source_node_group_id, target_node_group_id, transform_point, source_catalog_name, source_schema_name, source_table_name, target_catalog_name, target_schema_name, target_table_name, update_first, update_action, delete_action, transform_order, column_policy, create_time, last_update_by, last_update_time, description) VALUES ('tr_turns', 'level1', 'level2', 'EXTRACT', null, null, 'turns', null, null, 'turns', 0, 'UPDATE_COL', 'DEL_ROW', 1, 'SPECIFIED', SYSDATE, 'vlasov',SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #160
BEGIN
    INSERT INTO sym_transform_table (transform_id, source_node_group_id, target_node_group_id, transform_point, source_catalog_name, source_schema_name, source_table_name, target_catalog_name, target_schema_name, target_table_name, update_first, update_action, delete_action, transform_order, column_policy, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_versions', 'level2', 'level1', 'LOAD', null, null, '_roaming_versions', null, null, '_roaming_versions', 1, 'UPDATE_COL', 'DEL_ROW', 1, 'SPECIFIED', SYSDATE, 'vlasov',SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #161
BEGIN
    INSERT INTO sym_transform_table (transform_id, source_node_group_id, target_node_group_id, transform_point, source_catalog_name, source_schema_name, source_table_name, target_catalog_name, target_schema_name, target_table_name, update_first, update_action, delete_action, transform_order, column_policy, create_time, last_update_by, last_update_time, description) VALUES ('tr_subscribers', 'level2', 'level1', 'LOAD', null, null, 'subscribers', null, null, 'subscribers', 0, 'UPDATE_COL', 'DEL_ROW', 1, 'SPECIFIED', SYSDATE, 'vlasov',SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #162
BEGIN
    INSERT INTO sym_transform_table (transform_id, source_node_group_id, target_node_group_id, transform_point, source_catalog_name, source_schema_name, source_table_name, target_catalog_name, target_schema_name, target_table_name, update_first, update_action, delete_action, transform_order, column_policy, create_time, last_update_by, last_update_time, description) VALUES ('tr_ets_providers', 'level2', 'level1', 'LOAD', null, null, '_ETS_providers', null, null, '_ETS_providers', 1, 'UPDATE_COL', 'DEL_ROW', 1, 'SPECIFIED', SYSDATE, 'vlasov',SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #163
BEGIN
    INSERT INTO sym_transform_table (transform_id, source_node_group_id, target_node_group_id, transform_point, source_catalog_name, source_schema_name, source_table_name, target_catalog_name, target_schema_name, target_table_name, update_first, update_action, delete_action, transform_order, column_policy, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_subscribers', 'level2', 'level1', 'LOAD', null, null, '_roaming_subscribers', null, null, '_roaming_subscribers', 1, 'UPDATE_COL', 'DEL_ROW', 1, 'SPECIFIED', SYSDATE, 'vlasov',SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #164
BEGIN
    INSERT INTO sym_transform_table (transform_id, source_node_group_id, target_node_group_id, transform_point, source_catalog_name, source_schema_name, source_table_name, target_catalog_name, target_schema_name, target_table_name, update_first, update_action, delete_action, transform_order, column_policy, create_time, last_update_by, last_update_time, description) VALUES ('tr_photos', 'level1', 'level2', 'EXTRACT', null, null, 'photos', null, null, 'photos', 0, 'UPDATE_COL', 'DEL_ROW', 1, 'SPECIFIED', SYSDATE, 'vlasov',SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #165
BEGIN
    INSERT INTO sym_transform_table (transform_id, source_node_group_id, target_node_group_id, transform_point, source_catalog_name, source_schema_name, source_table_name, target_catalog_name, target_schema_name, target_table_name, update_first, update_action, delete_action, transform_order, column_policy, create_time, last_update_by, last_update_time, description) VALUES ('tr_transaction_items', 'level1', 'level2', 'EXTRACT', null, null, 'transaction_items', null, null, 'transaction_items', 0, 'UPDATE_COL', 'DEL_ROW', 1, 'SPECIFIED', SYSDATE, 'vlasov',SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #166
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_alarms', '*', 'concession', 'concession', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #167
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_alarms', '*', 'dt', 'dt', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #168
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_alarms', '*', 'id', 'id', 0, 'identity', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #169
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_alarms', '*', 'lane', 'lane', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #170
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_alarms', '*', 'network', 'network', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #171
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_alarms', '*', 'operationcode', 'operationcode', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #172
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_alarms', '*', 'operator_id', 'operator_id', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #173
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_alarms', '*', 'passageobservationcode', 'passageobservationcode', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #174
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_alarms', '*', 'plaza', 'plaza', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #175
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_alarms', '*', 'transaction_id', 'transaction_id', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #176
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_alarms', '*', 'turn_id', 'turn_id', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #177
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_alarms', '*', 'uuid', 'uuid', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #178
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ets_providers', '*', 'AC_CRKeyReference', 'AC_CRKeyReference', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #179
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ets_providers', '*', 'AC_CR_Needed', 'AC_CR_Needed', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #180
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ets_providers', '*', 'ClassList', 'ClassList', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #181
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ets_providers', '*', 'Class_Control_needed', 'Class_Control_needed', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #182
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ets_providers', '*', 'Contract_authenticator', 'Contract_authenticator', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #183
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ets_providers', '*', 'EFCContextMark', 'EFCContextMark', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #184
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ets_providers', '*', 'ETSProviderId', 'ETSProviderId', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #185
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ets_providers', '*', 'EquipmentClass', 'EquipmentClass', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #186
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ets_providers', '*', 'Equipment_status', 'Equipment_status', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #187
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ets_providers', '*', 'IsLocal', 'IsLocal', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #188
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ets_providers', '*', 'Issuer_authenticator_Key', 'Issuer_authenticator_Key', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #189
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ets_providers', '*', 'Issuer_authenticator_attribute', 'Issuer_authenticator_attribute', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #190
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ets_providers', '*', 'Issuer_authenticator_treatment', 'Issuer_authenticator_treatment', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #191
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ets_providers', '*', 'ManufacturerID', 'ManufacturerID', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #192
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ets_providers', '*', 'OperatorKeyRef', 'OperatorKeyRef', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #193
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ets_providers', '*', 'Operator_authenticator_Key', 'Operator_authenticator_Key', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #194
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ets_providers', '*', 'Operator_authenticator_treat', 'Operator_authenticator_treat', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #195
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ets_providers', '*', 'PaymentMeansExpiryDate', 'PaymentMeansExpiryDate', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #196
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ets_providers', '*', 'ProductLabel', 'ProductLabel', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #197
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ets_providers', '*', 'Receiptdata_authenticator', 'Receiptdata_authenticator', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #198
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ets_providers', '*', 'RndOBU', 'RndOBU', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #199
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ets_providers', '*', 'SetMMI', 'SetMMI', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #200
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ets_providers', '*', 'TableVersion', 'TableVersion', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #201
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ets_providers', '*', 'VehicleAxles', 'VehicleAxles', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #202
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ets_providers', '*', 'VehicleClass', 'VehicleClass', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #203
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ets_providers', '*', 'VehicleDimensions', 'VehicleDimensions', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #204
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ets_providers', '*', 'VehicleLicencePlateNumber', 'VehicleLicencePlateNumber', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #205
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ets_providers', '*', 'VehicleSpecificCharacteristics', 'VehicleSpecificCharacteristics', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #206
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ets_providers', '*', 'VehicleWeightLimits', 'VehicleWeightLimits', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #207
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_fareinfo', '*', 'application_dt', 'application_dt', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #208
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_fareinfo', '*', 'creation_dt', 'creation_dt', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #209
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_fareinfo', '*', 'exit_network', 'exit_network', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #210
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_fareinfo', '*', 'exit_plaza', 'exit_plaza', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #211
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_fareinfo', '*', 'id', 'id', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #212
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_fareinfo', '*', 'version', 'table_version', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #213
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_fiscaloperations', '*', 'TurnUUID', 'TurnUUID', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #214
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_fiscaloperations', '*', 'UUID', 'UUID', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #215
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_fiscaloperations', '*', 'auth_number', 'auth_number', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #216
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_fiscaloperations', '*', 'balance_after', 'balance_after', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #217
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_fiscaloperations', '*', 'balance_before', 'balance_before', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #218
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_fiscaloperations', '*', 'card_id', 'card_id', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #219
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_fiscaloperations', '*', 'concession', 'concession', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #220
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_fiscaloperations', '*', 'dt', 'dt', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #221
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_fiscaloperations', '*', 'lane', 'lane', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #222
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_fiscaloperations', '*', 'money', 'money', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #223
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_fiscaloperations', '*', 'mop_number', 'mop_number', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #224
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_fiscaloperations', '*', 'mop_type', 'mop_type', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #225
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_fiscaloperations', '*', 'network', 'network', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #226
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_fiscaloperations', '*', 'operationcode', 'operationcode', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #227
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_fiscaloperations', '*', 'orig_id', 'id', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #228
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_fiscaloperations', '*', 'plaza', 'plaza', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #229
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_fiscaloperations', '*', 'prev_id', 'prev_id', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #230
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_fiscaloperations', '*', 'receipt_number', 'receipt_number', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #231
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_fiscaloperations', '*', 'response_code', 'response_code', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #232
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_fiscaloperations', '*', 'rrn', 'rrn', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #233
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_fiscaloperations', '*', 'terminal_id', 'terminal_id', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #234
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_grnz', '*', 'anpr_id', 'anpr_id', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #235
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_grnz', '*', 'dt_incoming', 'dt_incoming', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #236
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_grnz', '*', 'recognition_time', 'recognition_time', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #237
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_grnz', '*', 'recognized_plate', 'recognized_plate', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #238
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_grnz', '*', 'vehicleuuid', 'vehicleuuid', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #239
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ious', '*', 'concession', 'concession', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #240
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ious', '*', 'country', 'country', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #241
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ious', '*', 'document_number', 'document_number', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #242
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ious', '*', 'document_type', 'document_type', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #243
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ious', '*', 'dt', 'dt', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #244
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ious', '*', 'id', 'id', 0, 'identity', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #245
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ious', '*', 'iou_number', 'iou_number', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #246
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ious', '*', 'lane', 'lane', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #247
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ious', '*', 'name', 'name', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #248
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ious', '*', 'network', 'network', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #249
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ious', '*', 'patronymic', 'patronymic', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #250
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ious', '*', 'payment_date', 'payment_date', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #251
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ious', '*', 'pending', 'pending', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #252
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ious', '*', 'plate', 'plate', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #253
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ious', '*', 'plaza', 'plaza', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #254
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ious', '*', 'surname', 'surname', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #255
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_modulationinfo', '*', 'application_dt', 'application_dt', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #256
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_modulationinfo', '*', 'creation_dt', 'creation_dt', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #257
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_modulationinfo', '*', 'id', 'id', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #258
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_modulationinfo', '*', 'version', 'table_version', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #259
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_obu_data', '*', 'concession', 'concession', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #260
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_obu_data', '*', 'data', 'data', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #261
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_obu_data', '*', 'dt', 'dt', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #262
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_obu_data', '*', 'id', 'id', 0, 'identity', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #263
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_obu_data', '*', 'lane', 'lane', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #264
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_obu_data', '*', 'network', 'network', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #265
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_obu_data', '*', 'operator_id', 'operator_id', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #266
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_obu_data', '*', 'plaza', 'plaza', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #267
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_obu_data', '*', 'transaction_id', 'transaction_id', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #268
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_obu_data', '*', 'turnuuid', 'turnuuid', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #269
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_photos', '*', 'dt', 'dt', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #270
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_photos', '*', 'orig_id', 'id', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #271
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_photos', '*', 'photo', 'photo', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #272
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_photos', '*', 'prev_id', 'prev_id', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #273
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_photos', '*', 'vehicleuuid', 'vehicleuuid', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #274
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_removedvehicles', '*', 'UUID', 'UUID', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #275
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_removedvehicles', '*', 'class', 'class', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #276
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_removedvehicles', '*', 'country', 'country', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #277
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_removedvehicles', '*', 'device_delete_vehicle', 'device_delete_vehicle', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #278
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_removedvehicles', '*', 'dt', 'dt', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #279
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_removedvehicles', '*', 'lane', 'lane', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #280
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_removedvehicles', '*', 'network', 'network', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #281
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_removedvehicles', '*', 'orig_id', 'id', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #282
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_removedvehicles', '*', 'plaza', 'plaza', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #283
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_removedvehicles', '*', 'prev_id', 'prev_id', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #284
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_removedvehicles', '*', 'society', 'society', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #285
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_subscribers', '*', 'Concession', 'Concession', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #286
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_subscribers', '*', 'Country', 'Country', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #287
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_subscribers', '*', 'EFCContextMark', 'EFCContextMark', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #288
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_subscribers', '*', 'ETSProviderId', 'ETSProviderId', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #289
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_subscribers', '*', 'Expirydate', 'Expirydate', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #290
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_subscribers', '*', 'Lane', 'Lane', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #291
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_subscribers', '*', 'Network', 'Network', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #292
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_subscribers', '*', 'ObuMediaType', 'ObuMediaType', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #293
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_subscribers', '*', 'PAN', 'PAN', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #294
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_subscribers', '*', 'Plaza', 'Plaza', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #295
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_subscribers', '*', 'StatusColor', 'StatusColor', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #296
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_subscribers', '*', 'StatusInvalid', 'StatusInvalid', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #297
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_subscribers', '*', 'StatusSection', 'StatusSection', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #298
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_subscribers', '*', 'VehicleClass', 'VehicleClass', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #299
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_transactions', '*', 'AuthenticationKeyResult', 'AuthenticationKeyResult', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #300
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_transactions', '*', 'ChargePointId', 'ChargePointId', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #301
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_transactions', '*', 'ChargePointIdEntry', 'ChargePointIdEntry', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #302
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_transactions', '*', 'ChargedVehicleClass', 'ChargedVehicleClass', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #303
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_transactions', '*', 'DateTime', 'DateTime', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #304
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_transactions', '*', 'DateTimeEntry', 'DateTimeEntry', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #305
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_transactions', '*', 'EFCContextMark', 'EFCContextMark', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #306
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_transactions', '*', 'ETSProviderId', 'ETSProviderId', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #307
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_transactions', '*', 'ETSProvidersVersion', 'ETSProvidersVersion', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #308
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_transactions', '*', 'LaneId', 'LaneId', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #309
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_transactions', '*', 'LaneIdEntry', 'LaneIdEntry', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #310
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_transactions', '*', 'PaymentMeans', 'PaymentMeans', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #311
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_transactions', '*', 'READDATA', 'READDATA', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #312
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_transactions', '*', 'RoamingSubscribersVersion', 'RoamingSubscribersVersion', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #313
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_transactions', '*', 'RoamingSubscribersVersionDelta', 'RoamingSubscribersVersionDelta', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #314
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_transactions', '*', 'SectionId', 'SectionId', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #315
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_transactions', '*', 'TollChargerId', 'TollChargerId', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #316
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_transactions', '*', 'TransactionAmount', 'TransactionAmount', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #317
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_transactions', '*', 'TransactionUUID', 'TransactionUUID', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #318
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_transactions', '*', 'TypeofReading', 'TypeofReading', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #319
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_transactions', '*', 'VST', 'VST', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #320
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_transactions', '*', 'VehicleUUID', 'VehicleUUID', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #321
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_versions', '*', 'DT', 'DT', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #322
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_versions', '*', 'ETSProviderId', 'ETSProviderId', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #323
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_versions', '*', 'ETSProvidersVersion', 'ETSProvidersVersion', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #324
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_versions', '*', 'RoamingSubscribersVersion', 'RoamingSubscribersVersion', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #325
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_versions', '*', 'RoamingSubscribersVersionDelta', 'RoamingSubscribersVersionDelta', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #326
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_staff_card', '*', 'dt', 'dt', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #327
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_staff_card', '*', 'exp_dt', 'exp_dt', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #328
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_staff_card', '*', 'id', 'id', 0, 'identity', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #329
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_staff_card', '*', 'issuerid', 'issuerid', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #330
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_staff_card', '*', 'owner_id', 'owner_id', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #331
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_staff_card', '*', 'pin', 'pin', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #332
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_staff_card', '*', 'secu_level', 'secu_level', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #333
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_staff_card', '*', 'serial_number', 'serial_number', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #334
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_staff_card', '*', 'status', 'status', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #335
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_staff_card', '*', 'table_version', 'table_version', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #336
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_subscribers', '*', 'amount', 'amount', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #337
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_subscribers', '*', 'blacklisted', 'blacklisted', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #338
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_subscribers', '*', 'expiry_dt', 'expiry_dt', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #339
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_subscribers', '*', 'id', 'id', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #340
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_subscribers', '*', 'iin', 'iin', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #341
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_subscribers', '*', 'insertl2_dt', 'insertl2_dt', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #342
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_subscribers', '*', 'journey_restriction_code', 'journey_restriction_code', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #343
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_subscribers', '*', 'max_class_allowed', 'max_class_allowed', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #344
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_subscribers', '*', 'media', 'media', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #345
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_subscribers', '*', 'media_uid', 'media_uid', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #346
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_subscribers', '*', 'pan', 'pan', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #347
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_subscribers', '*', 'product_code', 'product_code', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #348
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_subscribers', '*', 'product_type', 'product_type', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #349
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_subscribers', '*', 'table_version', 'table_version', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #350
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_subscribers', '*', 'validity_dt', 'validity_dt', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #351
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'UUID', 'UUID', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #352
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'anpr_id', 'anpr_id', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #353
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'auth_number', 'auth_number', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #354
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'balance_after', 'balance_after', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #355
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'balance_before', 'balance_before', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #356
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'card_id', 'card_id', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #357
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'country', 'country', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #358
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'device_add_vehicle', 'device_add_vehicle', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #359
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'device_set_class', 'device_set_class', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #360
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'dt', 'dt', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #361
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'entry_dt', 'entry_dt', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #362
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'entry_lane', 'entry_lane', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #363
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'entry_plaza', 'entry_plaza', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #364
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'fare', 'fare', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #365
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'fare_table_version', 'fare_table_version', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #366
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'fare_type', 'fare_type', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #367
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'insertl1_dt', 'insertl1_dt', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #368
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'iou_number', 'iou_number', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #369
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'lane', 'lane', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #370
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'lane_mode', 'lane_mode', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #371
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'modulation_code', 'modulation_code', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #372
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'modulation_table_version', 'modulation_table_version', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #373
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'mop_expires', 'mop_expires', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #374
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'mop_number', 'mop_number', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #375
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'mop_observ_code', 'mop_observ_code', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #376
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'mop_type', 'mop_type', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #377
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'network', 'network', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #378
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'operatorid', 'operatorid', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #379
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'orig_id', 'id', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #380
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'pasage_observ_code', 'pasage_observ_code', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #381
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'passage_type', 'passage_type', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #382
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'plaza', 'plaza', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #383
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'post_classification', 'post_classification', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #384
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'pre_classification', 'pre_classification', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #385
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'prev_id', 'prev_id', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #386
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'receipt_number', 'receipt_number', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #387
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'recognition_time', 'recognition_time', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #388
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'recognized_plate', 'recognized_plate', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #389
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'response_code', 'response_code', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #390
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'rrn', 'rrn', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #391
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'society', 'society', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #392
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'start_payment_dt', 'start_payment_dt', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #393
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'terminal_id', 'terminal_id', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #394
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'transaction_count', 'transaction_count', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #395
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'turnuuid', 'turnuuid', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #396
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'vehicle_class', 'vehicle_class', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #397
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'vehicleuuid', 'vehicleuuid', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #398
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions_ex', '*', 'UUID', 'UUID', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #399
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions_ex', '*', 'eklz', 'eklz', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #400
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions_ex', '*', 'kkm', 'kkm', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #401
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions_ex', '*', 'rse', 'rse', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #402
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', '*', 'UUID', 'UUID', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #403
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', '*', 'bd_money', 'bd_money', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #404
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', '*', 'begin_money', 'begin_money', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #405
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', '*', 'cash', 'cash', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #406
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', '*', 'cash_receipt_count', 'cash_receipt_count', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #407
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', '*', 'cash_return', 'cash_return', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #408
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', '*', 'cash_return_count', 'cash_return_count', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #409
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', '*', 'country', 'country', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #410
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', '*', 'ctape_count', 'ctape_count', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #411
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', '*', 'dt_close', 'dt_close', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #412
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', '*', 'dt_open', 'dt_open', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #413
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', '*', 'dt_operday', 'dt_operday', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #414
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', '*', 'end_money', 'end_money', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #415
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', '*', 'first_recpt_num', 'first_recpt_num', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #416
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', '*', 'fisc_cash', 'fisc_cash', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #417
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', '*', 'fisc_cash_return', 'fisc_cash_return', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #418
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', '*', 'fisc_money', 'fisc_money', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #419
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', '*', 'fisc_noncash', 'fisc_noncash', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #420
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', '*', 'fisc_noncash_return', 'fisc_noncash_return', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #421
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', '*', 'lane', 'lane', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #422
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', '*', 'last_recpt_num', 'last_recpt_num', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #423
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', '*', 'network', 'network', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #424
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', '*', 'noncash', 'noncash', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #425
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', '*', 'noncash_receipt_count', 'noncash_receipt_count', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #426
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', '*', 'noncash_return', 'noncash_return', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #427
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', '*', 'noncash_return_count', 'noncash_return_count', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #428
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', '*', 'orig_id', 'id', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #429
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', '*', 'passage_count', 'passage_count', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #430
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', '*', 'plaza', 'plaza', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #431
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', '*', 'prev_id', 'prev_id', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #432
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', '*', 'society', 'society', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #433
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', '*', 'total_receipt_count', 'total_receipt_count', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #434
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', '*', 'turn_number', 'turn_number', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #435
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', '*', 'turnbegin_cash', 'turnbegin_cash', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #436
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', '*', 'turnbegin_noncash', 'turnbegin_noncash', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #437
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', '*', 'turnbegin_return_cash', 'turnbegin_return_cash', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #438
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', '*', 'turnbegin_return_noncash', 'turnbegin_return_noncash', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #439
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report_ex', '*', 'UUID', 'UUID', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #440
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report_ex', '*', 'eklz', 'eklz', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #441
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report_ex', '*', 'kkm', 'kkm', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #442
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report_ex', '*', 'zreport_no', 'zreport_no', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #443
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turns', '*', 'UUID', 'UUID', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #444
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turns', '*', 'begin_money', 'begin_money', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #445
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turns', '*', 'begindt', 'begindt', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #446
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turns', '*', 'country', 'country', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #447
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turns', '*', 'dt', 'dt', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #448
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turns', '*', 'first_recpt_num', 'first_recpt_num', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #449
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turns', '*', 'lane', 'lane', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #450
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turns', '*', 'lane_mode', 'lane_mode', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #451
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turns', '*', 'network', 'network', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #452
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turns', '*', 'operatorid', 'operatorid', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #453
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turns', '*', 'orig_id', 'id', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #454
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turns', '*', 'plaza', 'plaza', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #455
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turns', '*', 'prev_id', 'prev_id', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #456
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turns', '*', 'society', 'society', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #457
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turns', '*', 'state', 'state', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #458
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'device_id', 'device_id', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #459
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report_ex', '*', 'fiscal_sign', 'fiscal_sign', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #460
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report_ex', '*', 'fd_not_sent_dt', 'fd_not_sent_dt', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #461
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report_ex', '*', 'fd_number', 'fd_number', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #462
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report_ex', '*', 'fd_not_sent_first_index', 'fd_not_sent_first_index', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #463
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report_ex', '*', 'fd_not_sent_count', 'fd_not_sent_count', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #464
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report_ex', '*', 'fd_count', 'fd_count', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #465
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report_ex', '*', 'non_nullable_end_incoming', 'non_nullable_end_incoming', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #466
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report_ex', '*', 'non_nullable_begin_incoming', 'non_nullable_begin_incoming', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #467
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions_ex', '*', 'nfd', 'nfd', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #468
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report_ex', '*', 'device_id', 'device_id', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #469
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', '*', 'device_id', 'device_id', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #470
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turns', '*', 'device_id', 'device_id', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #471
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transaction_items', '*', 'uuid', 'uuid', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #472
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transaction_items', '*', 'vehicleuuid', 'vehicleuuid', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #473
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transaction_items', '*', 'plate', 'plate', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #474
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transaction_items', '*', 'fare', 'fare', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #475
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transaction_items', '*', 'vehicle_class', 'vehicle_class', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #476
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transaction_items', '*', 'seq_number', 'seq_number', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #477
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transaction_items', '*', 'ext_data', 'ext_data', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #478
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transaction_items', '*', 'insertl1_dt', 'insertl1_dt', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #479
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transaction_items', '*', 'is_tractor_truck', 'is_tractor_truck', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #480
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', '*', 'operatorid', 'operatorid', 0, 'copy', null, 1, null, 'Vlasov', null, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #481
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_grnz', '*', 'is_back', 'is_back', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #482
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_grnz', '*', 'country', 'country', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #483
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_grnz', '*', 'reliability', 'reliability', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- INSERT #484
BEGIN
    INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_photos', '*', 'type', 'type', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null)
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL;
END;
/

-- Пропущен неизвестный оператор:
-- update sym_transform_column set
--   transform_type = 'bsh',
--   transform_expression = 'if (currentValue.equals("0000-00-00 00:00:00")) { return -62170167600000L; } else { return currentValue; }'
-- where transform_id='tr_transactions' and target_column_name='mop_expires'

-- Пропущен неизвестный оператор:
-- update sym_transform_column set
--   transform_type = 'bsh',
--   transform_expression = 'if (currentValue.equals("0000-00-00 00:00:00")) { return -62170167600000L; } else { return currentValue; }'
-- where transform_id='tr_transactions' and target_column_name='recognition_time'

-- Пропущен неизвестный оператор:
-- update sym_transform_column set
--   transform_type = 'bsh',
--   transform_expression = 'if (currentValue.equals("0000-00-00 00:00:00")) { return -62170167600000L; } else { return currentValue; }'
-- where transform_id='tr_transactions' and target_column_name='entry_dt'

-- Пропущен неизвестный оператор:
-- update sym_transform_column set
--   transform_type = 'bsh',
--   transform_expression = 'if (currentValue.equals("0000-00-00 00:00:00")) { return -62170167600000L; } else { return currentValue; }'
-- where transform_id='tr_turn_report' and target_column_name='dt_operday'

-- Пропущен неизвестный оператор:
-- update sym_transform_column set
--   transform_type = 'bsh',
--   transform_expression = 'if (currentValue.equals("0000-00-00 00:00:00")) { return -62170167600000L; } else { return currentValue; }'
-- where transform_id='tr_turn_report_ex' and target_column_name='fd_not_sent_dt'

-- Пропущен неизвестный оператор:
-- update sym_transform_column set
--   transform_type = 'bsh',
--   transform_expression = 'if (currentValue.equals("0000-00-00 00:00:00")) { return -62170167600000L; } else { return currentValue; }'
-- where transform_id='tr_roaming_transactions' and target_column_name='DateTimeEntry'

COMMIT;
