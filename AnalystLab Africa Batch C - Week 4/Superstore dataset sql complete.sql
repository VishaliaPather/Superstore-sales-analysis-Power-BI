/* 1. Load the dataset into SQL. */
SELECT * FROM Superstore;
--9994 rows

/* 2. First few rows */
SELECT TOP 10 *
FROM Superstore;

/* 3. Number of rows and columns: */

SELECT COUNT(*) AS Total_Rows
FROM Superstore;

SELECT COUNT(*) AS Total_Columns
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'Superstore';

/* Data Types of All Columns */
SELECT 
    COLUMN_NAME,
    DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'Superstore';

/* Numerical Features:
Row_ID
Postal_Code
Sales
Quantity
Discount
Profit

Categorical Features

Categorical columns:
Order_ID
Ship_Mode
Customer_ID
Customer_Name
Segment
Country
City
State
Region
Product_ID
Category
Sub_Category
Product_Name

These contain labels/groups rather than numbers. */

/* Possible Primary Key */
SELECT 
    Row_ID,
    COUNT(*) AS Duplicate_Count
FROM Superstore
GROUP BY Row_ID
HAVING COUNT(*) > 1;

/* Possible Primary Key:
Row_ID - because each transaction line has a unique
identifier. */

/* Brief Dataset Description

The Superstore dataset contains transactional sales
data from a retail business. It includes information
about customer orders, shipping details, product
categories, sales performance, discounts, and profit.
The dataset can be used to analyse sales trends,
customer behaviour, product performance, and regional
profitability. */

/* Data Cleaning */

--Missing Values

--Method 1

SELECT 
    COUNT(*) - COUNT(Row_ID) AS Row_ID_Missing,
    COUNT(*) - COUNT(Order_ID) AS Order_ID_Missing,
    COUNT(*) - COUNT(Order_Date) AS Order_Date_Missing,
    COUNT(*) - COUNT(Ship_Date) AS Ship_Date_Missing,
    COUNT(*) - COUNT(Ship_Mode) AS Ship_Mode_Missing,
    COUNT(*) - COUNT(Customer_ID) AS Customer_ID_Missing,
    COUNT(*) - COUNT(Customer_Name) AS Customer_Name_Missing,
    COUNT(*) - COUNT(Segment) AS Segment_Missing,
    COUNT(*) - COUNT(Country) AS Country_Missing,
    COUNT(*) - COUNT(City) AS City_Missing,
    COUNT(*) - COUNT(State) AS State_Missing,
    COUNT(*) - COUNT(Postal_Code) AS Postal_Code_Missing,
    COUNT(*) - COUNT(Region) AS Region_Missing,
    COUNT(*) - COUNT(Product_ID) AS Product_ID_Missing,
    COUNT(*) - COUNT(Category) AS Category_Missing,
    COUNT(*) - COUNT(Sub_Category) AS Sub_Category_Missing,
    COUNT(*) - COUNT(Product_Name) AS Product_Name_Missing,
    COUNT(*) - COUNT(Sales) AS Sales_Missing,
    COUNT(*) - COUNT(Quantity) AS Quantity_Missing,
    COUNT(*) - COUNT(Discount) AS Discount_Missing,
    COUNT(*) - COUNT(Profit) AS Profit_Missing
FROM Superstore;

--or Method 2

