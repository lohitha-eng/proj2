USE food_delivery_db;

-- 1. Display all customers.
SELECT * FROM customers;

-- 2. Display all active restaurants.
SELECT restaurant_name, cuisine_type
FROM restaurants
WHERE is_active = TRUE;

-- 3. List menu items with restaurant names.
SELECT r.restaurant_name, m.item_name, m.price
FROM menu_items m
JOIN restaurants r ON r.restaurant_id = m.restaurant_id
ORDER BY r.restaurant_name, m.item_name;

-- 4. Show each order with customer and restaurant.
SELECT o.order_id, c.full_name, r.restaurant_name, o.order_datetime, o.order_status
FROM orders o
JOIN customers c ON c.customer_id = o.customer_id
JOIN restaurants r ON r.restaurant_id = o.restaurant_id
ORDER BY o.order_datetime;

-- 5. Calculate total value of each order.
SELECT o.order_id, SUM(oi.quantity * oi.unit_price) AS order_total
FROM orders o
JOIN order_items oi ON oi.order_id = o.order_id
GROUP BY o.order_id;

-- 6. Find the top restaurants by number of orders.
SELECT r.restaurant_name, COUNT(o.order_id) AS total_orders
FROM restaurants r
LEFT JOIN orders o ON o.restaurant_id = r.restaurant_id
GROUP BY r.restaurant_id, r.restaurant_name
ORDER BY total_orders DESC;

-- 7. Calculate average delivery time in minutes.
SELECT
    ROUND(
        AVG(
            TIMESTAMPDIFF(
                MINUTE,
                pickup_datetime,
                delivered_datetime
            )
        ),
        2
    ) AS average_delivery_minutes
FROM deliveries
WHERE pickup_datetime IS NOT NULL
  AND delivered_datetime IS NOT NULL;
-- 8. Find peak order hours.
SELECT HOUR(order_datetime) AS order_hour, COUNT(*) AS total_orders
FROM orders
GROUP BY HOUR(order_datetime)
ORDER BY total_orders DESC, order_hour;

-- 9. Count orders by status.
SELECT order_status, COUNT(*) AS order_count
FROM orders
GROUP BY order_status;

-- 10. Find customers who placed more than one order.
SELECT c.full_name, COUNT(o.order_id) AS order_count
FROM customers c
JOIN orders o ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.full_name
HAVING COUNT(o.order_id) > 1;

-- 11. Find the most popular menu items by quantity sold.
SELECT m.item_name, SUM(oi.quantity) AS quantity_sold
FROM order_items oi
JOIN menu_items m ON m.menu_item_id = oi.menu_item_id
GROUP BY m.menu_item_id, m.item_name
ORDER BY quantity_sold DESC;

-- 12. Compare payment methods.
SELECT payment_method, COUNT(*) AS transactions,
       SUM(amount) AS total_amount
FROM payments
WHERE payment_status = 'Paid'
GROUP BY payment_method
ORDER BY total_amount DESC;

-- 13. Show orders with delivery partner details.
SELECT o.order_id, dp.partner_name, d.delivery_status
FROM orders o
JOIN deliveries d ON d.order_id = o.order_id
LEFT JOIN delivery_partners dp ON dp.partner_id = d.partner_id;

-- 14. Find restaurants with average menu price above 200.
SELECT r.restaurant_name, ROUND(AVG(m.price), 2) AS average_menu_price
FROM restaurants r
JOIN menu_items m ON m.restaurant_id = r.restaurant_id
GROUP BY r.restaurant_id, r.restaurant_name
HAVING AVG(m.price) > 200;

-- 15. Rank restaurants by order count using a window function.
SELECT restaurant_name, total_orders,
       DENSE_RANK() OVER (ORDER BY total_orders DESC) AS restaurant_rank
FROM (
    SELECT r.restaurant_name, COUNT(o.order_id) AS total_orders
    FROM restaurants r
    LEFT JOIN orders o ON o.restaurant_id = r.restaurant_id
    GROUP BY r.restaurant_id, r.restaurant_name
) AS restaurant_totals;

-- 16. Running total of daily orders using a window function.
SELECT order_date, daily_orders,
       SUM(daily_orders) OVER (ORDER BY order_date) AS running_order_total
FROM (
    SELECT DATE(order_datetime) AS order_date, COUNT(*) AS daily_orders
    FROM orders
    GROUP BY DATE(order_datetime)
) AS daily_summary;

-- 17. Find orders that have not yet been delivered.
SELECT order_id, order_status
FROM orders
WHERE order_status NOT IN ('Delivered', 'Cancelled');

-- 18. Revenue by restaurant from successful payments.
SELECT r.restaurant_name, SUM(p.amount) AS paid_revenue
FROM restaurants r
JOIN orders o ON o.restaurant_id = r.restaurant_id
JOIN payments p ON p.order_id = o.order_id
WHERE p.payment_status = 'Paid'
GROUP BY r.restaurant_id, r.restaurant_name
ORDER BY paid_revenue DESC;
