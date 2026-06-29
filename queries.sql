-- total revenue by month

SELECT 
    YEAR(o.order_date) AS order_year,
    MONTH(o.order_date) AS order_month,
    COUNT(DISTINCT o.order_id ) AS total_orders,
    SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM orders o
JOIN order_items oi ON oi.order_id = o.order_id
WHERE o.status != 'cancelled'
GROUP BY 
    YEAR(order_date),
    MONTH(order_date)
ORDER BY 
    order_year,
    order_month;

-- Top 5 Best-Selling Products (by revenue)

SELECT TOP 5
    p.product_name                               AS product,
    c.category_name                               AS category,
    SUM(oi.quantity)                     AS units_sold,
    SUM(oi.quantity * oi.unit_price)     AS total_revenue
FROM order_items oi
JOIN products  p ON p.product_id = oi.product_id
JOIN categories c ON c.category_id = p.category_id
JOIN orders    o ON o.order_id = oi.order_id
WHERE o.status != 'cancelled'
GROUP BY p.product_id, p.product_name, c.category_name
ORDER BY total_revenue DESC


-- Average Order Value (AOV) by Country

SELECT
    o.shipping_country,
    COUNT(DISTINCT o.order_id) AS num_orders,
    ROUND(AVG(order_total.total), 2) AS avg_order_value
FROM orders o
JOIN (
    SELECT order_id, SUM(quantity * unit_price) AS total
    FROM order_items
    GROUP BY order_id
) order_total ON order_total.order_id = o.order_id
WHERE o.status != 'cancelled'
GROUP BY o.shipping_country
ORDER BY avg_order_value DESC;

-- Low-Stock Alert (stock below threshold)

SELECT
    p.product_id,
    p.product_name,
    c.category_name   AS category,
    p.stoke_quantity
FROM products p
JOIN categories c ON c.category_id = p.category_id
WHERE p.stoke_quantity < 100
ORDER BY p.stoke_quantity ASC;

-- Month-over-Month Revenue Growth (window function)

WITH monthly_revenue AS (
    SELECT
        DATEFROMPARTS(YEAR(o.order_date), MONTH(o.order_date), 1) AS month_start,
        SUM(oi.quantity * oi.unit_price) AS revenue
    FROM orders o
    JOIN order_items oi ON oi.order_id = o.order_id
    WHERE o.status != 'cancelled'
    GROUP BY DATEFROMPARTS(YEAR(o.order_date), MONTH(o.order_date), 1)
)
SELECT
    FORMAT(month_start, 'yyyy-MM') AS month,
    revenue,
    LAG(revenue) OVER (ORDER BY month_start) AS prev_month_revenue,
    ROUND(
        (revenue - LAG(revenue) OVER (ORDER BY month_start)) * 100.0
        / NULLIF(LAG(revenue) OVER (ORDER BY month_start), 0)
    , 2) AS mom_growth_pct
FROM monthly_revenue
ORDER BY month_start;

-- Customers Who Have Never Ordered  (churn risk)

SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    c.email,
    c.signup_date
FROM customers c
LEFT JOIN orders o ON o.customer_id = c.customer_id
WHERE o.order_id IS NULL;