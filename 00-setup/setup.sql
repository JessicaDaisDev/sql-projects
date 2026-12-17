
-- SQL Portfolio
-- Author: Jessica Dais
-- Purpose: Create a fictional retail database for SQL demonstrations.

CREATE DATABASE IF NOT EXISTS portfolio_store;

USE portfolio_store;

-- Create customers table
CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    city VARCHAR(50),
    state CHAR(2)
);

-- Create products table
CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    price DECIMAL(10,2) NOT NULL,
    stock_quantity INT NOT NULL
);

-- Create orders table
CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
);

-- Create order_items table
CREATE TABLE order_items (
    item_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (order_id)
        REFERENCES orders(order_id),
    FOREIGN KEY (product_id)
        REFERENCES products(product_id)
);

-- Insert fictional customer records
INSERT INTO customers
    (first_name, last_name, city, state)
VALUES
    ('Alex', 'Morgan', 'Denver', 'CO'),
    ('Jordan', 'Taylor', 'Aurora', 'CO'),
    ('Casey', 'Reed', 'Dallas', 'TX'),
    ('Riley', 'Brooks', 'Seattle', 'WA');

-- Insert sample products
INSERT INTO products
    (product_name, category, price, stock_quantity)
VALUES
    ('Wireless Mouse', 'Electronics', 24.99, 50),
    ('Keyboard', 'Electronics', 49.99, 30),
    ('Notebook', 'Office Supplies', 5.99, 100),
    ('Desk Chair', 'Furniture', 149.99, 15),
    ('Desk Lamp', 'Furniture', 34.99, 20);

-- Insert sample orders
INSERT INTO orders (customer_id, order_date)
VALUES
    (1, '2026-06-10'),
    (2, '2026-06-12'),
    (1, '2026-06-15'),
    (3, '2026-06-18');

-- Insert sample order items
INSERT INTO order_items
    (order_id, product_id, quantity, unit_price)
VALUES
    (1, 1, 2, 24.99),
    (1, 3, 5, 5.99),
    (2, 2, 1, 49.99),
    (3, 4, 1, 149.99),
    (4, 3, 3, 5.99);
