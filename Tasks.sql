--Verifying the tables were loaded successfully:
Select * from Customers LIMIT 5;
Select * from Orders LIMIT 5;
Select * from Products LIMIT 5;
Select * from OrderDetails LIMIT 5;
Select * from Shipping LIMIT 5;
Select * from Regions LIMIT 5;
Select * from Locations LIMIT 5;
Select * from Inventory LIMIT 5;
Select * from Financials LIMIT 5;
Select * from Time_Dimensions LIMIT 5;

-- Tasks:

-- Task 5 : Insert, Update, Delete Examples

-- insert:
INSERT INTO Customers (Customer_ID, Customer_Name, Segment)
VALUES ('IN-999999', 'Indu Test', 'Corporate');

-- update:
UPDATE Customers
SET Segment = 'Information Technology'
WHERE Customer_ID = 'IN-999999';

-- delete:
DELETE FROM Customers
WHERE Customer_ID = 'IN-999999';

--Select Queries with 4 different statements:

--Using join: Shows customer name and order details with shipping cost
SELECT 
    c.Customer_Name,
    od.Order_ID,
    od.Product_ID,
    od.Quantity,
    s.Shipping_Cost
FROM Customers c
JOIN Orders o ON c.Customer_ID = o.Customer_ID
JOIN OrderDetails od ON o.Order_ID = od.Order_ID
JOIN Shipping s ON o.Order_ID = s.Order_ID
ORDER BY c.Customer_Name, od.Order_ID;

--Using Group by: total sales per customer

SELECT 
    c.Customer_Name,
    SUM(od.Sales) AS Total_Sales
FROM Customers c
JOIN Orders o ON c.Customer_ID = o.Customer_ID
JOIN OrderDetails od ON o.Order_ID = od.Order_ID
GROUP BY c.Customer_Name
ORDER BY Total_Sales DESC
LIMIT 10;

--Using Subquery: Customers having more than 10 orders:

SELECT Customer_Name, Segment
FROM Customers
WHERE Customer_ID IN (
    SELECT Customer_ID
    FROM Orders
    GROUP BY Customer_ID
    HAVING COUNT(*) > 10
);

--Using Aggregate function: Top 10 products by average profit:

SELECT 
    Product_ID,
    ROUND(AVG(Sales)::numeric, 2) AS Avg_Sales
FROM OrderDetails
GROUP BY Product_ID
ORDER BY Avg_Sales DESC
LIMIT 10;

--Task 5 : Function created in separate Task5_Function.sql:

--after the function File:
--insert using the function:
SELECT * FROM manage_customer('insert', 'IN-999001', 'Rishi Test', 'Corporate');

--update using function:
SELECT * FROM manage_customer('update', 'IN-999001', 'Rishitha Updated');

--select details using function:
SELECT * FROM manage_customer('select', 'IN-999001');

--delete using function:
SELECT * FROM manage_customer('delete', 'IN-999001');


--Task 6: 

--Function to check if the customer_ID exists  if not it creates a trigger and the transaction fails.

CREATE OR REPLACE FUNCTION log_order_failure()
RETURNS TRIGGER AS $$
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM Customers WHERE Customer_ID = NEW.Customer_ID
    ) THEN
        RAISE EXCEPTION 'Invalid Customer_ID: %', NEW.Customer_ID;
    END IF;

    RETURN NEW; 
END;
$$ LANGUAGE plpgsql;


--creating trigger;
CREATE TRIGGER order_failure_trigger
BEFORE INSERT ON Orders
FOR EACH ROW
EXECUTE FUNCTION log_order_failure();


-- Testing trigger by inserting into orders table with invalid Customer_ID

INSERT INTO Orders (Order_ID, Order_Date, Customer_ID, Order_Priority)
VALUES ('O-FAIL-01', CURRENT_DATE, 'RISHINVALID-CUST', 'High');


--TASK 7:

-- Select Query Optimization:
EXPLAIN ANALYZE
SELECT * FROM Orders WHERE Customer_ID = 'MV-174854';

-- Creating an index on orders table with customer id.
CREATE INDEX idx_orders_customer_id
ON Orders(Customer_ID);

--Verifying after adding index:
EXPLAIN ANALYZE
SELECT * FROM Orders WHERE Customer_ID = 'MV-174854';


--Join Query optimization:

EXPLAIN ANALYZE
SELECT o.Order_ID, c.Customer_Name
FROM Orders o
JOIN Customers c ON o.Customer_ID = c.Customer_ID;

-- creating index on customers table to perform the join efficiently:
CREATE INDEX idx_customers_customer_id
ON Customers(Customer_ID);

--Verifying the query after indexing:
EXPLAIN ANALYZE
SELECT o.Order_ID, c.Customer_Name
FROM Orders o
JOIN Customers c ON o.Customer_ID = c.Customer_ID;

-- Sorting query optimization:
EXPLAIN ANALYZE
SELECT * FROM Shipping ORDER BY Shipping_Cost DESC;

--creating index on Shipping table:
CREATE INDEX idx_shipping_cost
ON Shipping(Shipping_Cost DESC);

--Verifying the query after indexing:
EXPLAIN ANALYZE
SELECT * 
FROM Shipping
ORDER BY Shipping_Cost DESC;