SELECT 
    SUM(CASE WHEN Row_ID IS NULL THEN 1 ELSE 0 END) AS Row_ID_Missing,
    SUM(CASE WHEN Order_ID IS NULL THEN 1 ELSE 0 END) AS Order_ID_Missing,
    SUM(CASE WHEN Order_Date IS NULL THEN 1 ELSE 0 END) AS Order_Date_Missing,
    SUM(CASE WHEN Ship_Date IS NULL THEN 1 ELSE 0 END) AS Ship_Date_Missing,
    SUM(CASE WHEN Ship_Mode IS NULL THEN 1 ELSE 0 END) AS Ship_Mode_Missing,
    SUM(CASE WHEN Customer_ID IS NULL THEN 1 ELSE 0 END) AS Customer_ID_Missing,
    SUM(CASE WHEN Customer_Name IS NULL THEN 1 ELSE 0 END) AS Customer_Name_Missing,
    SUM(CASE WHEN Segment IS NULL THEN 1 ELSE 0 END) AS Segment_Missing,
    SUM(CASE WHEN Country IS NULL THEN 1 ELSE 0 END) AS Country_Missing,
    SUM(CASE WHEN City IS NULL THEN 1 ELSE 0 END) AS City_Missing,
    SUM(CASE WHEN State IS NULL THEN 1 ELSE 0 END) AS State_Missing,
    SUM(CASE WHEN Postal_Code IS NULL THEN 1 ELSE 0 END) AS Postal_Code_Missing,
    SUM(CASE WHEN Region IS NULL THEN 1 ELSE 0 END) AS Region_Missing,
    SUM(CASE WHEN Product_ID IS NULL THEN 1 ELSE 0 END) AS Product_ID_Missing,
    SUM(CASE WHEN Category IS NULL THEN 1 ELSE 0 END) AS Category_Missing,
    SUM(CASE WHEN Sub_Category IS NULL THEN 1 ELSE 0 END) AS Sub_Category_Missing,
    SUM(CASE WHEN Product_Name IS NULL THEN 1 ELSE 0 END) AS Product_Name_Missing,
    SUM(CASE WHEN Sales IS NULL THEN 1 ELSE 0 END) AS Sales_Missing,
    SUM(CASE WHEN Quantity IS NULL THEN 1 ELSE 0 END) AS Quantity_Missing,
    SUM(CASE WHEN Discount IS NULL THEN 1 ELSE 0 END) AS Discount_Missing,
    SUM(CASE WHEN Profit IS NULL THEN 1 ELSE 0 END) AS Profit_Missing
FROM Superstore;

/* A missing value check was performed on all columns.
The results showed that there were no missing values
present in the dataset. Therefore, no missing value
handling was required, and the dataset was considered
complete for further analysis. */

--Duplicate Records

SELECT 
    Row_ID,
    COUNT(*) AS Duplicate_Count
FROM Superstore
GROUP BY Row_ID
HAVING COUNT(*) > 1;

SELECT *,
       COUNT(*) AS Duplicate_Count
FROM Superstore
GROUP BY 
    Row_ID,
    Order_ID,
    Order_Date,
    Ship_Date,
    Ship_Mode,
    Customer_ID,
    Customer_Name,
    Segment,
    Country,
    City,
    State,
    Postal_Code,
    Region,
    Product_ID,
    Category,
    Sub_Category,
    Product_Name,
    Sales,
    Quantity,
    Discount,
    Profit
HAVING COUNT(*) > 1;

/* Duplicate records were checked using both the primary
key (Row_ID) and all columns in the dataset. No duplicate
records were identified; therefore, no rows were removed.
The dataset remained unchanged and was suitable for further
analysis. */

--Check Date Formats (Order_Date and Ship_Date)
SELECT 
    Order_Date,
    Ship_Date
FROM Superstore
ORDER BY Order_Date;

--Check Text Formatting Consistency

SELECT DISTINCT Category
FROM Superstore;

SELECT DISTINCT Region
FROM Superstore;

SELECT DISTINCT Segment
FROM Superstore;

--Data Types
SELECT 
    COLUMN_NAME,
    DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'Superstore';

CREATE TABLE Superstore_Cleaned (
    Row_ID INT PRIMARY KEY,
    Order_ID VARCHAR(20),
    Order_Date DATE,
    Ship_Date DATE,
    Ship_Mode VARCHAR(50),
    Customer_ID VARCHAR(20),
    Customer_Name VARCHAR(100),
    Segment VARCHAR(50),
    Country VARCHAR(50),
    City VARCHAR(50),
    State VARCHAR(50),
    Postal_Code VARCHAR(20),
    Region VARCHAR(50),
    Product_ID VARCHAR(20),
    Category VARCHAR(50),
    Sub_Category VARCHAR(50),
    Product_Name VARCHAR(255),
    Sales DECIMAL(12,4),
    Quantity INT,
    Discount DECIMAL(3,2),
    Profit DECIMAL(12,4)
);

