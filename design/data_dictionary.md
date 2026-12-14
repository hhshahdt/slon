# Словарь данных

| Таблица | Назначение | Ключевые ограничения |
|---|---|---|
| clients | Клиенты | PK client_id; UNIQUE phone/email; NOT NULL full_name |
| employees | Сотрудники | PK employee_id; обязательные ФИО и должность |
| equipment_types | Типы техники | PK equipment_type_id; UNIQUE type_name |
| equipment | Устройства клиентов | PK equipment_id; FK client_id, equipment_type_id; UNIQUE serial_number |
| services | Услуги | PK service_id; UNIQUE service_name; CHECK base_price >= 0 |
| orders | Заказы | PK order_id; FK equipment_id, employee_id; CHECK status и даты |
| order_services | Позиции заказа | составной PK; FK order_id/service_id; CHECK quantity > 0, unit_price >= 0 |
| order_status_history | История статусов | PK history_id; FK order_id, changed_by |

Связь M:N между заказами и услугами разрешена order_services.
