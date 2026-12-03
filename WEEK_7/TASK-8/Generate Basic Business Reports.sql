-- WEEK 7: SQL QUERY IMPLEMENTATION FOR E-COMMERCE DATABASE
-- TASK 8: GENERATE BASIC BUSINESS REPORTS

-- STEP 1: SELECT DATABASE
USE ecommerce_data_base;

-- REPORT 1: PRODUCT AVAILABILITY REPORT

-- STEP 2: DISPLAY PRODUCT AVAILABILITY DETAILS
SELECT
    Product_Name,
    Price,
    Stock_Quantity,
    CASE
        WHEN Stock_Quantity > 0 THEN 'Available'
        ELSE 'Out of Stock'
    END AS Availability_Status
FROM Product;

-- REPORT 2: CUSTOMER REPORT

-- STEP 3: DISPLAY TOTAL NUMBER OF CUSTOMERS
SELECT COUNT(*) AS Total_Customers
FROM Customer;

-- STEP 4: DISPLAY CUSTOMER LIST BY CITY
SELECT *
FROM Customer
ORDER BY City ASC, Customer_Name ASC;

-- STEP 5: DISPLAY NEW CUSTOMER REGISTRATIONS
-- Assumes the Customer table has a Registration_Date column
SELECT *
FROM Customer
WHERE Registration_Date >= DATE_SUB(CURDATE(), INTERVAL 30 DAY)
ORDER BY Registration_Date DESC;

-- REPORT 3: ORDER REPORT

-- STEP 6: DISPLAY TOTAL, COMPLETED, PENDING AND CANCELLED ORDERS
SELECT
    COUNT(*) AS Total_Orders,
    SUM(CASE WHEN Order_Status = 'Completed' THEN 1 ELSE 0 END)
        AS Completed_Orders,
    SUM(CASE WHEN Order_Status = 'Pending' THEN 1 ELSE 0 END)
        AS Pending_Orders,
    SUM(CASE WHEN Order_Status = 'Cancelled' THEN 1 ELSE 0 END)
        AS Cancelled_Orders
FROM Orders;

-- REPORT 4: PRODUCT PERFORMANCE REPORT

-- STEP 7: DISPLAY HIGHEST-PRICED PRODUCTS
SELECT
    Product_ID,
    Product_Name,
    Price
FROM Product
ORDER BY Price DESC
LIMIT 5;

-- STEP 8: DISPLAY MOST-REVIEWED PRODUCTS
SELECT
    P.Product_ID,
    P.Product_Name,
    COUNT(R.Review_ID) AS Total_Reviews
FROM Product P
INNER JOIN Review R
ON P.Product_ID = R.Product_ID
GROUP BY P.Product_ID, P.Product_Name
ORDER BY Total_Reviews DESC;

-- STEP 9: DISPLAY AVAILABLE PRODUCTS
SELECT
    Product_ID,
    Product_Name,
    Price,
    Stock_Quantity
FROM Product
WHERE Stock_Quantity > 0
ORDER BY Product_Name ASC;