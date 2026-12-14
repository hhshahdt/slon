SET search_path TO service,public;
-- I01: история заказов по устройству
CREATE INDEX idx_orders_equipment_created ON orders(equipment_id,created_at DESC);
-- I02: фильтрация по статусу и сроку
CREATE INDEX idx_orders_status_due ON orders(status,due_date);
-- I03: временные диапазоны
CREATE INDEX idx_orders_created_at ON orders(created_at DESC);
ANALYZE orders;
EXPLAIN (ANALYZE,BUFFERS) SELECT order_id,status,due_date FROM orders WHERE status='in_progress' AND due_date<CURRENT_DATE;
EXPLAIN (ANALYZE,BUFFERS) SELECT order_id,equipment_id,created_at FROM orders WHERE created_at>=CURRENT_DATE-INTERVAL '7 days' ORDER BY created_at DESC;
