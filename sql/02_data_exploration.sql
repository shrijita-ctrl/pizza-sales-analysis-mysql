
USE pizza_sales;

-- 1. Display all tables
SHOW TABLES;


-- 2. Check table structures
DESCRIBE orders;
DESCRIBE order_details;
DESCRIBE pizzas;
DESCRIBE pizza_types;


-- 3. Check total records in each table
SELECT 'orders' AS table_name, COUNT(*) AS total_rows
FROM orders
UNION ALL
SELECT 'order_details', COUNT(*) FROM order_details
UNION ALL
SELECT 'pizzas', COUNT(*) FROM pizzas
UNION ALL
SELECT 'pizza_types', COUNT(*) FROM pizza_types;


-- 4. Preview orders
SELECT * FROM orders LIMIT 5;


-- 5. Preview order details
SELECT * FROM order_details LIMIT 5;


-- 6. Preview pizzas
SELECT * FROM pizzas LIMIT 5;


-- 7. Preview pizza types
SELECT * FROM pizza_types LIMIT 5;
