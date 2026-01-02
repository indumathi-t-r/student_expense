--Creating relations as mentioned in the document with same primary keys:

-- Customers
CREATE TABLE Customers (
    Customer_ID TEXT PRIMARY KEY,
    Customer_Name TEXT,
    Segment TEXT
);

-- Orders
CREATE TABLE Orders (
    Order_ID TEXT PRIMARY KEY,
    Order_Date DATE,
    Customer_ID TEXT REFERENCES Customers(Customer_ID),
    Order_Priority TEXT
);

-- Products
CREATE TABLE Products (
    Product_ID TEXT PRIMARY KEY,
    Product_Name TEXT,
    Sub_Category TEXT,
    Category TEXT
);

-- OrderDetails
CREATE TABLE OrderDetails (
    Order_ID TEXT,
    Product_ID TEXT,
    Quantity INT,
    Discount FLOAT,
    Sales FLOAT,
    Profit FLOAT,
    PRIMARY KEY (Order_ID, Product_ID),
    FOREIGN KEY (Order_ID) REFERENCES Orders(Order_ID),
    FOREIGN KEY (Product_ID) REFERENCES Products(Product_ID)
);



-- Shipping
CREATE TABLE Shipping (
    Order_ID TEXT PRIMARY KEY,
    Ship_Date DATE,
    Ship_Mode TEXT,
    Shipping_Cost FLOAT,
    FOREIGN KEY (Order_ID) REFERENCES Orders(Order_ID)
);

-- Regions
CREATE TABLE Regions (
    Region_ID TEXT PRIMARY KEY,
    Region_Name TEXT,
    Market TEXT,
    Market2 TEXT
);

-- Locations
CREATE TABLE Locations (
    City TEXT,
    State TEXT,
    Country TEXT,
    Region_ID TEXT REFERENCES Regions(Region_ID),
    PRIMARY KEY (City, State, Country)
);

-- Inventory
CREATE TABLE Inventory (
    Product_ID TEXT PRIMARY KEY,
    Stock_Quantity INT,
    Restock_Threshold INT
);

-- Financials
CREATE TABLE Financials (
    Order_ID TEXT PRIMARY KEY,
    Total_Sales FLOAT,
    Total_Profit FLOAT,
    FOREIGN KEY (Order_ID) REFERENCES Orders(Order_ID)
);

-- Time Dimensions
CREATE TABLE Time_Dimensions (
    Order_ID TEXT PRIMARY KEY,
    Year INT,
    Week_Num INT,
    FOREIGN KEY (Order_ID) REFERENCES Orders(Order_ID)
);
