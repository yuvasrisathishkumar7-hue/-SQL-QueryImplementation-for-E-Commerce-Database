-- WEEK 7: SQL QUERY IMPLEMENTATION FOR E-COMMERCE DATABASE
-- TASK 6: RETRIEVE CUSTOMER AND PRODUCT INFORMATION

-- STEP 1: SELECT DATABASE
USE ecommerce_data_base;

-- STEP 2: DISPLAY CUSTOMER DETAILS WITH THEIR ORDERS
SELECT
    C.Customer_ID,
    C.Customer_Name,
    O.Order_ID,
    O.Order_Date,
    O.Total_Amount,
    O.Order_Status
FROM Customer C
INNER JOIN Orders O
ON C.Customer_ID = O.Customer_ID;

-- STEP 3: DISPLAY PRODUCT DETAILS WITH CATEGORY INFORMATION
SELECT
    P.Product_ID,
    P.Product_Name,
    P.Price,
    P.Category_ID
FROM Product P;

-- STEP 4: FIND CUSTOMERS WHO PURCHASED A SPECIFIC PRODUCT
SELECT DISTINCT
    C.Customer_ID,
    C.Customer_Name,
    P.Product_Name
FROM Customer C
INNER JOIN Orders O
ON C.Customer_ID = O.Customer_ID
INNER JOIN Order_Details OD
ON O.Order_ID = OD.Order_ID
INNER JOIN Product P
ON OD.Product_ID = P.Product_ID
WHERE P.Product_Name = 'Mobile';

-- STEP 5: DISPLAY PRODUCTS PURCHASED BY EACH CUSTOMER
SELECT
    C.Customer_ID,
    C.Customer_Name,
    P.Product_ID,
    P.Product_Name,
    OD.Order_ID
FROM Customer C
INNER JOIN Orders O
ON C.Customer_ID = O.Customer_ID
INNER JOIN Order_Details OD
ON O.Order_ID = OD.Order_ID
INNER JOIN Product P
ON OD.Product_ID = P.Product_ID
ORDER BY C.Customer_Name ASC;