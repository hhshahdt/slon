-- Выполнять владельцем БД. Пароли задавать отдельно, не хранить в проекте.
CREATE ROLE service_operator LOGIN;
CREATE ROLE service_observer LOGIN;
REVOKE ALL ON DATABASE service_center FROM PUBLIC;
GRANT CONNECT ON DATABASE service_center TO service_operator,service_observer;
REVOKE ALL ON SCHEMA service FROM PUBLIC;
GRANT USAGE ON SCHEMA service TO service_operator,service_observer;
GRANT SELECT ON ALL TABLES IN SCHEMA service TO service_operator,service_observer;
GRANT INSERT,UPDATE ON service.orders,service.order_services TO service_operator;
GRANT USAGE,SELECT ON ALL SEQUENCES IN SCHEMA service TO service_operator;
REVOKE INSERT,UPDATE,DELETE,TRUNCATE,REFERENCES,TRIGGER ON ALL TABLES IN SCHEMA service FROM service_observer;
REVOKE INSERT,UPDATE,DELETE,TRUNCATE,REFERENCES,TRIGGER ON ALL TABLES IN SCHEMA service FROM service_operator;
GRANT INSERT,UPDATE ON service.orders,service.order_services TO service_operator;
GRANT USAGE,SELECT ON ALL SEQUENCES IN SCHEMA service TO service_operator;
