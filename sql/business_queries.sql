-- ============================================================
-- Ecommerce Sales Analytics
-- Business SQL Queries
-- Author: Livith Muthanna
-- ============================================================



-- ============================================================
-- Query 1: Display All Records
-- ============================================================


SELECT *
FROM superstore;



-- ============================================================
-- Query 2: Total Sales
-- ============================================================


SELECT
ROUND(SUM(Sales),2) AS Total_Sales
FROM superstore;



-- ============================================================
-- Query 3: Total Profit
-- ============================================================


SELECT
ROUND(SUM(Profit),2) AS Total_Profit
FROM superstore;



-- ============================================================
-- Query 4: Total Orders
-- ============================================================


SELECT
COUNT(DISTINCT "Order ID") AS Total_Orders
FROM superstore;



-- ============================================================
-- Query 5: Total Customers.
-- ============================================================


SELECT
COUNT(DISTINCT "Customer ID") AS Total_Customers
FROM superstore;


-- ============================================================
-- Query 6: Average Order Value
-- ============================================================


SELECT
ROUND(
SUM(Sales) /
COUNT(DISTINCT "Order ID"),2
) AS Average_Order_Value
FROM superstore;



-- ============================================================
-- Query 7: Total Quantity Sold.
-- ============================================================


SELECT
SUM(Quantity) AS Total_Quantity_Sold
FROM superstore;



-- ============================================================
-- Query 8: Sales by Category
-- ============================================================


SELECT
Category,
ROUND(SUM(Sales),2) AS Total_Sales
FROM superstore
GROUP BY Category
ORDER BY Total_Sales DESC;



-- ============================================================
-- Query 9: Profit by Category
-- ============================================================


SELECT
Category,
ROUND(SUM(Profit),2) AS Total_Profit
FROM superstore
GROUP BY Category
ORDER BY Total_Profit DESC;



-- ============================================================
-- Query 10: Sales by Sub-Category
-- ============================================================


SELECT
"Sub-Category",
ROUND(SUM(Sales),2) AS Total_Sales
FROM superstore
GROUP BY "Sub-Category"
ORDER BY Total_Sales DESC;



-- ============================================================
-- Query 11: Profit by Sub-Category
-- ============================================================


SELECT
"Sub-Category",
ROUND(SUM(Profit),2) AS Total_Profit
FROM superstore
GROUP BY "Sub-Category"
ORDER BY Total_Profit DESC;



-- ============================================================
-- Query 12: Top 10 Products by Sales.
-- ============================================================


SELECT
"Product Name",
ROUND(SUM(Sales),2) AS Total_Sales
FROM superstore
GROUP BY "Product Name"
ORDER BY Total_Sales DESC
LIMIT 10;



-- ============================================================
-- Query 13: Top 10 Products by Profit
-- ============================================================


SELECT
"Product Name",
ROUND(SUM(Profit),2) AS Total_Profit
FROM superstore
GROUP BY "Product Name"
ORDER BY Total_Profit DESC
LIMIT 10;



-- ============================================================
-- Query 14: Top 10 Customers by Sales
-- ============================================================


SELECT
"Customer Name",
ROUND(SUM(Sales),2) AS Total_Sales
FROM superstore
GROUP BY "Customer Name"
ORDER BY Total_Sales DESC
LIMIT 10;



-- ============================================================
-- Query 15: Top 10 Customers by Profit
-- ============================================================


SELECT
"Customer Name",
ROUND(SUM(Profit),2) AS Total_Profit
FROM superstore
GROUP BY "Customer Name"
ORDER BY Total_Profit DESC
LIMIT 10;



-- ============================================================
-- Query 16: Sales by Region
-- ============================================================


SELECT
Region,
ROUND(SUM(Sales),2) AS Total_Sales
FROM superstore
GROUP BY Region
ORDER BY Total_Sales DESC;



-- ============================================================
-- Query 17: Profit by Region.
-- ============================================================


SELECT
Region,
ROUND(SUM(Profit),2) AS Total_Profit
FROM superstore
GROUP BY Region
ORDER BY Total_Profit DESC;



-- ============================================================
-- Query 18: Top 10 States by Sales
-- ============================================================


SELECT
State,
ROUND(SUM(Sales),2) AS Total_Sales
FROM superstore
GROUP BY State
ORDER BY Total_Sales DESC
LIMIT 10;



