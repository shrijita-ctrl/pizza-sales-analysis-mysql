
USE pizza_sales;

-- 1. Bottom 5 Least-Selling Pizzas
SELECT
    pt.name AS pizza_name,
    SUM(od.quantity) AS total_quantity_sold
FROM order_details od
JOIN pizzas p
    ON od.pizza_id = p.pizza_id
JOIN pizza_types pt
    ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.name
ORDER BY total_quantity_sold ASC
LIMIT 5;


-- 2. Revenue by Pizza Size
SELECT
    p.size,
    ROUND(SUM(od.quantity * p.price), 2) AS total_revenue
FROM order_details od
JOIN pizzas p
    ON od.pizza_id = p.pizza_id
GROUP BY p.size
ORDER BY total_revenue DESC;


-- 3. Hourly Order Distribution
SELECT
    HOUR(time) AS order_hour,
    COUNT(order_id) AS total_orders
FROM orders
GROUP BY HOUR(time)
ORDER BY order_hour;


-- 4. Revenue Contribution by Pizza Category
SELECT
    pt.category,
    ROUND(SUM(od.quantity * p.price), 2) AS total_revenue,
    ROUND(
        SUM(od.quantity * p.price) * 100 /
        (SELECT SUM(od2.quantity * p2.price)
            FROM order_details od2
            JOIN pizzas p2
            ON od2.pizza_id = p2.pizza_id),
            2
    ) AS revenue_percentage
FROM order_details od
JOIN pizzas p
    ON od.pizza_id = p.pizza_id
JOIN pizza_types pt
    ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.category
ORDER BY revenue_percentage DESC;
