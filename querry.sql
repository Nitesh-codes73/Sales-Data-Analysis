CREATE DATABASE sales_db;
USE sales_db;
SHOW TABLES;
-- Total revenue
SELECT SUM(quantity * price) AS total_revenue
FROM sales;

-- Product-wise revenue
SELECT product, SUM(quantity * price) AS revenue
FROM sales
GROUP BY product
ORDER BY revenue DESC;

-- Monthly sales
SELECT MONTH(order_date) AS month, SUM(quantity * price) AS revenue
FROM sales
GROUP BY month
ORDER BY month;