-- ============================================================
-- Query 19: Sales by Customer Segment
-- ============================================================

SELECT
Segment,
ROUND(SUM(Sales),2) AS Total_Sales
FROM superstore
GROUP BY Segment
ORDER BY Total_Sales DESC;



-- ============================================================
-- Query 20: Profit by Customer Segment
-- ============================================================


SELECT
Segment,
ROUND(SUM(Profit),2) AS Total_Profit
FROM superstore
GROUP BY Segment
ORDER BY Total_Profit DESC;



-- ============================================================
-- Query 21: Average Sales by Category
-- ============================================================


SELECT
Category,
ROUND(AVG(Sales),2) AS Average_Sales
FROM superstore
GROUP BY Category
ORDER BY Average_Sales DESC;



-- ============================================================
-- Query 22: Average Profit by Category
-- ============================================================


SELECT
Category,
ROUND(AVG(Profit),2) AS Average_Profit
FROM superstore
GROUP BY Category
ORDER BY Average_Profit DESC;



-- ============================================================
-- Query 23: Products with Negative Profit
-- ============================================================


SELECT
"Product Name",
ROUND(SUM(Profit),2) AS Total_Profit
FROM superstore
GROUP BY "Product Name"
HAVING SUM(Profit) < 0
ORDER BY Total_Profit ASC;



-- ============================================================
-- Query 24: Orders with High Discounts
-- ============================================================


SELECT
"Order ID",
"Customer Name",
Discount,
Sales,
Profit
FROM superstore
WHERE Discount > 0.30
ORDER BY Discount DESC;



-- ============================================================
-- Query 25: Sales Performance Classification
-- ============================================================


SELECT
"Order ID",
Sales,
CASE
WHEN Sales >= 1000 THEN 'High Sales'
WHEN Sales >= 500 THEN 'Medium Sales'
ELSE 'Low Sales'
END AS Sales_Category
FROM superstore;



-- ============================================================
-- Query 26: Top 5 Products by Profit Using RANK()
-- ============================================================

WITH ProductProfit AS (
    SELECT
        "Product Name",
        ROUND(SUM(Profit),2) AS Total_Profit
    FROM superstore
    GROUP BY "Product Name"
)

SELECT
    "Product Name",
    Total_Profit,
    RANK() OVER (ORDER BY Total_Profit DESC) AS Profit_Rank
FROM ProductProfit
LIMIT 5;



-- ============================================================
-- Query 27: Rank Customers by Sales
-- ============================================================

WITH CustomerSales AS (
    SELECT
        "Customer Name",
        ROUND(SUM(Sales),2) AS Total_Sales
    FROM superstore
    GROUP BY "Customer Name"
)

SELECT
    "Customer Name",
    Total_Sales,
    DENSE_RANK() OVER (ORDER BY Total_Sales DESC) AS Sales_Rank
FROM CustomerSales;



-- ============================================================
-- Query 28: Percentage Contribution of Each Category
-- ============================================================

SELECT
    Category,
    ROUND(SUM(Sales),2) AS Category_Sales,

    ROUND(
        SUM(Sales) * 100.0 /
        (SELECT SUM(Sales) FROM superstore),
        2
    ) AS Sales_Percentage

FROM superstore
GROUP BY Category
ORDER BY Sales_Percentage DESC;



-- ============================================================
-- Query 29: Running Total of Sales
-- ============================================================

WITH MonthlySales AS (
SELECT
strftime('%Y-%m',"Order Date") AS Month,
SUM(Sales) AS Monthly_Sales
FROM superstore
GROUP BY Month
)
SELECT
Month,
Monthly_Sales,
SUM(Monthly_Sales)
OVER (ORDER BY Month)
AS Running_Total
FROM MonthlySales;



-- ============================================================
-- Query 30: Top Customer in Each Region
-- ============================================================

WITH CustomerRegionSales AS (
SELECT
Region,
"Customer Name",
SUM(Sales) AS Sales
FROM superstore
GROUP BY Region,"Customer Name"
),
RankedCustomers AS (
SELECT
*,
ROW_NUMBER() OVER(
PARTITION BY Region
ORDER BY Sales DESC
) AS rn
FROM CustomerRegionSales
)
SELECT
Region,
"Customer Name",
ROUND(Sales,2)
FROM RankedCustomers
WHERE rn=1;