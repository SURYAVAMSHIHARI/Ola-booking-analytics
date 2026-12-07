
-- ============================================
-- OLA RIDES DATA ANALYSIS PROJECT
-- ============================================

CREATE DATABASE IF NOT EXISTS Ola;
USE Ola;

-- 1. Retrieve all successful bookings
CREATE OR REPLACE VIEW Successful_Bookings AS
SELECT *
FROM bookings
WHERE Booking_Status = 'Success';


-- 2. Average ride distance for each vehicle type
CREATE OR REPLACE VIEW ride_distance_for_each_vehicle AS
SELECT
    Vehicle_Type,
    AVG(Ride_Distance) AS avg_distance
FROM bookings
GROUP BY Vehicle_Type;


-- 3. Total number of cancelled rides by customers
CREATE OR REPLACE VIEW cancelled_rides_by_customers AS
SELECT
    COUNT(*) AS total_cancelled_rides
FROM bookings
WHERE Booking_Status = 'cancelled by Customer';


-- 4. Top 5 customers who booked the highest number of rides
CREATE OR REPLACE VIEW Top_5_Customers AS
SELECT
    Customer_ID,
    COUNT(Booking_ID) AS total_rides
FROM bookings
GROUP BY Customer_ID
ORDER BY total_rides DESC
LIMIT 5;


-- 5. Rides cancelled by drivers due to personal and car-related issues
CREATE OR REPLACE VIEW Rides_cancelled_by_Drivers_P_C_Issues AS
SELECT
    COUNT(*) AS total_cancelled_rides
FROM bookings
WHERE cancelled_Rides_by_Driver =
'Personal & Car related issue';


-- 6. Maximum and minimum driver ratings for Prime Sedan bookings
CREATE OR REPLACE VIEW Max_Min_Driver_Rating AS
SELECT
    MAX(Driver_Ratings) AS max_rating,
    MIN(Driver_Ratings) AS min_rating
FROM bookings
WHERE Vehicle_Type = 'Prime Sedan';


-- 7. Retrieve all rides where payment was made using UPI
CREATE OR REPLACE VIEW UPI_Payment AS
SELECT *
FROM bookings
WHERE Payment_Method = 'UPI';


-- 8. Average customer rating per vehicle type
CREATE OR REPLACE VIEW AVG_Cust_Rating AS
SELECT
    Vehicle_Type,
    AVG(Customer_Rating) AS avg_customer_rating
FROM bookings
GROUP BY Vehicle_Type;


-- 9. Total booking value of successfully completed rides
CREATE OR REPLACE VIEW total_successful_ride_value AS
SELECT
    SUM(Booking_Value) AS total_successful_ride_value
FROM bookings
WHERE Booking_Status = 'Success';


-- 10. Incomplete rides along with the reason
CREATE OR REPLACE VIEW Incomplete_Rides_Reason AS
SELECT
    Booking_ID,
    Incomplete_Rides_Reason
FROM bookings
WHERE Incomplete_Rides = 'Yes';


-- ============================================
-- RETRIEVE ALL ANSWERS
-- ============================================

-- 1. Successful bookings
SELECT * FROM Successful_Bookings;

-- 2. Average ride distance by vehicle type
SELECT * FROM ride_distance_for_each_vehicle;

-- 3. Customer-cancelled rides
SELECT * FROM cancelled_rides_by_customers;

-- 4. Top 5 customers
SELECT * FROM Top_5_Customers;

-- 5. Driver cancellations
SELECT * FROM Rides_cancelled_by_Drivers_P_C_Issues;

-- 6. Maximum and minimum driver ratings
SELECT * FROM Max_Min_Driver_Rating;

-- 7. UPI payments
SELECT * FROM UPI_Payment;

-- 8. Average customer ratings
SELECT * FROM AVG_Cust_Rating;

-- 9. Total successful ride value
SELECT * FROM total_successful_ride_value;

-- 10. Incomplete rides and reasons
SELECT * FROM Incomplete_Rides_Reason;
