
# Entity Relationship Diagram

## Online Food Delivery Database

The following ER diagram represents the database structure of the
FoodFlow Online Food Delivery Management System.

```mermaid
erDiagram

    CUSTOMERS ||--o{ ORDERS : places
    RESTAURANTS ||--o{ ORDERS : receives
    RESTAURANTS ||--o{ MENU_ITEMS : offers
    ORDERS ||--|{ ORDER_ITEMS : contains
    MENU_ITEMS ||--o{ ORDER_ITEMS : appears_in
    ORDERS ||--o| PAYMENTS : has
    ORDERS ||--o| DELIVERIES : has
    DELIVERY_PARTNERS o|--o{ DELIVERIES : handles

    CUSTOMERS {
        int customer_id PK
        varchar full_name
        varchar email UK
        varchar phone UK
        varchar address
        varchar city
    }

    RESTAURANTS {
        int restaurant_id PK
        varchar restaurant_name
        varchar cuisine_type
        varchar address
        varchar city
        boolean is_active
    }

    MENU_ITEMS {
        int menu_item_id PK
        int restaurant_id FK
        varchar item_name
        decimal price
        boolean is_available
    }

    DELIVERY_PARTNERS {
        int partner_id PK
        varchar partner_name
        varchar phone UK
        varchar vehicle_type
        boolean is_active
    }

    ORDERS {
        int order_id PK
        int customer_id FK
        int restaurant_id FK
        datetime order_datetime
        varchar order_status
        varchar delivery_address
    }

    ORDER_ITEMS {
        int order_item_id PK
        int order_id FK
        int menu_item_id FK
        int quantity
        decimal unit_price
    }

    PAYMENTS {
        int payment_id PK
        int order_id FK
        varchar payment_method
        varchar payment_status
        decimal amount
        datetime payment_datetime
    }

    DELIVERIES {
        int delivery_id PK
        int order_id FK
        int partner_id FK
        datetime pickup_datetime
        datetime delivered_datetime
        varchar delivery_status
    }
```

## Entity Descriptions

1. CUSTOMERS: Stores customer information.
2. RESTAURANTS: Stores restaurant details.
3. MENU_ITEMS: Stores food items offered by restaurants.
4. DELIVERY_PARTNERS: Stores delivery partner information.
5. ORDERS: Stores customer orders and order details.
6. ORDER_ITEMS: Stores individual items belonging to each order.
7. PAYMENTS: Stores payment information for orders.
8. DELIVERIES: Stores delivery progress and timing information.

## Relationship Summary

1. One customer can place multiple orders. Each order belongs to one customer.
2. One restaurant can receive multiple orders.
3. One restaurant can offer multiple menu items.
4. One order contains one or more order-item records.
5. Each order item refers to one menu item.
6. Each order can have zero or one payment record.
7. Each order can have zero or one delivery record.
8. One delivery partner can handle multiple deliveries. A delivery can have zero or one assigned delivery partner.

## Database Normalization

### First Normal Form (1NF)
- Each table has a primary key.
- Each column stores atomic values.
- There are no repeating groups.

### Second Normal Form (2NF)
- The database tables satisfy 1NF.
- Non-key attributes depend on the complete primary key.
- Order items are maintained separately from orders.

### Third Normal Form (3NF)
- The database tables satisfy 2NF.
- Non-key attributes depend only on their respective primary keys.
- Customer, restaurant, menu item and delivery partner information are maintained in separate tables to reduce redundancy.

Note: The actual SQL table definitions and constraints must also be checked to confirm 3NF.
