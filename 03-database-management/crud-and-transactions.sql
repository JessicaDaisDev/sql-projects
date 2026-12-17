
-- SQL Portfolio: Database Management
-- Author: Jessica Dais

USE portfolio_store;

-- 1. Create a temporary copy of the products table
-- This allows us to practice without changing the original.
CREATE TEMPORARY TABLE inventory_workbench LIKE products;

INSERT INTO inventory_workbench
SELECT * FROM products;

-- 2. CREATE: Insert a new product
INSERT INTO inventory_workbench
    (product_name, category, price, stock_quantity)
VALUES
    ('USB Cable', 'Electronics', 9.99, 40);

-- 3. READ: Retrieve the new product
SELECT *
FROM inventory_workbench
WHERE product_name = 'USB Cable';

-- 4. UPDATE: Change the product price
UPDATE inventory_workbench
SET price = 7.99
WHERE product_name = 'USB Cable';

-- 5. DELETE: Remove the temporary product
DELETE FROM inventory_workbench
WHERE product_name = 'USB Cable';

-- 6. Modify the temporary table structure
ALTER TABLE inventory_workbench
ADD COLUMN supplier_name VARCHAR(100);

-- 7. Inspect the table structure
DESCRIBE inventory_workbench;

-- Increase all Electronics prices by 10%
UPDATE inventory_workbench
SET price = ROUND(price * 1.10, 2)
WHERE category = 'Electronics';

-- Verify the updated prices
SELECT product_name, category, price
FROM inventory_workbench
WHERE category = 'Electronics';

-- 8. Remove the temporary table
DROP TEMPORARY TABLE inventory_workbench;

-- 9. Demonstrate transaction rollback
START TRANSACTION;

UPDATE products
SET stock_quantity = stock_quantity - 5
WHERE product_id = 1;

SELECT product_name, stock_quantity
FROM products
WHERE product_id = 1;

-- Undo the transaction
ROLLBACK;

-- Verify the original quantity has been restored
SELECT product_name, stock_quantity
FROM products
WHERE product_id = 1;


