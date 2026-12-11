
import os
from flask import Flask, render_template, request
import mysql.connector
from mysql.connector import Error
from dotenv import load_dotenv

load_dotenv()

app = Flask(__name__)
app.secret_key = os.getenv("FLASK_SECRET_KEY", "local-development-key")


# --------------------------------------------------
# DATABASE CONNECTION
# --------------------------------------------------

def get_connection():
    return mysql.connector.connect(
        host=os.getenv("DB_HOST", "localhost"),
        port=int(os.getenv("DB_PORT", "3306")),
        user=os.getenv("DB_USER", "root"),
        password=os.getenv("DB_PASSWORD", ""),
        database=os.getenv("DB_NAME", "food_delivery_db"),
    )


# --------------------------------------------------
# COMMON DATABASE FUNCTION
# --------------------------------------------------

def fetch_all(query, params=None):
    connection = get_connection()
    cursor = None

    try:
        cursor = connection.cursor(dictionary=True)
        cursor.execute(query, params or ())
        return cursor.fetchall()

    finally:
        if cursor is not None:
            cursor.close()

        connection.close()


# --------------------------------------------------
# COMMON ORDER DETAILS FUNCTION
# --------------------------------------------------

def get_order_details(order_id):
    rows = fetch_all("""
        SELECT
            o.order_id,
            o.order_datetime,
            o.order_status,
            o.delivery_address,
            c.full_name,
            r.restaurant_name,
            d.delivery_status,
            dp.partner_name,
            d.pickup_datetime,
            d.delivered_datetime,

            (
                SELECT COALESCE(
                    SUM(oi.quantity * oi.unit_price), 0
                )
                FROM order_items oi
                WHERE oi.order_id = o.order_id
            ) AS order_total

        FROM orders o

        JOIN customers c
            ON c.customer_id = o.customer_id

        JOIN restaurants r
            ON r.restaurant_id = o.restaurant_id

        LEFT JOIN deliveries d
            ON d.order_id = o.order_id

        LEFT JOIN delivery_partners dp
            ON dp.partner_id = d.partner_id

        WHERE o.order_id = %s
    """, (order_id,))

    return rows[0] if rows else None


# --------------------------------------------------
# HOME DASHBOARD
# --------------------------------------------------

@app.route("/")
def index():
    try:
        summary = fetch_all("""
            SELECT
                (SELECT COUNT(*)
                 FROM orders) AS total_orders,

                (SELECT COUNT(*)
                 FROM customers) AS total_customers,

                (SELECT COUNT(*)
                 FROM restaurants
                 WHERE is_active = 1) AS active_restaurants,

                (SELECT COUNT(*)
                 FROM orders
                 WHERE order_status NOT IN
                 ('Delivered', 'Cancelled')) AS ongoing_orders
        """)[0]

        recent_orders = fetch_all("""
            SELECT
                o.order_id,
                c.full_name,
                r.restaurant_name,
                o.order_datetime,
                o.order_status

            FROM orders o

            JOIN customers c
                ON c.customer_id = o.customer_id

            JOIN restaurants r
                ON r.restaurant_id = o.restaurant_id

            ORDER BY o.order_datetime DESC
            LIMIT 10
        """)

        return render_template(
            "index.html",
            summary=summary,
            orders=recent_orders,
            error=None
        )

    except Error as error:
        return render_template(
            "index.html",
            summary=None,
            orders=[],
            error=str(error)
        )


# --------------------------------------------------
# BUSINESS ANALYTICS
# --------------------------------------------------

@app.route("/analytics")
def analytics():
    try:

        # 1. PEAK ORDER HOURS

        peak_hours = fetch_all("""
            SELECT
                HOUR(order_datetime) AS order_hour,
                COUNT(order_id) AS total_orders

            FROM orders

            GROUP BY HOUR(order_datetime)

            ORDER BY total_orders DESC, order_hour
        """)

        # Calculate chart bar widths.

        max_peak_orders = max(
            [row["total_orders"] for row in peak_hours],
            default=1
        )

        for row in peak_hours:
            row["bar_width"] = max(
                6,
                round(
                    row["total_orders"] / max_peak_orders * 100
                )
            )

        # 2. TOP RESTAURANTS

        top_restaurants = fetch_all("""
            SELECT
                r.restaurant_name,
                COUNT(o.order_id) AS total_orders

            FROM restaurants r

            LEFT JOIN orders o
                ON r.restaurant_id = o.restaurant_id

            GROUP BY
                r.restaurant_id,
                r.restaurant_name

            ORDER BY
                total_orders DESC,
                r.restaurant_name
        """)

        # 3. AVERAGE DELIVERY TIME

        delivery_stats = fetch_all("""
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
                ) AS avg_delivery_minutes

            FROM deliveries

            WHERE pickup_datetime IS NOT NULL
              AND delivered_datetime IS NOT NULL
        """)[0]

        return render_template(
            "analytics.html",
            peak_hours=peak_hours,
            top_restaurants=top_restaurants,
            delivery_stats=delivery_stats,
            error=None
        )

    except Error as error:
        return render_template(
            "analytics.html",
            peak_hours=[],
            top_restaurants=[],
            delivery_stats=None,
            error=str(error)
        )


# --------------------------------------------------
# ORDER TRACKING
# --------------------------------------------------

@app.route("/track", methods=["POST"])
def track():

    raw_id = request.form.get("order_id", "").strip()

    if not raw_id.isdigit():
        return render_template(
            "track.html",
            order=None,
            error="Enter a valid numeric order ID."
        )

    try:
        order = get_order_details(int(raw_id))

        if not order:
            return render_template(
                "track.html",
                order=None,
                error="No order found with that ID."
            )

        return render_template(
            "track.html",
            order=order,
            error=None
        )

    except Error as error:
        return render_template(
            "track.html",
            order=None,
            error=str(error)
        )


# --------------------------------------------------
# INDIVIDUAL ORDER DETAILS
# --------------------------------------------------

@app.route("/order/<int:order_id>")
def order_detail(order_id):

    try:
        order = get_order_details(order_id)

        if not order:
            return render_template(
                "track.html",
                order=None,
                error="Order not found."
            )

        return render_template(
            "track.html",
            order=order,
            error=None
        )

    except Error as error:
        return render_template(
            "track.html",
            order=None,
            error=str(error)
        )


# --------------------------------------------------
# RUN APPLICATION
# --------------------------------------------------

if __name__ == "__main__":
    app.run(debug=True)
