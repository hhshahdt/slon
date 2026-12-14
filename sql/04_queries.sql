SET search_path TO service, public;
-- Q01: активные заказы за период
SELECT order_id,created_at,due_date,status FROM orders WHERE status IN ('new','diagnostics','in_progress','waiting_parts') AND created_at::date BETWEEN CURRENT_DATE-30 AND CURRENT_DATE ORDER BY created_at DESC;
-- Q02: поиск клиента/устройства по части текста
SELECT c.full_name,e.brand,e.model FROM clients c LEFT JOIN equipment e USING(client_id) WHERE c.full_name ILIKE '%клиент 1%' OR e.brand ILIKE '%len%' OR e.model ILIKE '%модель-1%';
-- Q03: заказ, клиент, устройство, ответственный (JOIN 4 таблиц)
SELECT o.order_id,c.full_name,e.brand,e.model,emp.full_name AS employee,o.status FROM orders o JOIN equipment e USING(equipment_id) JOIN clients c USING(client_id) JOIN employees emp USING(employee_id);
-- Q04: все клиенты, включая без заказов
SELECT c.client_id,c.full_name,COUNT(o.order_id) AS order_count FROM clients c LEFT JOIN equipment e USING(client_id) LEFT JOIN orders o USING(equipment_id) GROUP BY c.client_id,c.full_name ORDER BY c.full_name;
-- Q05: стоимость каждого заказа
SELECT o.order_id,COALESCE(SUM(os.quantity*os.unit_price),0)::numeric(12,2) AS total FROM orders o LEFT JOIN order_services os USING(order_id) GROUP BY o.order_id ORDER BY o.order_id;
-- Q06: сотрудники с не менее чем двумя завершёнными заказами
SELECT emp.employee_id,emp.full_name,COUNT(*) AS completed_count FROM employees emp JOIN orders o USING(employee_id) WHERE o.status='completed' GROUP BY emp.employee_id,emp.full_name HAVING COUNT(*)>=2;
-- Q07: заказы дороже средней стоимости
WITH totals AS (SELECT order_id,SUM(quantity*unit_price) total FROM order_services GROUP BY order_id) SELECT * FROM totals WHERE total>(SELECT AVG(total) FROM totals);
-- Q08: просроченные незавершённые заказы
SELECT order_id,status,due_date FROM orders WHERE due_date<CURRENT_DATE AND status NOT IN ('completed','cancelled') ORDER BY due_date;
-- Q09: наиболее востребованные услуги
SELECT s.service_name,SUM(os.quantity) units FROM services s JOIN order_services os USING(service_id) GROUP BY s.service_id,s.service_name ORDER BY units DESC LIMIT 10;
-- Q10: месячная сводка по статусам и сумме завершённых заказов
SELECT date_trunc('month',o.created_at)::date AS month,COUNT(DISTINCT o.order_id) AS orders_count,COUNT(DISTINCT o.order_id) FILTER(WHERE o.status='completed') AS completed_count,COALESCE(SUM(os.quantity*os.unit_price) FILTER(WHERE o.status='completed'),0)::numeric(12,2) AS completed_total FROM orders o LEFT JOIN order_services os USING(order_id) WHERE o.created_at>=date_trunc('month',CURRENT_DATE)-INTERVAL '1 month' GROUP BY date_trunc('month',o.created_at) ORDER BY month;
