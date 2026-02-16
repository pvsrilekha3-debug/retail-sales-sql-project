SELECT COUNT(*) AS total_rows FROM orders;
-- total sale and profit
SELECT
    ROUND(SUM(Sales), 2)  AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit
FROM orders;
-- Monthly sales
SELECT
    substr("Order Date", 1, 7) AS year_month,
    ROUND(SUM(Sales), 2) AS monthly_sales
FROM orders
GROUP BY year_month
ORDER BY year_month;
-- Top 10 customers by revenue
SELECT
    "Customer ID",
    "Customer Name",
    ROUND(SUM(Sales), 2) AS total_sales
FROM orders
GROUP BY "Customer ID", "Customer Name"
ORDER BY total_sales DESC
LIMIT 10;
-- Find the second highest sales value
SELECT MAX(Sales) AS second_highest_sales
FROM orders
WHERE Sales < (SELECT MAX(Sales) FROM orders);
-- Categorize orders based on profit level
SELECT
    "Order ID",
    Sales,
    Profit,
    CASE
        WHEN Profit < 0 THEN 'Loss'
        WHEN Profit BETWEEN 0 AND 100 THEN 'Low Profit'
        ELSE 'High Profit'
    END AS profit_category
FROM orders;

-- Sales and profit by region
SELECT
    Region,
    ROUND(SUM(Sales), 2)  AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit
FROM orders
GROUP BY Region
ORDER BY total_sales DESC;
-- Skip top 5 customers and show the next 5 by sales
SELECT
    "Customer Name",
    ROUND(SUM(Sales), 2) AS total_sales
FROM orders
GROUP BY "Customer Name"
ORDER BY total_sales DESC
LIMIT 5 OFFSET 5;

-- Sales and profit by category
SELECT
    Category,
    ROUND(SUM(Sales), 2)  AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit
FROM orders
GROUP BY Category
ORDER BY total_sales DESC;
-- Top 10 products by sales
SELECT
    "Product Name",
    ROUND(SUM(Sales), 2) AS total_sales
FROM orders
GROUP BY "Product Name"
ORDER BY total_sales DESC
LIMIT 10;
-- Loss-making orders
SELECT
    "Order ID",
    "Customer Name",
    Sales,
    Profit
FROM orders
WHERE Profit < 0
ORDER BY Profit ASC;
-- Average order value
SELECT
    ROUND(SUM(Sales) * 1.0 / COUNT(DISTINCT "Order ID"), 2) AS avg_order_value
FROM orders;
-- Number of orders by ship mode
SELECT 
    "Ship Mode",
    COUNT(*) AS total_orders
FROM orders
GROUP BY "Ship Mode"
ORDER BY total_orders DESC;
-- Sales and profit by customer segment
SELECT 
    Segment,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit
FROM orders
GROUP BY Segment
ORDER BY total_sales DESC;
-- Top 5 states by sales
SELECT 
    State,
    ROUND(SUM(Sales), 2) AS total_sales
FROM orders
GROUP BY State
ORDER BY total_sales DESC
LIMIT 5;
-- Orders with high discount and low profit
SELECT 
    "Order ID",
    Sales,
    Discount,
    Profit
FROM orders
WHERE Discount >= 0.3
ORDER BY Profit ASC;
--  Profit margin by category
SELECT 
    Category,
    ROUND(SUM(Profit) * 100.0 / SUM(Sales), 2) AS profit_margin_percentage
FROM orders
GROUP BY Category
ORDER BY profit_margin_percentage DESC;

-- Year-wise sales trend
SELECT 
    substr("Order Date", 1, 4) AS year,
    ROUND(SUM(Sales), 2) AS total_sales
FROM orders
GROUP BY year
ORDER BY year;


