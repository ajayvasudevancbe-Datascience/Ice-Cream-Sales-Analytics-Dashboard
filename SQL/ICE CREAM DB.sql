-- ============================================================
-- ICE CREAM SALES ANALYTICS
-- MySQL schema aligned with Ice_Cream_Sales_Dataset.xlsx
-- Source workbook contains 1,000 rows and 16 columns.
--
-- Import the workbook as CSV (UTF-8) before running the LOAD DATA
-- command. Update the file path for your local MySQL environment.
-- ============================================================

CREATE DATABASE IF NOT EXISTS ice_cream_sales;
USE ice_cream_sales;

DROP TABLE IF EXISTS ice_cream_sales_data;

CREATE TABLE ice_cream_sales_data (
    order_id VARCHAR(20) PRIMARY KEY,
    order_date DATE NOT NULL,
    month_name VARCHAR(20),
    city VARCHAR(50),
    store_name VARCHAR(50),
    customer_type VARCHAR(20),
    age_group VARCHAR(20),
    flavor VARCHAR(50),
    category VARCHAR(50),
    promotion VARCHAR(5),
    payment_mode VARCHAR(20),
    quantity INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    sales DECIMAL(12,2) NOT NULL,
    cost DECIMAL(12,2) NOT NULL,
    profit DECIMAL(12,2) NOT NULL
);

-- Export Ice_Cream_Sales_Dataset.xlsx as CSV, then uncomment and
-- adjust the path below. The CSV must contain headers in this order.
--
-- LOAD DATA LOCAL INFILE '/path/to/Ice_Cream_Sales_Dataset.csv'
-- INTO TABLE ice_cream_sales_data
-- FIELDS TERMINATED BY ','
-- OPTIONALLY ENCLOSED BY '"'
-- LINES TERMINATED BY '\n'
-- IGNORE 1 ROWS
-- (order_id, order_date, month_name, city, store_name, customer_type,
--  age_group, flavor, category, promotion, payment_mode, quantity,
--  unit_price, sales, cost, profit);

-- 1. Dataset overview
SELECT COUNT(*) AS total_transactions,
       COUNT(DISTINCT order_id) AS unique_orders,
       MIN(order_date) AS first_order_date,
       MAX(order_date) AS last_order_date
FROM ice_cream_sales_data;

-- 2. Overall KPIs
SELECT
    SUM(sales) AS total_revenue,
    SUM(cost) AS total_cost,
    SUM(profit) AS total_profit,
    ROUND(100 * SUM(profit) / NULLIF(SUM(sales), 0), 2) AS profit_margin_pct,
    SUM(quantity) AS units_sold,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(AVG(sales), 2) AS average_order_value
FROM ice_cream_sales_data;

-- 3. Category performance
SELECT category, SUM(quantity) AS units_sold,
       ROUND(SUM(sales), 2) AS revenue,
       ROUND(SUM(profit), 2) AS profit
FROM ice_cream_sales_data
GROUP BY category
ORDER BY revenue DESC;

-- 4. Flavor performance
SELECT flavor, SUM(quantity) AS units_sold,
       ROUND(SUM(sales), 2) AS revenue,
       ROUND(SUM(profit), 2) AS profit
FROM ice_cream_sales_data
GROUP BY flavor
ORDER BY revenue DESC;

-- 5. City performance
SELECT city, COUNT(DISTINCT order_id) AS orders,
       ROUND(SUM(sales), 2) AS revenue,
       ROUND(SUM(profit), 2) AS profit
FROM ice_cream_sales_data
GROUP BY city
ORDER BY revenue DESC;

-- 6. Store performance
SELECT city, store_name, SUM(quantity) AS units_sold,
       ROUND(SUM(sales), 2) AS revenue
FROM ice_cream_sales_data
GROUP BY city, store_name
ORDER BY revenue DESC;

-- 7. Monthly trend (chronological)
SELECT DATE_FORMAT(order_date, '%Y-%m') AS sales_month,
       SUM(quantity) AS units_sold,
       ROUND(SUM(sales), 2) AS revenue,
       ROUND(SUM(profit), 2) AS profit
FROM ice_cream_sales_data
GROUP BY DATE_FORMAT(order_date, '%Y-%m')
ORDER BY sales_month;

-- 8. Customer type analysis
SELECT customer_type, COUNT(*) AS orders,
       ROUND(SUM(sales), 2) AS revenue,
       ROUND(AVG(sales), 2) AS average_order_value
FROM ice_cream_sales_data
GROUP BY customer_type
ORDER BY revenue DESC;

-- 9. Promotion comparison
SELECT promotion, COUNT(*) AS orders,
       ROUND(AVG(sales), 2) AS average_order_value,
       ROUND(SUM(profit), 2) AS total_profit
FROM ice_cream_sales_data
GROUP BY promotion;

-- 10. Payment method mix
SELECT payment_mode, COUNT(*) AS transactions,
       ROUND(SUM(sales), 2) AS revenue
FROM ice_cream_sales_data
GROUP BY payment_mode
ORDER BY revenue DESC;

-- 11. Age-group analysis
SELECT age_group, COUNT(*) AS orders,
       ROUND(SUM(sales), 2) AS revenue
FROM ice_cream_sales_data
GROUP BY age_group
ORDER BY revenue DESC;

-- 12. Top 10 orders by sales
SELECT order_id, order_date, city, flavor, category, quantity, sales, profit
FROM ice_cream_sales_data
ORDER BY sales DESC
LIMIT 10;

-- 13. Running revenue total
SELECT order_date, order_id, sales,
       SUM(sales) OVER (ORDER BY order_date, order_id) AS running_revenue
FROM ice_cream_sales_data
ORDER BY order_date, order_id;

-- 14. Profit margin by category
SELECT category,
       ROUND(SUM(profit) / NULLIF(SUM(sales), 0) * 100, 2) AS profit_margin_pct
FROM ice_cream_sales_data
GROUP BY category
ORDER BY profit_margin_pct DESC;
