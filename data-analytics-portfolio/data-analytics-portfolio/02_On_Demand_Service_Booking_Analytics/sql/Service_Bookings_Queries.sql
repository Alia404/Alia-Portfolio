-- ============================================================================
-- Project 2: On-Demand Service Booking & Cancellation Analysis
-- Database: MySQL
-- Dataset: Service_Bookings_Data.csv (Table: bookings)
-- Note: source column names (Ride_Distance, Driver_Ratings, Cancelled_Rides_by_Driver)
--       are kept as in the original dataset; 'driver' = service partner here.
-- ============================================================================

CREATE DATABASE IF NOT EXISTS service_operations_db;
USE service_operations_db;

-- 1. View all completed (Successful) bookings
CREATE OR REPLACE VIEW vw_successful_bookings AS
SELECT * 
FROM bookings 
WHERE Booking_Status = 'Success';

-- 2. Average service distance per Service Category
CREATE OR REPLACE VIEW vw_avg_distance_by_category AS
SELECT 
    Service_Category, 
    ROUND(AVG(Ride_Distance), 2) AS Avg_Distance_Km
FROM bookings
GROUP BY Service_Category
ORDER BY Avg_Distance_Km DESC;

-- 3. Total bookings cancelled by Customers
CREATE OR REPLACE VIEW vw_customer_cancellations AS
SELECT 
    COUNT(Booking_ID) AS Total_Customer_Cancellations
FROM bookings
WHERE Booking_Status = 'Cancelled by Customer';

-- 4. Top 5 Repeat Customers by Booking Volume & Spend
CREATE OR REPLACE VIEW vw_top_5_repeat_customers AS
SELECT 
    Customer_ID, 
    COUNT(Booking_ID) AS Total_Bookings, 
    SUM(Booking_Value) AS Total_Spend
FROM bookings
GROUP BY Customer_ID
ORDER BY Total_Bookings DESC, Total_Spend DESC
LIMIT 5;

-- 5. Partner-Initiated Cancellations due to Personal or Equipment/Vehicle Issues
CREATE OR REPLACE VIEW vw_partner_issue_cancellations AS
SELECT 
    COUNT(Booking_ID) AS Partner_Equipment_Cancellations
FROM bookings
WHERE Cancelled_Rides_by_Driver = 'Personal & Car related issue';

-- 6. Revenue Split by Payment Method (UPI vs Cash vs Card) on Completed Bookings
CREATE OR REPLACE VIEW vw_revenue_by_payment_method AS
SELECT 
    Payment_Method, 
    COUNT(Booking_ID) AS Completed_Bookings, 
    SUM(Booking_Value) AS Net_Revenue
FROM bookings
WHERE Booking_Status = 'Success'
GROUP BY Payment_Method
ORDER BY Net_Revenue DESC;

-- 7. Service Category Quality Check: Average Customer vs Partner Ratings
CREATE OR REPLACE VIEW vw_category_ratings AS
SELECT 
    Service_Category, 
    ROUND(AVG(Customer_Rating), 2) AS Avg_Customer_Rating,
    ROUND(AVG(Driver_Ratings), 2) AS Avg_Partner_Rating
FROM bookings
WHERE Booking_Status = 'Success'
GROUP BY Service_Category;

-- 8. Root Cause Breakdown of All Booking Outcomes & Share %
CREATE OR REPLACE VIEW vw_unfulfilled_booking_rca AS
SELECT 
    Booking_Status, 
    COUNT(Booking_ID) AS Booking_Count,
    ROUND(COUNT(Booking_ID) * 100.0 / (SELECT COUNT(*) FROM bookings), 2) AS Share_Pct
FROM bookings
GROUP BY Booking_Status
ORDER BY Booking_Count DESC;
