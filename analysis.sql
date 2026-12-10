USE EcommerceDB;
GO

-- 1. Total spend by customer
-- How much has each customer spent in total?
SELECT
    c.customer_id,
    c.first_name + N' ' + c.last_name AS customer_full_name,
    c.city,
    SUM(o.quantity * p.price) AS total_spent
FROM customers c
JOIN orders o   ON c.customer_id = o.customer_id
JOIN products p ON o.product_id = p.product_id
GROUP BY c.customer_id, c.first_name, c.last_name, c.city
ORDER BY total_spent DESC;
GO

-- 2. Sales by category
-- How much revenue has each product category generated?
SELECT
    p.category,
    SUM(o.quantity) AS total_quantity_sold,
    SUM(o.quantity * p.price) AS total_revenue
FROM products p
JOIN orders o ON p.product_id = o.product_id
GROUP BY p.category
ORDER BY total_revenue DESC;
GO

-- 3. Best-selling products
-- Which products sell the most units?
SELECT
    p.product_name,
    p.category,
    SUM(o.quantity) AS total_quantity_sold
FROM products p
JOIN orders o ON p.product_id = o.product_id
GROUP BY p.product_name, p.category
ORDER BY total_quantity_sold DESC, p.product_name;
GO

-- 4. Customers and revenue by city
-- Which cities bring in the most revenue?
SELECT
    c.city,
    COUNT(DISTINCT c.customer_id) AS total_customers,
    COALESCE(SUM(o.quantity * p.price), 0) AS city_total_revenue
FROM customers c
LEFT JOIN orders o   ON c.customer_id = o.customer_id
LEFT JOIN products p ON o.product_id = p.product_id
GROUP BY c.city
ORDER BY city_total_revenue DESC;
GO
