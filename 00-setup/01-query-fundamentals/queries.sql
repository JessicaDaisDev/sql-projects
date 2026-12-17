
-- SQL Portfolio: Query Fundamentals
-- Author: Jessica Dais
-- Demonstrates basic data retrieval, filtering,
-- sorting, calculations and aggregation.

USE portfolio_store;

-- 1. Retrieve all products
SELECT *
FROM products;

-- 2. Find products in the Electronics category
SELECT product_name, price
FROM products
WHERE category = 'Electronics';

-- 3. Find customers in Colorado or Texas
SELECT first_name, last_name, city, state
FROM customers
WHERE state IN ('CO', 'TX');

-- 4. Find products priced between $20 and $50
SELECT product_name, price
FROM products
WHERE price BETWEEN 20 AND 50
ORDER BY price DESC;

-- 5. Calculate the inventory value of each product
SELECT product_name,
       price,
       stock_quantity,
       price * stock_quantity AS inventory_value
FROM products;

-- 6. Calculate the total value of all inventory
SELECT SUM(price * stock_quantity) AS total_inventory_value
FROM products;

-- 7. Count products and calculate average price by category
SELECT category,
       COUNT(*) AS product_count,
       ROUND(AVG(price), 2) AS average_price
FROM products
GROUP BY category;

-- 8. Find categories with an average price above $30
SELECT category,
       ROUND(AVG(price), 2) AS average_price
FROM products
GROUP BY category
HAVING AVG(price) > 30;

-- 9. Identify low-stock products
SELECT product_name, stock_quantity
FROM products
WHERE stock_quantity < 25;
