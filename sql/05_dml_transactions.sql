SET search_path TO service,public;
-- D01: заказ и позиции в одной транзакции
BEGIN; WITH n AS (INSERT INTO orders(equipment_id,employee_id,due_date,status,problem_description) VALUES(1,1,CURRENT_DATE+7,'new','Контрольный заказ D01') RETURNING order_id) INSERT INTO order_services SELECT order_id,1,1,(SELECT base_price FROM services WHERE service_id=1) FROM n; COMMIT;
-- D02: перевести отдельный заказ in_progress в completed
BEGIN; WITH target AS (SELECT order_id FROM orders WHERE status='in_progress' ORDER BY order_id LIMIT 1) UPDATE orders SET status='completed',completed_at=CURRENT_TIMESTAMP WHERE order_id IN (SELECT order_id FROM target); COMMIT;
-- D03: удалить только тестовую запись D01
BEGIN; DELETE FROM orders WHERE problem_description='Контрольный заказ D01'; COMMIT;
-- D04: проверить ROLLBACK без изменения исходных данных
BEGIN; UPDATE orders SET problem_description='Временное изменение' WHERE order_id=(SELECT MIN(order_id) FROM orders); ROLLBACK; SELECT order_id,problem_description FROM orders WHERE order_id=(SELECT MIN(order_id) FROM orders);
