# Project 2: Online Food Delivery Database

**Course area:** DBMS  
**Deliverables:** ER diagram, normalized relational schema, sample data, 18 SQL queries, and a small order-tracking web application.

## 1. Project overview

This project models the flow of an online food delivery service:

**Customer → Restaurant → Order → Order Items → Payment → Delivery → Delivery Partner**

It supports analysis of peak order hours, top restaurants, average delivery time, order statuses, popular menu items, and payment methods.

## 2. Folder structure

```text
Project2_Online_Food_Delivery_Database/
├── app.py
├── requirements.txt
├── .env.example
├── README.md
├── ER_DIAGRAM.md
├── sql/
│   ├── schema.sql
│   ├── seed.sql
│   └── queries.sql
├── templates/
│   ├── base.html
│   ├── index.html
│   └── track.html
├── static/
│   └── style.css
└── data/
```

## 3. Technology

- MySQL 8.0+
- Python 3.9+
- Flask
- HTML and CSS

## 4. Database setup (MySQL Workbench)

1. Open MySQL Workbench and connect to your local MySQL server.
2. Open `sql/schema.sql`, execute the complete script. It creates `food_delivery_db` and all eight tables.
3. Open `sql/seed.sql` and execute it. It inserts demonstration records.
4. Open `sql/queries.sql` and execute individual queries to inspect the analysis results.

**Warning:** `schema.sql` drops and recreates the project's tables. Do not run it against a database containing data you need to keep.

## 5. Python application setup (Windows PowerShell)

Open a terminal in this project folder.

1. Create a virtual environment (recommended):

   ```powershell
   python -m venv .venv
   .\.venv\Scripts\Activate.ps1
   ```

2. Install dependencies:

   ```powershell
   python -m pip install -r requirements.txt
   ```

3. Copy `.env.example` to a new file named `.env`.
4. Edit `.env` and enter your own MySQL password. Do not share or submit your real password.
5. Start the web application:

   ```powershell
   python app.py
   ```

6. Open `http://127.0.0.1:5000` in your browser.
7. Use sample order IDs 1 through 12 in the tracking form.

If PowerShell blocks virtual-environment activation, you can skip activation and install/run with the same Python executable, or use Command Prompt activation: `.venv\\Scripts\\activate.bat`.

## 6. Application features

- Dashboard with total orders, customers, active restaurants, and ongoing orders.
- Recent orders table read from MySQL.
- Order tracking by order ID.
- Order details including restaurant, customer, order status, delivery partner, and delivery status.
- Database connection errors are displayed on the dashboard to help diagnose setup issues.

This is an academic demonstration app. It is read-only: it displays order data and does not process real payments or dispatch real deliveries.

## 7. Database tables and normalization

| Table | Purpose |
|---|---|
| customers | Customer contact and address data |
| restaurants | Restaurant details |
| menu_items | Menu catalog; each item belongs to a restaurant |
| delivery_partners | Delivery partner details |
| orders | Order header, customer, restaurant, time and status |
| order_items | Items and quantities in each order |
| payments | Payment details for an order |
| deliveries | Delivery assignment and timestamps |

**1NF:** Each column stores an atomic value; repeating item groups are represented as separate `order_items` rows.

**2NF:** Tables use single-column primary keys. Attributes in `order_items` describe that row's order-item relationship; order-level and menu-level details are stored in their own tables.

**3NF:** Customer, restaurant, menu item, partner, payment, and delivery attributes are stored in separate entity tables. Non-key attributes depend on the key of their table, not on another non-key attribute. `unit_price` in `order_items` is retained as the price charged at order time, which may differ from the menu's current price.

## 8. SQL analysis included

There are 18 queries in `sql/queries.sql`, including:

- SELECT, WHERE, ORDER BY, GROUP BY and HAVING
- INNER JOIN and LEFT JOIN
- COUNT, SUM, AVG and ROUND
- Peak ordering hour analysis
- Top restaurants and popular menu items
- Average delivery duration using `TIMESTAMPDIFF`
- DENSE_RANK and running totals using window functions

## 9. Suggested presentation flow

1. Explain the online food ordering problem and entities.
2. Present the ER diagram and explain primary/foreign keys.
3. Explain 1NF, 2NF and 3NF with the table design.
4. Execute the schema and show the sample records in MySQL Workbench.
5. Demonstrate at least 15 SQL queries, especially peak hours, top restaurants and average delivery time.
6. Run the Flask tracking application and track a sample order.
7. Conclude with what the analysis reveals from the sample dataset.

## 10. Important limitations

- The dataset is synthetic and created only for demonstration.
- The sample timestamps are fixed to December 2026 to make the analysis reproducible.
- Average delivery time is calculated only for deliveries with a recorded delivered timestamp.
- Peak-hour and restaurant rankings describe this sample data, not actual market demand.
- MySQL 8.0+ is recommended for window-function support.
