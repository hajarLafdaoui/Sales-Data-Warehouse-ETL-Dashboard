
-- 1. Date Dimension
CREATE TABLE DimDate (
    DateKey INT PRIMARY KEY,
    FullDate DATE,
    Year INT,
    Quarter INT,
    Month INT,
    MonthName VARCHAR(20),
    Day INT
);

-- 2. Customer Dimension
CREATE TABLE DimCustomer (
    CustomerKey INT PRIMARY KEY,
    CustomerID VARCHAR(50),
    CustomerName VARCHAR(100),
    Segment VARCHAR(50),
    Country VARCHAR(50),
    Region VARCHAR(50)
);

-- 3. Product Dimension
CREATE TABLE DimProduct (
    ProductKey INT PRIMARY KEY,
    ProductID VARCHAR(50),
    ProductName VARCHAR(200),
    Category VARCHAR(50),
    SubCategory VARCHAR(50)
);

-- 4. Sales Fact Table
CREATE TABLE FactSales (
    SalesKey INT PRIMARY KEY IDENTITY(1,1),
    OrderID VARCHAR(50),
    OrderDateKey INT,
    CustomerKey INT,
    ProductKey INT,
    SalesAmount DECIMAL(10,2),
    Quantity INT,
    Profit DECIMAL(10,2),
    Discount DECIMAL(5,2)
);

-- Foreign Key Relationships
ALTER TABLE FactSales ADD CONSTRAINT FK_FactSales_DimDate 
    FOREIGN KEY (OrderDateKey) REFERENCES DimDate(DateKey);
ALTER TABLE FactSales ADD CONSTRAINT FK_FactSales_DimCustomer 
    FOREIGN KEY (CustomerKey) REFERENCES DimCustomer(CustomerKey);
ALTER TABLE FactSales ADD CONSTRAINT FK_FactSales_DimProduct 
    FOREIGN KEY (ProductKey) REFERENCES DimProduct(ProductKey);