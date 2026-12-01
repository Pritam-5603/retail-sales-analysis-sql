
-- ============================================
-- RETAIL SALES ANALYSIS SYSTEM
-- FILE: customer_analysis.sql
-- ============================================


-- Challenge 6: Customer Spending Analysis

SELECT
    c.customer_name,
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(oi.quantity) AS total_quantity,
    SUM(oi.quantity * oi.unit_price) AS amount_spent
FROM orders o
JOIN customers c
    ON c.customer_id = o.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY
    c.customer_name,
    c.customer_id
ORDER BY amount_spent DESC;



-- Challenge 8: Customers With No Orders

SELECT
    c.customer_name,
    c.city,
    c.customer_id
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;



-- Challenge 11: Top-Spending Customer

WITH top_customers AS (
    SELECT
        c.customer_name,
        c.customer_id,
        COUNT(DISTINCT o.order_id) AS total_orders,
        SUM(oi.quantity * oi.unit_price) AS total_spent
    FROM orders o
    JOIN customers c
        ON c.customer_id = o.customer_id
    JOIN order_items oi
        ON oi.order_id = o.order_id
    GROUP BY
        c.customer_name,
        c.customer_id
)
SELECT *
FROM top_customers
ORDER BY total_spent DESC
LIMIT 1;



-- Challenge 13: Repeat Customers

SELECT
    c.customer_name,
    COUNT(DISTINCT o.order_id) AS total_orders
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY
    c.customer_name,
    c.customer_id
HAVING total_orders > 1;