INSERT INTO Superstore_Cleaned
SELECT
    CAST(Row_ID AS INT),
    Order_ID,
    TRY_CAST(Order_Date AS DATE),
    TRY_CAST(Ship_Date AS DATE),   
    Ship_Mode,
    Customer_ID,
    Customer_Name,
    Segment,
    Country,
    City,
    State,
    Postal_Code,
    Region,
    Product_ID,
    Category,
    Sub_Category,
    Product_Name,
    TRY_CAST(Sales AS DECIMAL(12,4)),
    TRY_CAST(Quantity AS INT),
    TRY_CAST(Discount AS DECIMAL(3,2)),
    TRY_CAST(Profit AS DECIMAL(12,4))
FROM Superstore;

--Check
SELECT 
    COLUMN_NAME,
    DATA_TYPE,
    IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'Superstore_Cleaned';

--Check
SELECT TOP 10 *
FROM Superstore_Cleaned;

/* Data Validation */

/* Identify Invalid Values
Check for negative or zero values in Sales, Quantity,
and Profit */

SELECT *
FROM Superstore_Cleaned
WHERE Sales <= 0
   OR Quantity <= 0;

/* Negative profit values were retained because they
represent legitimate loss-making transactions and
provide useful business insights. They were not
considered invalid values. */

/* Check for Invalid Discounts
Discount should normally be between 0 and 1 (0%–100%). */
SELECT *
FROM Superstore_Cleaned
WHERE Discount < 0 
   OR Discount > 1;

--No invalid discount values.

/* Check Date Consistency
Ensure shipping date is not before order date. */

SELECT *
FROM Superstore_Cleaned
WHERE Ship_Date < Order_Date;

--No inconsistent dates found.

/* Check Inconsistent Records
Check whether IDs are missing: */

SELECT *
FROM Superstore_Cleaned
WHERE Row_ID IS NULL
   OR Order_ID IS NULL
   OR Customer_ID IS NULL
   OR Product_ID IS NULL;

SELECT *
FROM Superstore_Cleaned
WHERE Sales > 10000;
--5 rows

/* Exploratory Data Analysis (EDA) */

--1. Summary Statistics for Sales
SELECT
    AVG(Sales) AS Mean_Sales,
    MIN(Sales) AS Minimum_Sales,
    MAX(Sales) AS Maximum_Sales,
    STDEV(Sales) AS Standard_Deviation_Sales
FROM Superstore_Cleaned;

--Median Sales
SELECT DISTINCT
    PERCENTILE_CONT(0.5)
    WITHIN GROUP (ORDER BY Sales)
    OVER () AS Median_Sales
FROM Superstore_Cleaned;

--2. Summary Statistics for Quantity
SELECT
    AVG(Quantity) AS Mean_Quantity,
    MIN(Quantity) AS Minimum_Quantity,
    MAX(Quantity) AS Maximum_Quantity,
    STDEV(Quantity) AS Standard_Deviation_Quantity
FROM Superstore_Cleaned;

--Median Quantity
SELECT DISTINCT
    PERCENTILE_CONT(0.5) 
    WITHIN GROUP (ORDER BY Quantity) 
    OVER () AS Median_Quantity
FROM Superstore_Cleaned;

--3. Summary Statistics for Discount
SELECT
    AVG(Discount) AS Mean_Discount,
    MIN(Discount) AS Minimum_Discount,
    MAX(Discount) AS Maximum_Discount,
    STDEV(Discount) AS Standard_Deviation_Discount
FROM Superstore_Cleaned;

--Median Discount
SELECT DISTINCT
    PERCENTILE_CONT(0.5)
    WITHIN GROUP (ORDER BY Discount)
    OVER () AS Median_Discount
FROM Superstore_Cleaned;

--4. Summary Statistics for Profit
SELECT
    AVG(Profit) AS Mean_Profit,
    MIN(Profit) AS Minimum_Profit,
    MAX(Profit) AS Maximum_Profit,
    STDEV(Profit) AS Standard_Deviation_Profit
FROM Superstore_Cleaned;

--Median Profit
SELECT DISTINCT
    PERCENTILE_CONT(0.5)
    WITHIN GROUP (ORDER BY Profit)
    OVER () AS Median_Profit
