
-- ============================================
-- RETAIL SALES ANALYSIS SYSTEM
-- FILE: sales_analysis.sql
-- ============================================


-- Foundational Query: Multi-Table JOIN
-- Displays customer order and product details

SELECT
    o.order_id,
    c.customer_name,
    p.product_name,
    oi.quantity,
    oi.unit_price
FROM orders o
JOIN customers c
    ON o.customer_id = c.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
JOIN products p
    ON oi.product_id = p.product_id;



-- Challenge 2: Revenue Per Order

SELECT
    order_id,
    SUM(quantity * unit_price) AS total_revenue
FROM order_items
GROUP BY order_id
ORDER BY order_id;



-- Challenge 3: Overall Store Revenue

SELECT
    SUM(quantity * unit_price) AS total_revenue
FROM order_items;



-- Challenge 7: Monthly Revenue Analysis

SELECT
    YEAR(o.order_date) AS Year,
    MONTHNAME(o.order_date) AS Month,
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY
    YEAR(o.order_date),
    MONTH(o.order_date),
    MONTHNAME(o.order_date)
ORDER BY
    YEAR(o.order_date),
    MONTH(o.order_date);



-- Challenge 10: Average Order Value

WITH total_amount AS (
    SELECT
        order_id,
        SUM(quantity * unit_price) AS total_revenue
    FROM order_items
    GROUP BY order_id
)
SELECT
    AVG(total_revenue) AS avg_total_revenue
FROM total_amount;



-- Challenge 12: Running Monthly Revenue

WITH revenue_month AS (
    SELECT
        YEAR(o.order_date) AS Year,
        MONTH(o.order_date) AS Month_number,
        MONTHNAME(o.order_date) AS Month,
        SUM(oi.quantity * oi.unit_price) AS monthly_revenue
    FROM orders o
    JOIN order_items oi
        ON o.order_id = oi.order_id
    GROUP BY
        YEAR(o.order_date),
        MONTH(o.order_date),
        MONTHNAME(o.order_date)
)
SELECT
    Year,
    Month,
    monthly_revenue,
    SUM(monthly_revenue) OVER (
        ORDER BY Year, Month_number
    ) AS running_revenue
FROM revenue_month;
