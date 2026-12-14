# ER-модель
```mermaid
erDiagram
 CLIENTS ||--o{ EQUIPMENT : owns
 EQUIPMENT_TYPES ||--o{ EQUIPMENT : classifies
 EQUIPMENT ||--o{ ORDERS : receives
 EMPLOYEES ||--o{ ORDERS : handles
 ORDERS ||--o{ ORDER_SERVICES : contains
 SERVICES ||--o{ ORDER_SERVICES : included
 ORDERS ||--o{ ORDER_STATUS_HISTORY : tracks
```
