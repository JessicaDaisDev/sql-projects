
-- SQL Portfolio: Stored Procedures and Triggers
-- Author: Jessica Dais

USE portfolio_store;

-- 1. Create a stored procedure that retrieves
-- orders for a specific customer

DROP PROCEDURE IF EXISTS get_customer_orders;

DELIMITER //

CREATE PROCEDURE get_customer_orders (
    IN p_customer_id INT
)
BEGIN
    SELECT order_id, order_date
    FROM orders
    WHERE customer_id = p_customer_id;
END //

DELIMITER ;

-- 2. Execute the stored procedure
CALL get_customer_orders(1);

-- 3. Create a trigger that automatically
-- converts state abbreviations to uppercase

DROP TRIGGER IF EXISTS normalize_customer_state;

DELIMITER //

CREATE TRIGGER normalize_customer_state
BEFORE INSERT ON customers
FOR EACH ROW
BEGIN
    SET NEW.state = UPPER(NEW.state);
END //

DELIMITER ;

-- 4. Test the trigger using a transaction
START TRANSACTION;

INSERT INTO customers
    (first_name, last_name, city, state)
VALUES
    ('Test', 'Customer', 'Denver', 'co');

-- Verify that the state was converted to CO
SELECT first_name, last_name, state
FROM customers
WHERE first_name = 'Test'
AND last_name = 'Customer';

-- Remove the test record by rolling back
ROLLBACK;

-- Create a stored procedure
DROP PROCEDURE IF EXISTS get_products_by_category;

DELIMITER //

CREATE PROCEDURE get_products_by_category (
    IN p_category VARCHAR(50)
)
BEGIN
    SELECT product_name, price
    FROM products
    WHERE category = p_category;
END //

DELIMITER ;

-- Call the procedure
CALL get_products_by_category('Electronics');
