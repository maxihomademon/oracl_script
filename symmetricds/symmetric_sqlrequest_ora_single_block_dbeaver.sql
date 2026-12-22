-- DBeaver / JDBC variant: one anonymous PL/SQL block, no slash delimiter.
-- Run by selecting the whole block and pressing Ctrl+Enter, or Execute SQL Statement on the whole selection.
-- Duplicate INSERT rows are ignored via DUP_VAL_ON_INDEX; other errors are not hidden.
-- Original DELETE commands are intentionally not executed.

BEGIN
    -- statement 1
    BEGIN
        INSERT INTO sym_node_group (node_group_id, description, create_time, last_update_by, last_update_time) VALUES ('level2', 'Level SVP2', SYSDATE, 'vlasov', SYSDATE);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 2
    BEGIN
        INSERT INTO sym_node_group (node_group_id, description, create_time, last_update_by, last_update_time) VALUES ('level1', 'Level LC', SYSDATE, 'vlasov', SYSDATE);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 3
    BEGIN
        INSERT INTO sym_node_group_link (source_node_group_id, target_node_group_id, data_event_action, sync_config_enabled, is_reversible, create_time, last_update_by, last_update_time) VALUES ('level1', 'level2', 'P', 1, 0, SYSDATE, 'vlasov', SYSDATE);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 4
    BEGIN
        INSERT INTO sym_node_group_link (source_node_group_id, target_node_group_id, data_event_action, sync_config_enabled, is_reversible, create_time, last_update_by, last_update_time) VALUES ('level2', 'level1', 'W', 1, 0, SYSDATE, 'vlasov', SYSDATE);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 5
    BEGIN
        INSERT INTO sym_router (router_id, target_catalog_name, target_schema_name, target_table_name, source_node_group_id, target_node_group_id, router_type, router_expression, sync_on_update, sync_on_insert, sync_on_delete, use_source_catalog_schema, create_time, last_update_by, last_update_time, description)
        VALUES ('1_2_identity', null, null, null, 'level1', 'level2', 'default', null, 1, 1, 1, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 6
    BEGIN
        INSERT INTO sym_router (router_id, target_catalog_name, target_schema_name, target_table_name, source_node_group_id, target_node_group_id, router_type, router_expression, sync_on_update, sync_on_insert, sync_on_delete, use_source_catalog_schema, create_time, last_update_by, last_update_time, description)
        VALUES ('2_1_identity', null, null, null, 'level2', 'level1', 'default', null, 1, 1, 1, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 7
    BEGIN
        INSERT INTO sym_channel (channel_id, processing_order, max_batch_size, max_batch_to_send, max_data_to_route, extract_period_millis, enabled, use_old_data_to_route, use_row_data_to_route, use_pk_data_to_route, reload_flag, file_sync_flag, contains_big_lob, batch_algorithm, data_loader_type, description, queue, max_network_kbps, data_event_action, create_time, last_update_by, last_update_time) VALUES ('alarms', 1, 100000, 60, 100000, 0, 1, 1, 1, 1, 0, 0, 0, 'default', 'default', 'alarms from lane', 'default', 0.000, null, SYSDATE, 'vlasov', SYSDATE);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 8
    BEGIN
        INSERT INTO sym_channel (channel_id, processing_order, max_batch_size, max_batch_to_send, max_data_to_route, extract_period_millis, enabled, use_old_data_to_route, use_row_data_to_route, use_pk_data_to_route, reload_flag, file_sync_flag, contains_big_lob, batch_algorithm, data_loader_type, description, queue, max_network_kbps, data_event_action, create_time, last_update_by, last_update_time) VALUES ('codes', 1, 100000, 60, 100000, 0, 1, 1, 1, 1, 0, 0, 0, 'default', 'default', 'constant data from level2', 'default', 0.000, null, SYSDATE, 'vlasov', SYSDATE);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 9
    BEGIN
        INSERT INTO sym_channel (channel_id, processing_order, max_batch_size, max_batch_to_send, max_data_to_route, extract_period_millis, enabled, use_old_data_to_route, use_row_data_to_route, use_pk_data_to_route, reload_flag, file_sync_flag, contains_big_lob, batch_algorithm, data_loader_type, description, queue, max_network_kbps, data_event_action, create_time, last_update_by, last_update_time) VALUES ('config', 0, 2000, 100, 10000, 0, 1, 1, 1, 1, 0, 0, 1, 'default', 'default', null, 'default', 0.000, null, SYSDATE, 'vlasov', SYSDATE);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 10
    BEGIN
        INSERT INTO sym_channel (channel_id, processing_order, max_batch_size, max_batch_to_send, max_data_to_route, extract_period_millis, enabled, use_old_data_to_route, use_row_data_to_route, use_pk_data_to_route, reload_flag, file_sync_flag, contains_big_lob, batch_algorithm, data_loader_type, description, queue, max_network_kbps, data_event_action, create_time, last_update_by, last_update_time) VALUES ('counters', 1, 100000, 60, 100000, 0, 1, 1, 1, 1, 0, 0, 0, 'default', 'default', 'counters from lane', 'default', 0.000, null, SYSDATE, 'vlasov', SYSDATE);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 11
    BEGIN
        INSERT INTO sym_channel (channel_id, processing_order, max_batch_size, max_batch_to_send, max_data_to_route, extract_period_millis, enabled, use_old_data_to_route, use_row_data_to_route, use_pk_data_to_route, reload_flag, file_sync_flag, contains_big_lob, batch_algorithm, data_loader_type, description, queue, max_network_kbps, data_event_action, create_time, last_update_by, last_update_time) VALUES ('default', 99999, 1000, 100, 10000, 0, 1, 1, 1, 1, 0, 0, 0, 'default', 'default', null, 'default', 0.000, null, SYSDATE, 'vlasov', SYSDATE);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 12
    BEGIN
        INSERT INTO sym_channel (channel_id, processing_order, max_batch_size, max_batch_to_send, max_data_to_route, extract_period_millis, enabled, use_old_data_to_route, use_row_data_to_route, use_pk_data_to_route, reload_flag, file_sync_flag, contains_big_lob, batch_algorithm, data_loader_type, description, queue, max_network_kbps, data_event_action, create_time, last_update_by, last_update_time) VALUES ('dynamic', 99999, 1000, 100, 10000, 0, 1, 1, 1, 1, 0, 0, 0, 'default', 'default', null, 'default', 0.000, null, SYSDATE, 'vlasov', SYSDATE);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 13
    BEGIN
        INSERT INTO sym_channel (channel_id, processing_order, max_batch_size, max_batch_to_send, max_data_to_route, extract_period_millis, enabled, use_old_data_to_route, use_row_data_to_route, use_pk_data_to_route, reload_flag, file_sync_flag, contains_big_lob, batch_algorithm, data_loader_type, description, queue, max_network_kbps, data_event_action, create_time, last_update_by, last_update_time) VALUES ('filesync', 3, 100, 100, 10000, 0, 1, 1, 1, 1, 0, 1, 0, 'nontransactional', 'default', null, 'default', 0.000, null, SYSDATE, 'vlasov', SYSDATE);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 14
    BEGIN
        INSERT INTO sym_channel (channel_id, processing_order, max_batch_size, max_batch_to_send, max_data_to_route, extract_period_millis, enabled, use_old_data_to_route, use_row_data_to_route, use_pk_data_to_route, reload_flag, file_sync_flag, contains_big_lob, batch_algorithm, data_loader_type, description, queue, max_network_kbps, data_event_action, create_time, last_update_by, last_update_time) VALUES ('filesync_reload', 1, 10000, 100, 10000, 0, 1, 1, 1, 1, 1, 1, 0, 'nontransactional', 'default', null, 'default', 0.000, null, SYSDATE, 'vlasov', SYSDATE);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 15
    BEGIN
        INSERT INTO sym_channel (channel_id, processing_order, max_batch_size, max_batch_to_send, max_data_to_route, extract_period_millis, enabled, use_old_data_to_route, use_row_data_to_route, use_pk_data_to_route, reload_flag, file_sync_flag, contains_big_lob, batch_algorithm, data_loader_type, description, queue, max_network_kbps, data_event_action, create_time, last_update_by, last_update_time) VALUES ('heartbeat', 2, 100, 100, 10000, 0, 1, 1, 1, 1, 0, 0, 0, 'default', 'default', null, 'default', 0.000, null, SYSDATE, 'vlasov', SYSDATE);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 16
    BEGIN
        INSERT INTO sym_channel (channel_id, processing_order, max_batch_size, max_batch_to_send, max_data_to_route, extract_period_millis, enabled, use_old_data_to_route, use_row_data_to_route, use_pk_data_to_route, reload_flag, file_sync_flag, contains_big_lob, batch_algorithm, data_loader_type, description, queue, max_network_kbps, data_event_action, create_time, last_update_by, last_update_time) VALUES ('journeys', 1, 100000, 60, 100000, 0, 1, 1, 1, 1, 0, 0, 0, 'default', 'default', 'journeys information', 'default', 0.000, null, SYSDATE, 'vlasov', SYSDATE);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 17
    BEGIN
        INSERT INTO sym_channel (channel_id, processing_order, max_batch_size, max_batch_to_send, max_data_to_route, extract_period_millis, enabled, use_old_data_to_route, use_row_data_to_route, use_pk_data_to_route, reload_flag, file_sync_flag, contains_big_lob, batch_algorithm, data_loader_type, description, queue, max_network_kbps, data_event_action, create_time, last_update_by, last_update_time) VALUES ('monitor', 2, 100, 100, 500000, 0, 1, 1, 1, 1, 0, 0, 1, 'default', 'default', null, 'default', 0.000, null, SYSDATE, 'vlasov', SYSDATE);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 18
    BEGIN
        INSERT INTO sym_channel (channel_id, processing_order, max_batch_size, max_batch_to_send, max_data_to_route, extract_period_millis, enabled, use_old_data_to_route, use_row_data_to_route, use_pk_data_to_route, reload_flag, file_sync_flag, contains_big_lob, batch_algorithm, data_loader_type, description, queue, max_network_kbps, data_event_action, create_time, last_update_by, last_update_time) VALUES ('obe', 1, 100000, 60, 100000, 0, 1, 1, 1, 1, 0, 0, 0, 'default', 'default', 'obe information', 'default', 0.000, null, SYSDATE, 'vlasov', SYSDATE);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 19
    BEGIN
        INSERT INTO sym_channel (channel_id, processing_order, max_batch_size, max_batch_to_send, max_data_to_route, extract_period_millis, enabled, use_old_data_to_route, use_row_data_to_route, use_pk_data_to_route, reload_flag, file_sync_flag, contains_big_lob, batch_algorithm, data_loader_type, description, queue, max_network_kbps, data_event_action, create_time, last_update_by, last_update_time) VALUES ('parameters', 1, 100000, 60, 100000, 0, 1, 1, 1, 1, 0, 0, 0, 'default', 'default', 'lane parameters', 'default', 0.000, null, SYSDATE, 'vlasov', SYSDATE);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 20
    BEGIN
        INSERT INTO sym_channel (channel_id, processing_order, max_batch_size, max_batch_to_send, max_data_to_route, extract_period_millis, enabled, use_old_data_to_route, use_row_data_to_route, use_pk_data_to_route, reload_flag, file_sync_flag, contains_big_lob, batch_algorithm, data_loader_type, description, queue, max_network_kbps, data_event_action, create_time, last_update_by, last_update_time) VALUES ('photos', 1, 10, 10, 50, 0, 1, 0, 1, 1, 0, 0, 1, 'nontransactional', 'default', 'photos', 'default', 0.000, null, SYSDATE, 'vlasov', SYSDATE);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 21
    BEGIN
        INSERT INTO sym_channel (channel_id, processing_order, max_batch_size, max_batch_to_send, max_data_to_route, extract_period_millis, enabled, use_old_data_to_route, use_row_data_to_route, use_pk_data_to_route, reload_flag, file_sync_flag, contains_big_lob, batch_algorithm, data_loader_type, description, queue, max_network_kbps, data_event_action, create_time, last_update_by, last_update_time) VALUES ('plates', 1, 100, 1000, 100000, 0, 1, 1, 1, 1, 0, 0, 0, 'default', 'default', 'blacklisted plates', 'default', 0.000, null, SYSDATE, 'vlasov', SYSDATE);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 22
    BEGIN
        INSERT INTO sym_channel (channel_id, processing_order, max_batch_size, max_batch_to_send, max_data_to_route, extract_period_millis, enabled, use_old_data_to_route, use_row_data_to_route, use_pk_data_to_route, reload_flag, file_sync_flag, contains_big_lob, batch_algorithm, data_loader_type, description, queue, max_network_kbps, data_event_action, create_time, last_update_by, last_update_time) VALUES ('reload', 1, 10000, 1, 10000, 0, 1, 1, 1, 1, 1, 0, 0, 'default', 'default', null, 'default', 0.000, null, SYSDATE, 'vlasov', SYSDATE);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 23
    BEGIN
        INSERT INTO sym_channel (channel_id, processing_order, max_batch_size, max_batch_to_send, max_data_to_route, extract_period_millis, enabled, use_old_data_to_route, use_row_data_to_route, use_pk_data_to_route, reload_flag, file_sync_flag, contains_big_lob, batch_algorithm, data_loader_type, description, queue, max_network_kbps, data_event_action, create_time, last_update_by, last_update_time) VALUES ('reports', 1, 500, 500, 5000, 0, 1, 1, 1, 1, 0, 0, 0, 'nontransactional', 'default', 'fiscal reports data from lane', 'default', 0.000, null, SYSDATE, 'vlasov', SYSDATE);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 24
    BEGIN
        INSERT INTO sym_channel (channel_id, processing_order, max_batch_size, max_batch_to_send, max_data_to_route, extract_period_millis, enabled, use_old_data_to_route, use_row_data_to_route, use_pk_data_to_route, reload_flag, file_sync_flag, contains_big_lob, batch_algorithm, data_loader_type, description, queue, max_network_kbps, data_event_action, create_time, last_update_by, last_update_time) VALUES ('roaming_lists', 1, 2000000, 20, 2000000, 0, 1, 0, 0, 1, 0, 0, 0, 'default', 'default', 'roaming lists from L3', 'default', 0.000, null, SYSDATE, 'vlasov', SYSDATE);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 25
    BEGIN
        INSERT INTO sym_channel (channel_id, processing_order, max_batch_size, max_batch_to_send, max_data_to_route, extract_period_millis, enabled, use_old_data_to_route, use_row_data_to_route, use_pk_data_to_route, reload_flag, file_sync_flag, contains_big_lob, batch_algorithm, data_loader_type, description, queue, max_network_kbps, data_event_action, create_time, last_update_by, last_update_time) VALUES ('roaming_trans', 1, 50, 500, 10000, 0, 1, 1, 1, 1, 0, 0, 0, 'default', 'default', 'roaming transactional data from lane', 'default', 0.000, null, SYSDATE, 'vlasov', SYSDATE);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 26
    BEGIN
        INSERT INTO sym_channel (channel_id, processing_order, max_batch_size, max_batch_to_send, max_data_to_route, extract_period_millis, enabled, use_old_data_to_route, use_row_data_to_route, use_pk_data_to_route, reload_flag, file_sync_flag, contains_big_lob, batch_algorithm, data_loader_type, description, queue, max_network_kbps, data_event_action, create_time, last_update_by, last_update_time) VALUES ('staff', 1, 100000, 60, 100000, 0, 1, 1, 1, 1, 0, 0, 0, 'default', 'default', 'staff data from level2', 'default', 0.000, null, SYSDATE, 'vlasov', SYSDATE);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 27
    BEGIN
        INSERT INTO sym_channel (channel_id, processing_order, max_batch_size, max_batch_to_send, max_data_to_route, extract_period_millis, enabled, use_old_data_to_route, use_row_data_to_route, use_pk_data_to_route, reload_flag, file_sync_flag, contains_big_lob, batch_algorithm, data_loader_type, description, queue, max_network_kbps, data_event_action, create_time, last_update_by, last_update_time) VALUES ('tariffs', 1, 10000, 60, 100000, 0, 1, 1, 1, 1, 0, 0, 0, 'default', 'default', 'tariffs data from level2', 'default', 0.000, null, SYSDATE, 'vlasov', SYSDATE);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 28
    BEGIN
        INSERT INTO sym_channel (channel_id, processing_order, max_batch_size, max_batch_to_send, max_data_to_route, extract_period_millis, enabled, use_old_data_to_route, use_row_data_to_route, use_pk_data_to_route, reload_flag, file_sync_flag, contains_big_lob, batch_algorithm, data_loader_type, description, queue, max_network_kbps, data_event_action, create_time, last_update_by, last_update_time) VALUES ('titles', 1, 5000, 20, 100000, 0, 1, 1, 1, 1, 0, 0, 0, 'nontransactional', 'default', 'titles (csc and obu) data from level2', 'default', 0.000, null, SYSDATE, 'vlasov', SYSDATE);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 29
    BEGIN
        INSERT INTO sym_channel (channel_id, processing_order, max_batch_size, max_batch_to_send, max_data_to_route, extract_period_millis, enabled, use_old_data_to_route, use_row_data_to_route, use_pk_data_to_route, reload_flag, file_sync_flag, contains_big_lob, batch_algorithm, data_loader_type, description, queue, max_network_kbps, data_event_action, create_time, last_update_by, last_update_time) VALUES ('transactions', 1, 100, 500, 20000, 0, 1, 1, 1, 1, 0, 0, 0, 'default', 'default', 'transactional data from lane', 'default', 0.000, null, SYSDATE, 'vlasov', SYSDATE);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 30
    BEGIN
        INSERT INTO sym_channel (channel_id, processing_order, max_batch_size, max_batch_to_send, max_data_to_route, extract_period_millis, enabled, use_old_data_to_route, use_row_data_to_route, use_pk_data_to_route, reload_flag, file_sync_flag, contains_big_lob, batch_algorithm, data_loader_type, description, queue, max_network_kbps, data_event_action, create_time, last_update_by, last_update_time) VALUES ('vehicles', 1, 100000, 60, 100000, 0, 1, 1, 1, 1, 0, 0, 0, 'default', 'default', 'vehicles data from lane', 'default', 0.000, null, SYSDATE, 'vlasov', SYSDATE);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 31
    BEGIN
        INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('ETS_providers', null, null, 'ETS_providers', 'roaming_lists', 'reload', 1, 1, 1, 0, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 32
    BEGIN
        INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('alarms', null, null, 'alarms', 'alarms', 'reload', 1, 1, 0, 0, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 33
    BEGIN
        INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('blacklisted_plates', null, null, 'blacklisted_plates', 'plates', 'reload', 1, 1, 1, 1, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 34
    BEGIN
        INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('class_counters', null, null, 'class_counters', 'counters', 'reload', 1, 1, 0, 0, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 35
    BEGIN
        INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('documentinfo', null, null, 'documentinfo', 'codes', 'reload', 1, 1, 1, 1, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 36
    BEGIN
        INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('emergency_passages', null, null, 'emergency_passages', 'reports', 'reload', 1, 1, 0, 0, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 37
    BEGIN
        INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('emergency_types', null, null, 'emergency_types', 'parameters', 'reload', 1, 1, 1, 1, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 38
    BEGIN
        INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('farecodes', null, null, 'farecodes', 'tariffs', 'reload', 1, 1, 1, 1, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 39
    BEGIN
        INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('fareinfo', null, null, 'fareinfo', 'tariffs', 'reload', 1, 1, 1, 1, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 40
    BEGIN
        INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('fares', null, null, 'fares', 'tariffs', 'reload', 1, 1, 1, 1, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 41
    BEGIN
        INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('fiscaloperations', null, null, 'fiscaloperations', 'transactions', 'reload', 1, 1, 0, 0, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 42
    BEGIN
        INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('grnz', null, null, 'grnz', 'vehicles', 'reload', 1, 1, 0, 0, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 43
    BEGIN
        INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('ious', null, null, 'ious', 'reports', 'reload', 1, 1, 0, 0, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 44
    BEGIN
        INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('journeyinfo', null, null, 'journeyinfo', 'journeys', 'reload', 1, 1, 1, 1, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 45
    BEGIN
        INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('journeys', null, null, 'journeys', 'journeys', 'reload', 1, 1, 1, 1, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 46
    BEGIN
        INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('lane_ids', null, null, 'lane_ids', 'parameters', 'reload', 0, 0, 0, 1, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 47
    BEGIN
        INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('listinfo', null, null, 'listinfo', 'parameters', 'reload', 1, 1, 1, 1, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 48
    BEGIN
        INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('modulation', null, null, 'modulation', 'tariffs', 'reload', 1, 1, 1, 1, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 49
    BEGIN
        INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('modulationcodes', null, null, 'modulationcodes', 'tariffs', 'reload', 1, 1, 1, 1, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 50
    BEGIN
        INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('modulationinfo', null, null, 'modulationinfo', 'tariffs', 'reload', 1, 1, 1, 1, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 51
    BEGIN
        INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('mop_counters', null, null, 'mop_counters', 'counters', 'reload', 1, 1, 0, 0, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 52
    BEGIN
        INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('mopobservation_counters', null, null, 'mopobservation_counters', 'counters', 'reload', 1, 1, 0, 0, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 53
    BEGIN
        INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('mopobservationcodes', null, null, 'mopobservationcodes', 'codes', 'reload', 1, 1, 1, 1, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 54
    BEGIN
        INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('moptypes', null, null, 'moptypes', 'codes', 'reload', 1, 1, 1, 1, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 55
    BEGIN
        INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('obe_cardme', null, null, 'obe_cardme', 'obe', 'reload', 1, 1, 1, 1, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 56
    BEGIN
        INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('obe_issuers', null, null, 'obe_issuers', 'obe', 'reload', 1, 1, 1, 1, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 57
    BEGIN
        INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('obe_models', null, null, 'obe_models', 'obe', 'reload', 1, 1, 1, 1, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 58
    BEGIN
        INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('obu_data', null, null, 'obu_data', 'transactions', 'reload', 1, 1, 0, 0, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 59
    BEGIN
        INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('operation_counters', null, null, 'operation_counters', 'counters', 'reload', 1, 1, 0, 0, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 60
    BEGIN
        INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('operationcodes', null, null, 'operationcodes', 'codes', 'reload', 1, 1, 1, 1, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 61
    BEGIN
        INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('parameterinfo', null, null, 'parameterinfo', 'parameters', 'reload', 1, 1, 1, 1, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 62
    BEGIN
        INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('parameters', null, null, 'parameters', 'parameters', 'reload', 1, 1, 1, 1, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 63
    BEGIN
        INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('passageobservation_counters', null, null, 'passageobservation_counters', 'counters', 'reload', 1, 1, 0, 0, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 64
    BEGIN
        INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('passageobservationcodes', null, null, 'passageobservationcodes', 'codes', 'reload', 1, 1, 1, 1, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 65
    BEGIN
        INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('productinfo', null, null, 'productinfo', 'codes', 'reload', 1, 1, 1, 1, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 66
    BEGIN
        INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('receipt_params', null, null, 'receipt_params', 'parameters', 'reload', 1, 1, 1, 1, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 67
    BEGIN
        INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('removedvehicles', null, null, 'removedvehicles', 'vehicles', 'reload', 1, 1, 0, 0, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 68
    BEGIN
        INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('roaming_subscribers', null, null, 'roaming_subscribers', 'roaming_lists', 'reload', 1, 1, 1, 0, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 69
    BEGIN
        INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('roaming_transactions', null, null, 'roaming_transactions', 'roaming_trans', 'reload', 1, 1, 0, 0, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 70
    BEGIN
        INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('roaming_versions', null, null, 'roaming_versions', 'roaming_lists', 'reload', 1, 1, 1, 0, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 71
    BEGIN
        INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('rutoll_costs', null, null, 'rutoll_costs', 'tariffs', 'reload', 1, 1, 1, 0, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 72
    BEGIN
        INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('rutoll_versions', null, null, 'rutoll_versions', 'tariffs', 'reload', 1, 1, 1, 0, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 73
    BEGIN
        INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('slips', null, null, 'slips', 'reports', 'reload', 1, 1, 0, 0, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 74
    BEGIN
        INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('staff', null, null, 'staff', 'staff', 'reload', 1, 1, 1, 1, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 75
    BEGIN
        INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('staff_card', null, null, 'staff_card', 'staff', 'reload', 1, 1, 1, 1, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 76
    BEGIN
        INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('staffinfo', null, null, 'staffinfo', 'staff', 'reload', 0, 0, 0, 1, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 77
    BEGIN
        INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('subscribers', null, null, 'subscribers', 'titles', 'reload', 1, 1, 1, 0, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 78
    BEGIN
        INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('subscribers_ex', null, null, 'subscribers_ex', 'titles', 'reload', 1, 1, 1, 0, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 79
    BEGIN
        INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('transactions', null, null, 'transactions', 'transactions', 'reload', 1, 1, 0, 0, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 80
    BEGIN
        INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('transactions_ex', null, null, 'transactions_ex', 'reports', 'reload', 1, 1, 0, 0, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 81
    BEGIN
        INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('travel_times', null, null, 'travel_times', 'journeys', 'reload', 1, 1, 1, 1, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 82
    BEGIN
        INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('turn_report', null, null, 'turn_report', 'reports', 'reload', 1, 1, 0, 0, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 83
    BEGIN
        INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('turn_report_ex', null, null, 'turn_report_ex', 'reports', 'reload', 1, 1, 0, 0, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 84
    BEGIN
        INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('turns', null, null, 'turns', 'reports', 'reload', 1, 1, 0, 0, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 85
    BEGIN
        INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('photos', null, null, 'photos', 'photos', 'reload', 1, 1, 0, 0, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 1, 1, 0, 0, 0, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 86
    BEGIN
        INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('subscribers_generic', null, null, 'subscribers_generic', 'titles', 'reload', 1, 1, 1, 0, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 87
    BEGIN
        INSERT INTO sym_trigger (trigger_id, source_catalog_name, source_schema_name, source_table_name, channel_id, reload_channel_id, sync_on_update, sync_on_insert, sync_on_delete, sync_on_incoming_batch, name_for_update_trigger, name_for_insert_trigger, name_for_delete_trigger, sync_on_update_condition, sync_on_insert_condition, sync_on_delete_condition, custom_before_update_text, custom_before_insert_text, custom_before_delete_text, custom_on_update_text, custom_on_insert_text, custom_on_delete_text, external_select, tx_id_expression, channel_expression, excluded_column_names, included_column_names, sync_key_names, use_stream_lobs, use_capture_lobs, use_capture_old_data, use_handle_key_updates, stream_row, create_time, last_update_by, last_update_time, description) VALUES ('transaction_items', null, null, 'transaction_items', 'transactions', 'reload', 1, 1, 0, 0, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 0, 0, 1, 0, 0, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 88
    BEGIN
        INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('alarms', '1_2_identity', 1, 300, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 89
    BEGIN
        INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('blacklisted_plates', '2_1_identity', 1, 225, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 90
    BEGIN
        INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('class_counters', '1_2_identity', 1, 300, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 91
    BEGIN
        INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('documentinfo', '2_1_identity', 1, 210, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 92
    BEGIN
        INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('emergency_passages', '1_2_identity', 1, 190, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 93
    BEGIN
        INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('emergency_types', '2_1_identity', 1, 500, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 94
    BEGIN
        INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('farecodes', '2_1_identity', 1, 105, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 95
    BEGIN
        INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('fareinfo', '2_1_identity', 1, 105, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 96
    BEGIN
        INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('fares', '2_1_identity', 1, 105, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 97
    BEGIN
        INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('fiscaloperations', '1_2_identity', 1, 110, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 98
    BEGIN
        INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('grnz', '1_2_identity', 1, 134, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 99
    BEGIN
        INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('ious', '1_2_identity', 1, 190, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 100
    BEGIN
        INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('journeyinfo', '2_1_identity', 1, 200, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 101
    BEGIN
        INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('journeys', '2_1_identity', 1, 200, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 102
    BEGIN
        INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('lane_ids', '2_1_identity', 1, 500, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 103
    BEGIN
        INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('listinfo', '2_1_identity', 1, 500, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 104
    BEGIN
        INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('modulation', '2_1_identity', 1, 105, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 105
    BEGIN
        INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('modulationcodes', '2_1_identity', 1, 105, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 106
    BEGIN
        INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('modulationinfo', '2_1_identity', 1, 105, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 107
    BEGIN
        INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('mop_counters', '1_2_identity', 1, 300, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 108
    BEGIN
        INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('mopobservation_counters', '1_2_identity', 1, 300, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 109
    BEGIN
        INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('mopobservationcodes', '2_1_identity', 1, 210, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 110
    BEGIN
        INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('moptypes', '2_1_identity', 1, 210, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 111
    BEGIN
        INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('obe_cardme', '2_1_identity', 1, 200, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 112
    BEGIN
        INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('obe_issuers', '2_1_identity', 1, 200, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 113
    BEGIN
        INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('obe_models', '2_1_identity', 1, 200, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 114
    BEGIN
        INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('obu_data', '1_2_identity', 1, 110, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 115
    BEGIN
        INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('operation_counters', '1_2_identity', 1, 300, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 116
    BEGIN
        INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('operationcodes', '2_1_identity', 1, 210, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 117
    BEGIN
        INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('parameterinfo', '2_1_identity', 1, 500, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 118
    BEGIN
        INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('parameters', '2_1_identity', 1, 500, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 119
    BEGIN
        INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('passageobservation_counters', '1_2_identity', 1, 300, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 120
    BEGIN
        INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('passageobservationcodes', '2_1_identity', 1, 210, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 121
    BEGIN
        INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('productinfo', '2_1_identity', 1, 210, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 122
    BEGIN
        INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('receipt_params', '2_1_identity', 1, 500, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 123
    BEGIN
        INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('removedvehicles', '1_2_identity', 1, 300, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 124
    BEGIN
        INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('roaming_transactions', '1_2_identity', 1, 110, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 125
    BEGIN
        INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('rutoll_costs', '2_1_identity', 1, 105, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 126
    BEGIN
        INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('slips', '1_2_identity', 1, 190, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 127
    BEGIN
        INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('staff', '2_1_identity', 1, 205, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 128
    BEGIN
        INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('staff_card', '2_1_identity', 1, 205, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 129
    BEGIN
        INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('staffinfo', '2_1_identity', 0, 205, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 130
    BEGIN
        INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('subscribers_ex', '2_1_identity', 1, 110, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 131
    BEGIN
        INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('transactions', '1_2_identity', 1, 110, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 132
    BEGIN
        INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('transactions_ex', '1_2_identity', 1, 110, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 133
    BEGIN
        INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('travel_times', '2_1_identity', 1, 200, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 134
    BEGIN
        INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('turn_report', '1_2_identity', 1, 200, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 135
    BEGIN
        INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('turn_report_ex', '1_2_identity', 1, 200, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 136
    BEGIN
        INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('turns', '1_2_identity', 1, 200, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 137
    BEGIN
        INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('photos', '1_2_identity', 1, 300, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 138
    BEGIN
        INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('roaming_subscribers', '2_1_identity', 1, 110, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 139
    BEGIN
        INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('ETS_providers', '2_1_identity', 1, 110, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 140
    BEGIN
        INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('subscribers', '2_1_identity', 1, 110, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 141
    BEGIN
        INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('roaming_versions', '2_1_identity', 0, 110, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 142
    BEGIN
        INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('rutoll_versions', '2_1_identity', 1, 105, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 143
    BEGIN
        INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('subscribers_generic', '2_1_identity', 1, 110, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 144
    BEGIN
        INSERT INTO sym_trigger_router (trigger_id, router_id, enabled, initial_load_order, initial_load_select, initial_load_delete_stmt, ping_back_enabled, create_time, last_update_by, last_update_time, description) VALUES ('transaction_items', '1_2_identity', 1, 120, null, null, 0, SYSDATE, 'vlasov',SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 145
    BEGIN
        INSERT INTO sym_transform_table (transform_id, source_node_group_id, target_node_group_id, transform_point, source_catalog_name, source_schema_name, source_table_name, target_catalog_name, target_schema_name, target_table_name, update_first, update_action, delete_action, transform_order, column_policy, create_time, last_update_by, last_update_time, description) VALUES ('tr_alarms', 'level1', 'level2', 'EXTRACT', null, null, 'alarms', null, null, 'alarms', 0, 'UPDATE_COL', 'DEL_ROW', 1, 'SPECIFIED', SYSDATE, 'vlasov',SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 146
    BEGIN
        INSERT INTO sym_transform_table (transform_id, source_node_group_id, target_node_group_id, transform_point, source_catalog_name, source_schema_name, source_table_name, target_catalog_name, target_schema_name, target_table_name, update_first, update_action, delete_action, transform_order, column_policy, create_time, last_update_by, last_update_time, description) VALUES ('tr_fareinfo', 'level2', 'level1', 'LOAD', null, null, 'fareinfo', null, null, 'fareinfo', 0, 'UPDATE_COL', 'DEL_ROW', 1, 'SPECIFIED', SYSDATE, 'vlasov',SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 147
    BEGIN
        INSERT INTO sym_transform_table (transform_id, source_node_group_id, target_node_group_id, transform_point, source_catalog_name, source_schema_name, source_table_name, target_catalog_name, target_schema_name, target_table_name, update_first, update_action, delete_action, transform_order, column_policy, create_time, last_update_by, last_update_time, description) VALUES ('tr_fiscaloperations', 'level1', 'level2', 'EXTRACT', null, null, 'fiscaloperations', null, null, 'fiscaloperations', 0, 'UPDATE_COL', 'DEL_ROW', 1, 'SPECIFIED', SYSDATE, 'vlasov',SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 148
    BEGIN
        INSERT INTO sym_transform_table (transform_id, source_node_group_id, target_node_group_id, transform_point, source_catalog_name, source_schema_name, source_table_name, target_catalog_name, target_schema_name, target_table_name, update_first, update_action, delete_action, transform_order, column_policy, create_time, last_update_by, last_update_time, description) VALUES ('tr_grnz', 'level1', 'level2', 'EXTRACT', null, null, 'grnz', null, null, 'grnz', 0, 'UPDATE_COL', 'DEL_ROW', 1, 'SPECIFIED', SYSDATE, 'vlasov',SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 149
    BEGIN
        INSERT INTO sym_transform_table (transform_id, source_node_group_id, target_node_group_id, transform_point, source_catalog_name, source_schema_name, source_table_name, target_catalog_name, target_schema_name, target_table_name, update_first, update_action, delete_action, transform_order, column_policy, create_time, last_update_by, last_update_time, description) VALUES ('tr_ious', 'level1', 'level2', 'EXTRACT', null, null, 'ious', null, null, 'ious', 0, 'UPDATE_COL', 'DEL_ROW', 1, 'SPECIFIED', SYSDATE, 'vlasov',SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 150
    BEGIN
        INSERT INTO sym_transform_table (transform_id, source_node_group_id, target_node_group_id, transform_point, source_catalog_name, source_schema_name, source_table_name, target_catalog_name, target_schema_name, target_table_name, update_first, update_action, delete_action, transform_order, column_policy, create_time, last_update_by, last_update_time, description) VALUES ('tr_modulationinfo', 'level2', 'level1', 'LOAD', null, null, 'modulationinfo', null, null, 'modulationinfo', 0, 'UPDATE_COL', 'DEL_ROW', 1, 'SPECIFIED', SYSDATE, 'vlasov',SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 151
    BEGIN
        INSERT INTO sym_transform_table (transform_id, source_node_group_id, target_node_group_id, transform_point, source_catalog_name, source_schema_name, source_table_name, target_catalog_name, target_schema_name, target_table_name, update_first, update_action, delete_action, transform_order, column_policy, create_time, last_update_by, last_update_time, description) VALUES ('tr_obu_data', 'level1', 'level2', 'EXTRACT', null, null, 'obu_data', null, null, 'obu_data', 0, 'UPDATE_COL', 'DEL_ROW', 1, 'SPECIFIED', SYSDATE, 'vlasov',SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 152
    BEGIN
        INSERT INTO sym_transform_table (transform_id, source_node_group_id, target_node_group_id, transform_point, source_catalog_name, source_schema_name, source_table_name, target_catalog_name, target_schema_name, target_table_name, update_first, update_action, delete_action, transform_order, column_policy, create_time, last_update_by, last_update_time, description) VALUES ('tr_removedvehicles', 'level1', 'level2', 'EXTRACT', null, null, 'removedvehicles', null, null, 'removedvehicles', 0, 'UPDATE_COL', 'DEL_ROW', 1, 'SPECIFIED', SYSDATE, 'vlasov',SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 153
    BEGIN
        INSERT INTO sym_transform_table (transform_id, source_node_group_id, target_node_group_id, transform_point, source_catalog_name, source_schema_name, source_table_name, target_catalog_name, target_schema_name, target_table_name, update_first, update_action, delete_action, transform_order, column_policy, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_transactions', 'level1', 'level2', 'EXTRACT', null, null, 'roaming_transactions', null, null, 'roaming_transactions', 0, 'UPDATE_COL', 'DEL_ROW', 1, 'SPECIFIED', SYSDATE, 'vlasov',SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 154
    BEGIN
        INSERT INTO sym_transform_table (transform_id, source_node_group_id, target_node_group_id, transform_point, source_catalog_name, source_schema_name, source_table_name, target_catalog_name, target_schema_name, target_table_name, update_first, update_action, delete_action, transform_order, column_policy, create_time, last_update_by, last_update_time, description) VALUES ('tr_staff_card', 'level2', 'level1', 'LOAD', null, null, 'staff_card', null, null, 'staff_card', 0, 'UPDATE_COL', 'DEL_ROW', 1, 'SPECIFIED', SYSDATE, 'vlasov',SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 155
    BEGIN
        INSERT INTO sym_transform_table (transform_id, source_node_group_id, target_node_group_id, transform_point, source_catalog_name, source_schema_name, source_table_name, target_catalog_name, target_schema_name, target_table_name, update_first, update_action, delete_action, transform_order, column_policy, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', 'level1', 'level2', 'EXTRACT', null, null, 'transactions', null, null, 'transactions', 0, 'UPDATE_COL', 'DEL_ROW', 1, 'SPECIFIED', SYSDATE, 'vlasov',SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 156
    BEGIN
        INSERT INTO sym_transform_table (transform_id, source_node_group_id, target_node_group_id, transform_point, source_catalog_name, source_schema_name, source_table_name, target_catalog_name, target_schema_name, target_table_name, update_first, update_action, delete_action, transform_order, column_policy, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions_ex', 'level1', 'level2', 'EXTRACT', null, null, 'transactions_ex', null, null, 'transactions_ex', 0, 'UPDATE_COL', 'DEL_ROW', 1, 'SPECIFIED', SYSDATE, 'vlasov',SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 157
    BEGIN
        INSERT INTO sym_transform_table (transform_id, source_node_group_id, target_node_group_id, transform_point, source_catalog_name, source_schema_name, source_table_name, target_catalog_name, target_schema_name, target_table_name, update_first, update_action, delete_action, transform_order, column_policy, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', 'level1', 'level2', 'EXTRACT', null, null, 'turn_report', null, null, 'turn_report', 0, 'UPDATE_COL', 'DEL_ROW', 1, 'SPECIFIED', SYSDATE, 'vlasov',SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 158
    BEGIN
        INSERT INTO sym_transform_table (transform_id, source_node_group_id, target_node_group_id, transform_point, source_catalog_name, source_schema_name, source_table_name, target_catalog_name, target_schema_name, target_table_name, update_first, update_action, delete_action, transform_order, column_policy, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report_ex', 'level1', 'level2', 'EXTRACT', null, null, 'turn_report_ex', null, null, 'turn_report_ex', 0, 'UPDATE_COL', 'DEL_ROW', 1, 'SPECIFIED', SYSDATE, 'vlasov',SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 159
    BEGIN
        INSERT INTO sym_transform_table (transform_id, source_node_group_id, target_node_group_id, transform_point, source_catalog_name, source_schema_name, source_table_name, target_catalog_name, target_schema_name, target_table_name, update_first, update_action, delete_action, transform_order, column_policy, create_time, last_update_by, last_update_time, description) VALUES ('tr_turns', 'level1', 'level2', 'EXTRACT', null, null, 'turns', null, null, 'turns', 0, 'UPDATE_COL', 'DEL_ROW', 1, 'SPECIFIED', SYSDATE, 'vlasov',SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 160
    BEGIN
        INSERT INTO sym_transform_table (transform_id, source_node_group_id, target_node_group_id, transform_point, source_catalog_name, source_schema_name, source_table_name, target_catalog_name, target_schema_name, target_table_name, update_first, update_action, delete_action, transform_order, column_policy, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_versions', 'level2', 'level1', 'LOAD', null, null, '_roaming_versions', null, null, '_roaming_versions', 1, 'UPDATE_COL', 'DEL_ROW', 1, 'SPECIFIED', SYSDATE, 'vlasov',SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 161
    BEGIN
        INSERT INTO sym_transform_table (transform_id, source_node_group_id, target_node_group_id, transform_point, source_catalog_name, source_schema_name, source_table_name, target_catalog_name, target_schema_name, target_table_name, update_first, update_action, delete_action, transform_order, column_policy, create_time, last_update_by, last_update_time, description) VALUES ('tr_subscribers', 'level2', 'level1', 'LOAD', null, null, 'subscribers', null, null, 'subscribers', 0, 'UPDATE_COL', 'DEL_ROW', 1, 'SPECIFIED', SYSDATE, 'vlasov',SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 162
    BEGIN
        INSERT INTO sym_transform_table (transform_id, source_node_group_id, target_node_group_id, transform_point, source_catalog_name, source_schema_name, source_table_name, target_catalog_name, target_schema_name, target_table_name, update_first, update_action, delete_action, transform_order, column_policy, create_time, last_update_by, last_update_time, description) VALUES ('tr_ets_providers', 'level2', 'level1', 'LOAD', null, null, '_ETS_providers', null, null, '_ETS_providers', 1, 'UPDATE_COL', 'DEL_ROW', 1, 'SPECIFIED', SYSDATE, 'vlasov',SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 163
    BEGIN
        INSERT INTO sym_transform_table (transform_id, source_node_group_id, target_node_group_id, transform_point, source_catalog_name, source_schema_name, source_table_name, target_catalog_name, target_schema_name, target_table_name, update_first, update_action, delete_action, transform_order, column_policy, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_subscribers', 'level2', 'level1', 'LOAD', null, null, '_roaming_subscribers', null, null, '_roaming_subscribers', 1, 'UPDATE_COL', 'DEL_ROW', 1, 'SPECIFIED', SYSDATE, 'vlasov',SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 164
    BEGIN
        INSERT INTO sym_transform_table (transform_id, source_node_group_id, target_node_group_id, transform_point, source_catalog_name, source_schema_name, source_table_name, target_catalog_name, target_schema_name, target_table_name, update_first, update_action, delete_action, transform_order, column_policy, create_time, last_update_by, last_update_time, description) VALUES ('tr_photos', 'level1', 'level2', 'EXTRACT', null, null, 'photos', null, null, 'photos', 0, 'UPDATE_COL', 'DEL_ROW', 1, 'SPECIFIED', SYSDATE, 'vlasov',SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 165
    BEGIN
        INSERT INTO sym_transform_table (transform_id, source_node_group_id, target_node_group_id, transform_point, source_catalog_name, source_schema_name, source_table_name, target_catalog_name, target_schema_name, target_table_name, update_first, update_action, delete_action, transform_order, column_policy, create_time, last_update_by, last_update_time, description) VALUES ('tr_transaction_items', 'level1', 'level2', 'EXTRACT', null, null, 'transaction_items', null, null, 'transaction_items', 0, 'UPDATE_COL', 'DEL_ROW', 1, 'SPECIFIED', SYSDATE, 'vlasov',SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 166
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_alarms', '*', 'concession', 'concession', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 167
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_alarms', '*', 'dt', 'dt', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 168
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_alarms', '*', 'id', 'id', 0, 'identity', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 169
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_alarms', '*', 'lane', 'lane', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 170
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_alarms', '*', 'network', 'network', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 171
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_alarms', '*', 'operationcode', 'operationcode', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 172
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_alarms', '*', 'operator_id', 'operator_id', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 173
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_alarms', '*', 'passageobservationcode', 'passageobservationcode', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 174
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_alarms', '*', 'plaza', 'plaza', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 175
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_alarms', '*', 'transaction_id', 'transaction_id', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 176
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_alarms', '*', 'turn_id', 'turn_id', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 177
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_alarms', '*', 'uuid', 'uuid', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 178
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ets_providers', '*', 'AC_CRKeyReference', 'AC_CRKeyReference', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 179
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ets_providers', '*', 'AC_CR_Needed', 'AC_CR_Needed', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 180
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ets_providers', '*', 'ClassList', 'ClassList', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 181
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ets_providers', '*', 'Class_Control_needed', 'Class_Control_needed', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 182
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ets_providers', '*', 'Contract_authenticator', 'Contract_authenticator', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 183
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ets_providers', '*', 'EFCContextMark', 'EFCContextMark', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 184
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ets_providers', '*', 'ETSProviderId', 'ETSProviderId', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 185
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ets_providers', '*', 'EquipmentClass', 'EquipmentClass', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 186
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ets_providers', '*', 'Equipment_status', 'Equipment_status', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 187
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ets_providers', '*', 'IsLocal', 'IsLocal', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 188
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ets_providers', '*', 'Issuer_authenticator_Key', 'Issuer_authenticator_Key', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 189
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ets_providers', '*', 'Issuer_authenticator_attribute', 'Issuer_authenticator_attribute', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 190
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ets_providers', '*', 'Issuer_authenticator_treatment', 'Issuer_authenticator_treatment', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 191
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ets_providers', '*', 'ManufacturerID', 'ManufacturerID', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 192
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ets_providers', '*', 'OperatorKeyRef', 'OperatorKeyRef', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 193
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ets_providers', '*', 'Operator_authenticator_Key', 'Operator_authenticator_Key', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 194
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ets_providers', '*', 'Operator_authenticator_treat', 'Operator_authenticator_treat', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 195
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ets_providers', '*', 'PaymentMeansExpiryDate', 'PaymentMeansExpiryDate', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 196
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ets_providers', '*', 'ProductLabel', 'ProductLabel', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 197
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ets_providers', '*', 'Receiptdata_authenticator', 'Receiptdata_authenticator', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 198
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ets_providers', '*', 'RndOBU', 'RndOBU', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 199
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ets_providers', '*', 'SetMMI', 'SetMMI', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 200
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ets_providers', '*', 'TableVersion', 'TableVersion', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 201
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ets_providers', '*', 'VehicleAxles', 'VehicleAxles', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 202
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ets_providers', '*', 'VehicleClass', 'VehicleClass', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 203
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ets_providers', '*', 'VehicleDimensions', 'VehicleDimensions', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 204
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ets_providers', '*', 'VehicleLicencePlateNumber', 'VehicleLicencePlateNumber', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 205
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ets_providers', '*', 'VehicleSpecificCharacteristics', 'VehicleSpecificCharacteristics', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 206
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ets_providers', '*', 'VehicleWeightLimits', 'VehicleWeightLimits', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 207
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_fareinfo', '*', 'application_dt', 'application_dt', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 208
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_fareinfo', '*', 'creation_dt', 'creation_dt', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 209
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_fareinfo', '*', 'exit_network', 'exit_network', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 210
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_fareinfo', '*', 'exit_plaza', 'exit_plaza', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 211
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_fareinfo', '*', 'id', 'id', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 212
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_fareinfo', '*', 'version', 'table_version', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 213
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_fiscaloperations', '*', 'TurnUUID', 'TurnUUID', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 214
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_fiscaloperations', '*', 'UUID', 'UUID', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 215
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_fiscaloperations', '*', 'auth_number', 'auth_number', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 216
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_fiscaloperations', '*', 'balance_after', 'balance_after', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 217
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_fiscaloperations', '*', 'balance_before', 'balance_before', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 218
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_fiscaloperations', '*', 'card_id', 'card_id', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 219
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_fiscaloperations', '*', 'concession', 'concession', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 220
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_fiscaloperations', '*', 'dt', 'dt', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 221
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_fiscaloperations', '*', 'lane', 'lane', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 222
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_fiscaloperations', '*', 'money', 'money', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 223
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_fiscaloperations', '*', 'mop_number', 'mop_number', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 224
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_fiscaloperations', '*', 'mop_type', 'mop_type', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 225
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_fiscaloperations', '*', 'network', 'network', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 226
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_fiscaloperations', '*', 'operationcode', 'operationcode', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 227
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_fiscaloperations', '*', 'orig_id', 'id', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 228
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_fiscaloperations', '*', 'plaza', 'plaza', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 229
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_fiscaloperations', '*', 'prev_id', 'prev_id', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 230
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_fiscaloperations', '*', 'receipt_number', 'receipt_number', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 231
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_fiscaloperations', '*', 'response_code', 'response_code', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 232
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_fiscaloperations', '*', 'rrn', 'rrn', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 233
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_fiscaloperations', '*', 'terminal_id', 'terminal_id', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 234
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_grnz', '*', 'anpr_id', 'anpr_id', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 235
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_grnz', '*', 'dt_incoming', 'dt_incoming', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 236
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_grnz', '*', 'recognition_time', 'recognition_time', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 237
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_grnz', '*', 'recognized_plate', 'recognized_plate', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 238
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_grnz', '*', 'vehicleuuid', 'vehicleuuid', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 239
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ious', '*', 'concession', 'concession', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 240
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ious', '*', 'country', 'country', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 241
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ious', '*', 'document_number', 'document_number', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 242
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ious', '*', 'document_type', 'document_type', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 243
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ious', '*', 'dt', 'dt', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 244
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ious', '*', 'id', 'id', 0, 'identity', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 245
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ious', '*', 'iou_number', 'iou_number', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 246
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ious', '*', 'lane', 'lane', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 247
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ious', '*', 'name', 'name', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 248
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ious', '*', 'network', 'network', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 249
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ious', '*', 'patronymic', 'patronymic', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 250
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ious', '*', 'payment_date', 'payment_date', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 251
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ious', '*', 'pending', 'pending', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 252
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ious', '*', 'plate', 'plate', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 253
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ious', '*', 'plaza', 'plaza', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 254
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_ious', '*', 'surname', 'surname', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 255
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_modulationinfo', '*', 'application_dt', 'application_dt', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 256
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_modulationinfo', '*', 'creation_dt', 'creation_dt', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 257
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_modulationinfo', '*', 'id', 'id', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 258
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_modulationinfo', '*', 'version', 'table_version', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 259
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_obu_data', '*', 'concession', 'concession', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 260
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_obu_data', '*', 'data', 'data', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 261
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_obu_data', '*', 'dt', 'dt', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 262
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_obu_data', '*', 'id', 'id', 0, 'identity', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 263
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_obu_data', '*', 'lane', 'lane', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 264
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_obu_data', '*', 'network', 'network', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 265
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_obu_data', '*', 'operator_id', 'operator_id', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 266
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_obu_data', '*', 'plaza', 'plaza', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 267
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_obu_data', '*', 'transaction_id', 'transaction_id', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 268
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_obu_data', '*', 'turnuuid', 'turnuuid', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 269
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_photos', '*', 'dt', 'dt', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 270
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_photos', '*', 'orig_id', 'id', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 271
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_photos', '*', 'photo', 'photo', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 272
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_photos', '*', 'prev_id', 'prev_id', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 273
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_photos', '*', 'vehicleuuid', 'vehicleuuid', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 274
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_removedvehicles', '*', 'UUID', 'UUID', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 275
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_removedvehicles', '*', 'class', 'class', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 276
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_removedvehicles', '*', 'country', 'country', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 277
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_removedvehicles', '*', 'device_delete_vehicle', 'device_delete_vehicle', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 278
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_removedvehicles', '*', 'dt', 'dt', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 279
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_removedvehicles', '*', 'lane', 'lane', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 280
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_removedvehicles', '*', 'network', 'network', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 281
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_removedvehicles', '*', 'orig_id', 'id', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 282
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_removedvehicles', '*', 'plaza', 'plaza', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 283
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_removedvehicles', '*', 'prev_id', 'prev_id', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 284
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_removedvehicles', '*', 'society', 'society', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 285
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_subscribers', '*', 'Concession', 'Concession', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 286
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_subscribers', '*', 'Country', 'Country', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 287
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_subscribers', '*', 'EFCContextMark', 'EFCContextMark', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 288
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_subscribers', '*', 'ETSProviderId', 'ETSProviderId', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 289
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_subscribers', '*', 'Expirydate', 'Expirydate', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 290
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_subscribers', '*', 'Lane', 'Lane', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 291
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_subscribers', '*', 'Network', 'Network', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 292
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_subscribers', '*', 'ObuMediaType', 'ObuMediaType', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 293
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_subscribers', '*', 'PAN', 'PAN', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 294
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_subscribers', '*', 'Plaza', 'Plaza', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 295
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_subscribers', '*', 'StatusColor', 'StatusColor', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 296
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_subscribers', '*', 'StatusInvalid', 'StatusInvalid', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 297
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_subscribers', '*', 'StatusSection', 'StatusSection', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 298
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_subscribers', '*', 'VehicleClass', 'VehicleClass', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 299
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_transactions', '*', 'AuthenticationKeyResult', 'AuthenticationKeyResult', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 300
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_transactions', '*', 'ChargePointId', 'ChargePointId', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 301
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_transactions', '*', 'ChargePointIdEntry', 'ChargePointIdEntry', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 302
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_transactions', '*', 'ChargedVehicleClass', 'ChargedVehicleClass', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 303
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_transactions', '*', 'DateTime', 'DateTime', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 304
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_transactions', '*', 'DateTimeEntry', 'DateTimeEntry', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 305
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_transactions', '*', 'EFCContextMark', 'EFCContextMark', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 306
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_transactions', '*', 'ETSProviderId', 'ETSProviderId', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 307
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_transactions', '*', 'ETSProvidersVersion', 'ETSProvidersVersion', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 308
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_transactions', '*', 'LaneId', 'LaneId', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 309
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_transactions', '*', 'LaneIdEntry', 'LaneIdEntry', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 310
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_transactions', '*', 'PaymentMeans', 'PaymentMeans', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 311
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_transactions', '*', 'READDATA', 'READDATA', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 312
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_transactions', '*', 'RoamingSubscribersVersion', 'RoamingSubscribersVersion', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 313
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_transactions', '*', 'RoamingSubscribersVersionDelta', 'RoamingSubscribersVersionDelta', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 314
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_transactions', '*', 'SectionId', 'SectionId', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 315
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_transactions', '*', 'TollChargerId', 'TollChargerId', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 316
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_transactions', '*', 'TransactionAmount', 'TransactionAmount', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 317
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_transactions', '*', 'TransactionUUID', 'TransactionUUID', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 318
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_transactions', '*', 'TypeofReading', 'TypeofReading', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 319
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_transactions', '*', 'VST', 'VST', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 320
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_transactions', '*', 'VehicleUUID', 'VehicleUUID', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 321
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_versions', '*', 'DT', 'DT', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 322
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_versions', '*', 'ETSProviderId', 'ETSProviderId', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 323
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_versions', '*', 'ETSProvidersVersion', 'ETSProvidersVersion', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 324
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_versions', '*', 'RoamingSubscribersVersion', 'RoamingSubscribersVersion', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 325
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_roaming_versions', '*', 'RoamingSubscribersVersionDelta', 'RoamingSubscribersVersionDelta', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 326
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_staff_card', '*', 'dt', 'dt', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 327
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_staff_card', '*', 'exp_dt', 'exp_dt', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 328
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_staff_card', '*', 'id', 'id', 0, 'identity', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 329
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_staff_card', '*', 'issuerid', 'issuerid', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 330
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_staff_card', '*', 'owner_id', 'owner_id', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 331
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_staff_card', '*', 'pin', 'pin', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 332
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_staff_card', '*', 'secu_level', 'secu_level', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 333
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_staff_card', '*', 'serial_number', 'serial_number', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 334
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_staff_card', '*', 'status', 'status', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 335
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_staff_card', '*', 'table_version', 'table_version', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 336
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_subscribers', '*', 'amount', 'amount', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 337
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_subscribers', '*', 'blacklisted', 'blacklisted', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 338
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_subscribers', '*', 'expiry_dt', 'expiry_dt', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 339
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_subscribers', '*', 'id', 'id', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 340
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_subscribers', '*', 'iin', 'iin', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 341
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_subscribers', '*', 'insertl2_dt', 'insertl2_dt', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 342
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_subscribers', '*', 'journey_restriction_code', 'journey_restriction_code', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 343
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_subscribers', '*', 'max_class_allowed', 'max_class_allowed', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 344
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_subscribers', '*', 'media', 'media', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 345
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_subscribers', '*', 'media_uid', 'media_uid', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 346
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_subscribers', '*', 'pan', 'pan', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 347
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_subscribers', '*', 'product_code', 'product_code', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 348
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_subscribers', '*', 'product_type', 'product_type', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 349
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_subscribers', '*', 'table_version', 'table_version', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 350
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_subscribers', '*', 'validity_dt', 'validity_dt', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 351
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'UUID', 'UUID', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 352
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'anpr_id', 'anpr_id', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 353
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'auth_number', 'auth_number', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 354
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'balance_after', 'balance_after', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 355
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'balance_before', 'balance_before', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 356
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'card_id', 'card_id', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 357
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'country', 'country', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 358
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'device_add_vehicle', 'device_add_vehicle', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 359
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'device_set_class', 'device_set_class', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 360
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'dt', 'dt', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 361
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'entry_dt', 'entry_dt', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 362
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'entry_lane', 'entry_lane', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 363
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'entry_plaza', 'entry_plaza', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 364
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'fare', 'fare', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 365
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'fare_table_version', 'fare_table_version', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 366
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'fare_type', 'fare_type', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 367
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'insertl1_dt', 'insertl1_dt', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 368
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'iou_number', 'iou_number', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 369
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'lane', 'lane', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 370
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'lane_mode', 'lane_mode', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 371
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'modulation_code', 'modulation_code', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 372
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'modulation_table_version', 'modulation_table_version', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 373
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'mop_expires', 'mop_expires', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 374
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'mop_number', 'mop_number', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 375
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'mop_observ_code', 'mop_observ_code', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 376
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'mop_type', 'mop_type', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 377
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'network', 'network', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 378
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'operatorid', 'operatorid', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 379
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'orig_id', 'id', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 380
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'pasage_observ_code', 'pasage_observ_code', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 381
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'passage_type', 'passage_type', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 382
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'plaza', 'plaza', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 383
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'post_classification', 'post_classification', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 384
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'pre_classification', 'pre_classification', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 385
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'prev_id', 'prev_id', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 386
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'receipt_number', 'receipt_number', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 387
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'recognition_time', 'recognition_time', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 388
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'recognized_plate', 'recognized_plate', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 389
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'response_code', 'response_code', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 390
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'rrn', 'rrn', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 391
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'society', 'society', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 392
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'start_payment_dt', 'start_payment_dt', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 393
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'terminal_id', 'terminal_id', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 394
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'transaction_count', 'transaction_count', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 395
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'turnuuid', 'turnuuid', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 396
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'vehicle_class', 'vehicle_class', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 397
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'vehicleuuid', 'vehicleuuid', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 398
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions_ex', '*', 'UUID', 'UUID', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 399
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions_ex', '*', 'eklz', 'eklz', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 400
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions_ex', '*', 'kkm', 'kkm', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 401
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions_ex', '*', 'rse', 'rse', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 402
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', '*', 'UUID', 'UUID', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 403
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', '*', 'bd_money', 'bd_money', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 404
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', '*', 'begin_money', 'begin_money', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 405
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', '*', 'cash', 'cash', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 406
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', '*', 'cash_receipt_count', 'cash_receipt_count', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 407
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', '*', 'cash_return', 'cash_return', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 408
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', '*', 'cash_return_count', 'cash_return_count', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 409
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', '*', 'country', 'country', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 410
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', '*', 'ctape_count', 'ctape_count', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 411
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', '*', 'dt_close', 'dt_close', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 412
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', '*', 'dt_open', 'dt_open', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 413
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', '*', 'dt_operday', 'dt_operday', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 414
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', '*', 'end_money', 'end_money', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 415
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', '*', 'first_recpt_num', 'first_recpt_num', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 416
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', '*', 'fisc_cash', 'fisc_cash', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 417
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', '*', 'fisc_cash_return', 'fisc_cash_return', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 418
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', '*', 'fisc_money', 'fisc_money', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 419
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', '*', 'fisc_noncash', 'fisc_noncash', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 420
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', '*', 'fisc_noncash_return', 'fisc_noncash_return', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 421
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', '*', 'lane', 'lane', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 422
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', '*', 'last_recpt_num', 'last_recpt_num', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 423
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', '*', 'network', 'network', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 424
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', '*', 'noncash', 'noncash', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 425
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', '*', 'noncash_receipt_count', 'noncash_receipt_count', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 426
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', '*', 'noncash_return', 'noncash_return', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 427
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', '*', 'noncash_return_count', 'noncash_return_count', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 428
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', '*', 'orig_id', 'id', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 429
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', '*', 'passage_count', 'passage_count', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 430
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', '*', 'plaza', 'plaza', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 431
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', '*', 'prev_id', 'prev_id', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 432
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', '*', 'society', 'society', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 433
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', '*', 'total_receipt_count', 'total_receipt_count', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 434
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', '*', 'turn_number', 'turn_number', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 435
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', '*', 'turnbegin_cash', 'turnbegin_cash', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 436
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', '*', 'turnbegin_noncash', 'turnbegin_noncash', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 437
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', '*', 'turnbegin_return_cash', 'turnbegin_return_cash', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 438
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', '*', 'turnbegin_return_noncash', 'turnbegin_return_noncash', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 439
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report_ex', '*', 'UUID', 'UUID', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 440
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report_ex', '*', 'eklz', 'eklz', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 441
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report_ex', '*', 'kkm', 'kkm', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 442
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report_ex', '*', 'zreport_no', 'zreport_no', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 443
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turns', '*', 'UUID', 'UUID', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 444
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turns', '*', 'begin_money', 'begin_money', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 445
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turns', '*', 'begindt', 'begindt', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 446
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turns', '*', 'country', 'country', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 447
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turns', '*', 'dt', 'dt', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 448
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turns', '*', 'first_recpt_num', 'first_recpt_num', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 449
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turns', '*', 'lane', 'lane', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 450
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turns', '*', 'lane_mode', 'lane_mode', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 451
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turns', '*', 'network', 'network', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 452
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turns', '*', 'operatorid', 'operatorid', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 453
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turns', '*', 'orig_id', 'id', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 454
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turns', '*', 'plaza', 'plaza', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 455
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turns', '*', 'prev_id', 'prev_id', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 456
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turns', '*', 'society', 'society', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 457
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turns', '*', 'state', 'state', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 458
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions', '*', 'device_id', 'device_id', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 459
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report_ex', '*', 'fiscal_sign', 'fiscal_sign', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 460
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report_ex', '*', 'fd_not_sent_dt', 'fd_not_sent_dt', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 461
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report_ex', '*', 'fd_number', 'fd_number', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 462
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report_ex', '*', 'fd_not_sent_first_index', 'fd_not_sent_first_index', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 463
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report_ex', '*', 'fd_not_sent_count', 'fd_not_sent_count', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 464
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report_ex', '*', 'fd_count', 'fd_count', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 465
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report_ex', '*', 'non_nullable_end_incoming', 'non_nullable_end_incoming', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 466
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report_ex', '*', 'non_nullable_begin_incoming', 'non_nullable_begin_incoming', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 467
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transactions_ex', '*', 'nfd', 'nfd', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 468
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report_ex', '*', 'device_id', 'device_id', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 469
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', '*', 'device_id', 'device_id', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 470
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turns', '*', 'device_id', 'device_id', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 471
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transaction_items', '*', 'uuid', 'uuid', 1, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 472
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transaction_items', '*', 'vehicleuuid', 'vehicleuuid', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 473
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transaction_items', '*', 'plate', 'plate', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 474
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transaction_items', '*', 'fare', 'fare', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 475
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transaction_items', '*', 'vehicle_class', 'vehicle_class', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 476
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transaction_items', '*', 'seq_number', 'seq_number', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 477
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transaction_items', '*', 'ext_data', 'ext_data', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 478
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transaction_items', '*', 'insertl1_dt', 'insertl1_dt', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 479
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_transaction_items', '*', 'is_tractor_truck', 'is_tractor_truck', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 480
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_turn_report', '*', 'operatorid', 'operatorid', 0, 'copy', null, 1, null, 'Vlasov', null, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 481
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_grnz', '*', 'is_back', 'is_back', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 482
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_grnz', '*', 'country', 'country', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 483
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_grnz', '*', 'reliability', 'reliability', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 484
    BEGIN
        INSERT INTO sym_transform_column (transform_id, include_on, target_column_name, source_column_name, pk, transform_type, transform_expression, transform_order, create_time, last_update_by, last_update_time, description) VALUES ('tr_photos', '*', 'type', 'type', 0, 'copy', null, 1, SYSDATE, 'vlasov', SYSDATE, null);
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            NULL;
    END;
    -- statement 485
    update sym_transform_column set
      transform_type = 'bsh',
      transform_expression = 'if (currentValue.equals("0000-00-00 00:00:00")) { return -62170167600000L; } else { return currentValue; }'
    where transform_id='tr_transactions' and target_column_name='mop_expires';
    -- statement 486
    update sym_transform_column set
      transform_type = 'bsh',
      transform_expression = 'if (currentValue.equals("0000-00-00 00:00:00")) { return -62170167600000L; } else { return currentValue; }'
    where transform_id='tr_transactions' and target_column_name='recognition_time';
    -- statement 487
    update sym_transform_column set
      transform_type = 'bsh',
      transform_expression = 'if (currentValue.equals("0000-00-00 00:00:00")) { return -62170167600000L; } else { return currentValue; }'
    where transform_id='tr_transactions' and target_column_name='entry_dt';
    -- statement 488
    update sym_transform_column set
      transform_type = 'bsh',
      transform_expression = 'if (currentValue.equals("0000-00-00 00:00:00")) { return -62170167600000L; } else { return currentValue; }'
    where transform_id='tr_turn_report' and target_column_name='dt_operday';
    -- statement 489
    update sym_transform_column set
      transform_type = 'bsh',
      transform_expression = 'if (currentValue.equals("0000-00-00 00:00:00")) { return -62170167600000L; } else { return currentValue; }'
    where transform_id='tr_turn_report_ex' and target_column_name='fd_not_sent_dt';
    -- statement 490
    update sym_transform_column set
      transform_type = 'bsh',
      transform_expression = 'if (currentValue.equals("0000-00-00 00:00:00")) { return -62170167600000L; } else { return currentValue; }'
    where transform_id='tr_roaming_transactions' and target_column_name='DateTimeEntry';

    COMMIT;
END;
