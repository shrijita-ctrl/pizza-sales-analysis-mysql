
USE pizza_sales;

-- 1. Total Revenue
SELECT
    ROUND(SUM(od.quantity * p.price), 2) AS total_revenue
FROM order_details od
JOIN pizzas p
    ON od.pizza_id = p.pizza_id;


-- 2. Total Orders
SELECT
    COUNT(order_id) AS total_orders
FROM orders;


-- 3. Total Pizzas Sold
SELECT
    SUM(quantity) AS total_pizzas_sold
FROM order_details;


-- 4. Average Order Value
SELECT
    ROUND(
        SUM(od.quantity * p.price) / COUNT(DISTINCT od.order_id),
        2
    ) AS average_order_value
FROM order_details od
JOIN pizzas p
    ON od.pizza_id = p.pizza_id;


-- 5. Daily Order Trend
SELECT
    DAYNAME(date) AS day_name,
    COUNT(order_id) AS total_orders
FROM orders
GROUP BY DAYOFWEEK(date), DAYNAME(date)
ORDER BY DAYOFWEEK(date);


-- 6. Monthly Order Trend
SELECT
    MONTHNAME(date) AS month_name,
    COUNT(order_id) AS total_orders
FROM orders
GROUP BY MONTH(date), MONTHNAME(date)
ORDER BY MONTH(date);


-- 7. Revenue by Pizza Category
SELECT
    pt.category,
    ROUND(SUM(od.quantity * p.price), 2) AS total_revenue
FROM order_details od
JOIN pizzas p
    ON od.pizza_id = p.pizza_id
JOIN pizza_types pt
    ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.category
ORDER BY total_revenue DESC;


-- 8. Top 5 Best-Selling Pizzas
SELECT
    pt.name AS pizza_name,
    SUM(od.quantity) AS total_quantity_sold
FROM order_details od
JOIN pizzas p
    ON od.pizza_id = p.pizza_id
JOIN pizza_types pt
    ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.name
ORDER BY total_quantity_sold DESC
LIMIT 5;
