CREATE DATABASE superstore_db;
USE superstore_db;

-- monthly revenue analysis

SELECT
    YEAR(order_date) AS Year,
    MONTH(order_date) AS Month,
    ROUND(SUM(sales),2) AS Revenue
FROM superstore_orders
GROUP BY YEAR(order_date), MONTH(order_date)
ORDER BY Year, Month;

-- monthly order values

SELECT
    YEAR(order_date) AS Year,
    MONTH(order_date) AS Month,
    COUNT(DISTINCT order_id) AS Order_Volume
FROM superstore_orders
GROUP BY YEAR(order_date), MONTH(order_date)
ORDER BY Year, Month;

-- monthly revenue + orders

SELECT
    YEAR(order_date) AS Year,
    MONTH(order_date) AS Month,
    ROUND(SUM(sales),2) AS Revenue,
    COUNT(DISTINCT order_id) AS Orders
FROM superstore_orders
GROUP BY YEAR(order_date), MONTH(order_date)
ORDER BY Year, Month;

-- yeraly revenue trend

SELECT
    YEAR(order_date) AS Year,
    ROUND(SUM(sales),2) AS Revenue
FROM superstore_orders
GROUP BY YEAR(order_date)
ORDER BY Year;

-- top 3 months by revenue

SELECT
    YEAR(order_date) AS Year,
    MONTH(order_date) AS Month,
    ROUND(SUM(sales),2) AS Revenue
FROM superstore_orders
GROUP BY YEAR(order_date), MONTH(order_date)
ORDER BY Revenue DESC
LIMIT 3;

-- revenue by category

SELECT
    category,
    ROUND(SUM(sales),2) AS Revenue
FROM superstore_orders
GROUP BY category
ORDER BY Revenue DESC;

-- revenue by sub-category

SELECT
    sub_category,
    ROUND(SUM(sales),2) AS Revenue
FROM superstore_orders
GROUP BY sub_category
ORDER BY Revenue DESC;

-- revenue by region

SELECT
    region,
    ROUND(SUM(sales),2) AS Revenue
FROM superstore_orders
GROUP BY region
ORDER BY Revenue DESC;

-- revenue by markets

SELECT
    market,
    ROUND(SUM(sales),2) AS Revenue
FROM superstore_orders
GROUP BY market
ORDER BY Revenue DESC;

-- top 10 prodeucts by sales

SELECT
    product_name,
    ROUND(SUM(sales),2) AS Revenue
FROM superstore_orders
GROUP BY product_name
ORDER BY Revenue DESC
LIMIT 10;

-- average order by values

SELECT
    ROUND(AVG(sales),2) AS Average_Order_Value
FROM superstore_orders;

-- highest revenue region

SELECT
    region,
    ROUND(SUM(sales),2) AS Revenue
FROM superstore_orders
GROUP BY region
ORDER BY Revenue DESC
LIMIT 1;

-- total business summary

SELECT
    COUNT(DISTINCT order_id) AS Total_Orders,
    ROUND(SUM(sales),2) AS Total_Revenue,
    ROUND(SUM(profit),2) AS Total_Profit,
    ROUND(AVG(sales),2) AS Average_Order_Value
FROM superstore_orders;