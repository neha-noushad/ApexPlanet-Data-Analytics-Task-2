
-- =====================================================
-- APEXPLANET INTERNSHIP - TASK 2
-- Exploratory Data Analysis & Business Intelligence
-- SQL Business Questions
-- Database: apexplanet_sales
-- =====================================================

USE apexplanet_sales;


-- QUESTION 1: Overall Sales Performance

SELECT
    COUNT(*) AS Total_Transactions,
    SUM(Quantity) AS Total_Quantity_Sold,
    ROUND(SUM(Total_Sales), 2) AS Total_Revenue,
    ROUND(AVG(Total_Sales), 2) AS Average_Transaction_Value
FROM sales;


-- QUESTION 2: Which product generates the highest revenue?

SELECT
    p.Product,
    p.Category,
    SUM(s.Quantity) AS Total_Quantity_Sold,
    ROUND(SUM(s.Total_Sales), 2) AS Total_Revenue
FROM sales s
JOIN products p
    ON s.Product_Key = p.Product_Key
GROUP BY p.Product, p.Category
ORDER BY Total_Revenue DESC;


-- QUESTION 3: Which category generates the highest revenue?

SELECT
    p.Category,
    SUM(s.Quantity) AS Total_Quantity_Sold,
    ROUND(SUM(s.Total_Sales), 2) AS Total_Revenue
FROM sales s
JOIN products p
    ON s.Product_Key = p.Product_Key
GROUP BY p.Category
ORDER BY Total_Revenue DESC;


-- QUESTION 4: Which city generates the highest revenue?

SELECT
    c.City,
    COUNT(*) AS Total_Transactions,
    ROUND(SUM(s.Total_Sales), 2) AS Total_Revenue
FROM sales s
JOIN customers c
    ON s.Customer_Key = c.Customer_Key
GROUP BY c.City
ORDER BY Total_Revenue DESC;


-- QUESTION 5: What are the monthly sales trends?

SELECT
    DATE_FORMAT(Order_Date, '%Y-%m') AS Sales_Month,
    COUNT(*) AS Total_Transactions,
    ROUND(SUM(Total_Sales), 2) AS Monthly_Revenue
FROM sales
GROUP BY DATE_FORMAT(Order_Date, '%Y-%m')
ORDER BY Sales_Month;


-- QUESTION 6: Who are the top 10 customers by spending?

SELECT
    c.Customer_ID,
    c.Customer_Name,
    c.City,
    COUNT(*) AS Total_Transactions,
    ROUND(SUM(s.Total_Sales), 2) AS Total_Spending
FROM sales s
JOIN customers c
    ON s.Customer_Key = c.Customer_Key
GROUP BY
    c.Customer_ID,
    c.Customer_Name,
    c.City
ORDER BY Total_Spending DESC
LIMIT 10;


-- QUESTION 7: What is the average revenue per product category transaction?

SELECT
    p.Category,
    COUNT(*) AS Total_Transactions,
    ROUND(AVG(s.Total_Sales), 2) AS Average_Transaction_Value,
    ROUND(SUM(s.Total_Sales), 2) AS Total_Revenue
FROM sales s
JOIN products p
    ON s.Product_Key = p.Product_Key
GROUP BY p.Category
ORDER BY Average_Transaction_Value DESC;


-- ADDITIONAL VERIFICATION: All Six Products

SELECT
    p.Product,
    p.Category,
    COUNT(s.Sales_Key) AS Transaction_Count,
    ROUND(COALESCE(SUM(s.Total_Sales), 0), 2) AS Total_Revenue
FROM products p
LEFT JOIN sales s
    ON p.Product_Key = s.Product_Key
GROUP BY p.Product, p.Category
ORDER BY Total_Revenue DESC;
