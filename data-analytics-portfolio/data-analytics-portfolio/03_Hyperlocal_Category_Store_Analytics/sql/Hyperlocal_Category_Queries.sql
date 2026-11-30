-- ============================================================================
-- Project 3: Hyperlocal Category & Store Performance Analysis
-- Database: MySQL
-- Dataset: Hyperlocal_Store_Orders.xlsx (Table: store_orders)
-- Note: load the cleaned data (labels standardized in Power Query) before running.
-- ============================================================================

CREATE DATABASE IF NOT EXISTS hyperlocal_category_db;
USE hyperlocal_category_db;

-- 1. Overall Category KPI Summary (Revenue, AOV, Order Volume, Rating)
SELECT 
    COUNT(*) AS Total_Orders,
    ROUND(SUM(Sales), 2) AS Total_Revenue,
    ROUND(AVG(Sales), 2) AS Average_Order_Value,
    ROUND(AVG(Rating), 2) AS Avg_Customer_Rating
FROM store_orders;

-- 2. Top Performing Product Categories by Revenue & Order Volume
SELECT 
    Item_Type AS Product_Category,
    COUNT(*) AS Order_Volume,
    ROUND(SUM(Sales), 2) AS Total_Revenue,
    ROUND(AVG(Sales), 2) AS Avg_Order_Value,
    ROUND(AVG(Rating), 2) AS Avg_Rating
FROM store_orders
GROUP BY Item_Type
ORDER BY Total_Revenue DESC;

-- 3. City Zone Performance: Tier 1 vs. Tier 2 vs. Tier 3 Locations
SELECT 
    Outlet_Location_Type AS City_Tier,
    COUNT(*) AS Order_Volume,
    ROUND(SUM(Sales), 2) AS Total_Revenue,
    ROUND(SUM(Sales) * 100.0 / (SELECT SUM(Sales) FROM store_orders), 2) AS Revenue_Share_Pct,
    ROUND(AVG(Rating), 2) AS Avg_Rating
FROM store_orders
GROUP BY Outlet_Location_Type
ORDER BY Total_Revenue DESC;

-- 4. Store Format & Outlet Size Matrix Comparison
SELECT 
    Outlet_Type,
    Outlet_Size,
    COUNT(*) AS Order_Volume,
    ROUND(SUM(Sales), 2) AS Total_Revenue,
    ROUND(AVG(Sales), 2) AS Avg_Order_Value,
    ROUND(AVG(Item_Visibility), 4) AS Avg_Catalog_Visibility
FROM store_orders
GROUP BY Outlet_Type, Outlet_Size
ORDER BY Outlet_Type, Total_Revenue DESC;
