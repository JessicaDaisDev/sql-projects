
-- SQL Portfolio: Joins and Subqueries
-- Author: Jessica Dais
-- Demonstrates relationships across multiple tables.

USE portfolio_store;

-- 1. Retrieve orders with their customer information
SELECT o.order_id,
       c.first_name,
       c.last_name,
       o.order_date
FROM orders o
INNER JOIN customers c
    ON o.customer_id = c.customer_id;

-- 2. Retrieve order details with product information
SELECT o.order_id,
       p.product_name,
       oi.quantity,
       oi.unit_price,
       oi.quantity * oi.unit_price AS line_total
FROM orders o
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
INNER JOIN products p
    ON oi.product_id = p.product_id;

-- 3. Count orders placed by each customer
-- Include customers who have never placed an order
SELECT c.customer_id,
       c.first_name,
       c.last_name,
       COUNT(o.order_id) AS total_orders
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name;

-- 4. Find products priced above the average product price
SELECT product_name, price
FROM products
WHERE price > (
    SELECT AVG(price)
    FROM products
);

-- 5. Find customers who have placed at least one order
SELECT c.first_name, c.last_name
FROM customers c
WHERE EXISTS (
    SELECT 1
    FROM orders o
    WHERE o.customer_id = c.customer_id
);

-- 6. Find customers who have never placed an order
SELECT c.first_name, c.last_name
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;
