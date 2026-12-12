
-- Pizza Sales Analysis Project
-- Database Creation and Table Definitions

CREATE DATABASE IF NOT EXISTS pizza_sales;

USE pizza_sales;


-- 1. Orders Table
CREATE TABLE IF NOT EXISTS orders (
    order_id INT PRIMARY KEY,
    date DATE,
    time TIME
);


-- 2. Pizza Types Table
CREATE TABLE IF NOT EXISTS pizza_types (
    pizza_type_id VARCHAR(50) PRIMARY KEY,
    name VARCHAR(100),
    category VARCHAR(50),
    ingredients TEXT
);


-- 3. Pizzas Table
CREATE TABLE IF NOT EXISTS pizzas (
    pizza_id VARCHAR(50) PRIMARY KEY,
    pizza_type_id VARCHAR(50),
    size VARCHAR(10),
    price DECIMAL(6,2),
    FOREIGN KEY (pizza_type_id)
        REFERENCES pizza_types(pizza_type_id)
);


-- 4. Order Details Table
CREATE TABLE IF NOT EXISTS order_details (
    order_details_id INT PRIMARY KEY,
    order_id INT,
    pizza_id VARCHAR(50),
    quantity INT,
    FOREIGN KEY (order_id)
        REFERENCES orders(order_id),
    FOREIGN KEY (pizza_id)
        REFERENCES pizzas(pizza_id)
);
