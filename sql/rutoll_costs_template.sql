-- Bind variables. Pass dates as TIMESTAMP. Commit separately after verification.
INSERT INTO rutoll_costs
(id, prev_plaza, plaza, vehicle_class, dt_start, dt_end, cost, msg,
 travel_time, table_version, priority, modulationcode, insert_dt)
VALUES
(:id, :prev_plaza, :plaza, :vehicle_class, :dt_start, :dt_end, :cost, :msg,
 :travel_time, :table_version, :priority, :modulationcode, :insert_dt);
