
-- SQL Portfolio: Views and Indexes
-- Author: Jessica Dais

USE portfolio_store;

-- 1. Create a view containing customer order history
CREATE OR REPLACE VIEW customer_order_history AS
SELECT c.customer_id,
       c.first_name,
       c.last_name,
       o.order_id,
       o.order_date
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id;

-- 2. Retrieve information from the view
SELECT *
FROM customer_order_history;

-- 3. Create a view containing order totals
CREATE OR REPLACE VIEW order_totals AS
SELECT order_id,
       SUM(quantity * unit_price) AS total_amount
FROM order_items
GROUP BY order_id;

-- 4. Retrieve orders totaling more than $50
SELECT *
FROM order_totals
WHERE total_amount > 50;

-- 5. Examine the query execution plan
EXPLAIN
SELECT *
FROM products
WHERE category = 'Electronics';

-- 6. Create an index on the category column
CREATE INDEX idx_products_category
ON products (category);

-- 7. Examine the execution plan again
EXPLAIN
SELECT *
FROM products
WHERE category = 'Electronics';

-- 8. Remove the demonstration index
DROP INDEX idx_products_category ON products;

-- Create a view for low-stock products
CREATE OR REPLACE VIEW low_stock_products AS
SELECT product_name, stock_quantity
FROM products
WHERE stock_quantity < 25;

-- Retrieve all records from the view
SELECT *
FROM low_stock_products;