FROM Superstore_Cleaned;

/* Analysis */

--Top-Selling Products
SELECT TOP 10
    Product_Name,
    SUM(Sales) AS Total_Sales,
    SUM(Quantity) AS Total_Quantity,
    SUM(Profit) AS Total_Profit
FROM Superstore_Cleaned
GROUP BY Product_Name
ORDER BY Total_Sales DESC;

--Most Purchased Products
SELECT TOP 10
    Product_Name,
    SUM(Quantity) AS Total_Quantity
FROM Superstore_Cleaned
GROUP BY Product_Name
ORDER BY Total_Quantity DESC;

--Customer Purchasing Behaviour
SELECT
    Segment,
    COUNT(DISTINCT Customer_ID) AS Number_of_Customers,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM Superstore_Cleaned
GROUP BY Segment
ORDER BY Total_Sales DESC;

SELECT DISTINCT COUNTRY
FROM SUPERSTORE;
--1 country USA

SELECT DISTINCT CITY FROM SUPERSTORE;
--531 cities

SELECT DISTINCT 
ORDER_DATE 
FROM Superstore;
--1237 rows

/* Task 2 — Define Key KPIs */

/* KPI 1: Total Revenue (Total Sales)
--Purpose: Measures the overall income generated from
sales. */
SELECT 
    SUM(Sales) AS Total_Revenue
FROM Superstore_Cleaned;

/* KPI 2: Total Profit
--Purpose: Shows the overall profitability of the
business. */
SELECT 
    SUM(Profit) AS Total_Profit
FROM Superstore_Cleaned;

/* KPI 3: Total Orders
--Purpose: Measures the number of customer orders. */
SELECT 
    COUNT(DISTINCT Order_ID) AS Total_Orders
FROM Superstore_Cleaned;

/* KPI 4: Profit Margin
--Purpose: Shows how much profit is made from each sales
dollar.

Formula:

Profit Margin = (Total Sales/Total Profit) ×100 */

SELECT 
    (SUM(Profit) / SUM(Sales)) * 100 AS Profit_Margin_Percentage
FROM Superstore_Cleaned;

/* KPI 5: Top Performing Region
--Purpose: Identifies the region generating the highest
revenue. */
SELECT TOP 1
    Region,
    SUM(Sales) AS Total_Sales
FROM Superstore_Cleaned
GROUP BY Region
ORDER BY Total_Sales DESC;

/* KPI 6: Best Selling Category
--Purpose: Identifies which product category performs
best. */
SELECT TOP 1
    Category,
    SUM(Sales) AS Total_Sales
FROM Superstore_Cleaned
GROUP BY Category
ORDER BY Total_Sales DESC;

--Total Quantity Sold
SELECT 
    SUM(Quantity) AS Total_Quantity_Sold
FROM Superstore_Cleaned;

-- Average Discount
SELECT 
    AVG(Discount) AS Average_Discount
FROM Superstore_Cleaned;

--Sales by Region (Clustered Bar Chart)
SELECT
    Region,
    SUM(Sales) AS Total_Sales
FROM Superstore_Cleaned
GROUP BY Region
ORDER BY Total_Sales DESC;

--Sales by Category (Donut Chart)
SELECT
    Category,
    SUM(Sales) AS Total_Sales
FROM Superstore_Cleaned
GROUP BY Category
ORDER BY Total_Sales DESC;

--Monthly Sales Trend (Line Chart)
SELECT
    YEAR(Order_Date) AS Year,
    MONTH(Order_Date) AS Month,
    SUM(Sales) AS Total_Sales
FROM Superstore_Cleaned
GROUP BY YEAR(Order_Date), MONTH(Order_Date)
ORDER BY Year, Month;

--Top 10 Products (Horizontal Bar Chart)
SELECT TOP 10
    Product_Name,
    SUM(Sales) AS Total_Sales
FROM Superstore_Cleaned
GROUP BY Product_Name
ORDER BY Total_Sales DESC;

--Profit by Region (Clustered Bar Chart)
SELECT
    Region,
    SUM(Profit) AS Total_Profit
FROM Superstore_Cleaned
GROUP BY Region
ORDER BY Total_Profit DESC;
