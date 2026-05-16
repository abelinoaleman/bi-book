-- SQL examples for BI

-- 1. Selección básica de ventas por producto
SELECT product_id,
       product_name,
       SUM(quantity) AS total_units,
       SUM(amount) AS total_revenue
FROM sales
WHERE sale_date BETWEEN '2025-01-01' AND '2025-12-31'
GROUP BY product_id, product_name
ORDER BY total_revenue DESC;

-- 2. Join entre ventas y clientes para segmentación
SELECT c.customer_id,
       c.customer_name,
       c.segment,
       SUM(s.amount) AS revenue
FROM sales s
JOIN customers c ON s.customer_id = c.customer_id
WHERE s.sale_date >= '2025-01-01'
GROUP BY c.customer_id, c.customer_name, c.segment
ORDER BY revenue DESC;

-- 3. KPI de churn: clientes inactivos últimos 90 días
WITH active_customers AS (
    SELECT DISTINCT customer_id
    FROM sales
    WHERE sale_date >= DATEADD(day, -90, GETDATE())
)
SELECT COUNT(*) AS churned_customers
FROM customers
WHERE customer_id NOT IN (SELECT customer_id FROM active_customers);
