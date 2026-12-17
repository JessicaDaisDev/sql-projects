USE portfolio_store;

-- Create an isolated test environment
DROP TEMPORARY TABLE IF EXISTS price_update_test;

CREATE TEMPORARY TABLE price_update_test (
    product_id INT PRIMARY KEY,
    price DECIMAL(10,2) NOT NULL
);

INSERT INTO price_update_test
VALUES (1, 100.00);

-- Verify the baseline price
SELECT * FROM price_update_test;

-- TEST 1: Apply a 5% price increase
UPDATE price_update_test
SET price = price * 1.05
WHERE product_id = 1;

-- Validate the expected result
SELECT price AS actual_price,
       105.00 AS expected_price,
       CASE
           WHEN price = 105.00 THEN 'PASS'
           ELSE 'FAIL'
       END AS test_result
FROM price_update_test;

-- TEST 2: Repeat the same operation
UPDATE price_update_test
SET price = price * 1.05
WHERE product_id = 1;

-- Verify whether the intended price was maintained
SELECT price AS actual_price,
       105.00 AS expected_price,
       CASE
           WHEN price = 105.00 THEN 'PASS'
           ELSE 'FAIL'
       END AS test_result
FROM price_update_test;

-- Restore the original price
UPDATE price_update_test
SET price = 100.00
WHERE product_id = 1;

-- Validate the expected result
SELECT price AS actual_price,
       100.00 AS expected_price,
       CASE
           WHEN price = 100.00 THEN 'PASS'
           ELSE 'FAIL'
       END AS test_result
FROM price_update_test;

-- Drop the temporary table
DROP TEMPORARY TABLE IF EXISTS price_update_test;
