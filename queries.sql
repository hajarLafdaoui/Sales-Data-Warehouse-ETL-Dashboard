-- Query 1: Total sales by year
SELECT 
    d.Year,
    SUM(f.SalesAmount) AS TotalSales,
    SUM(f.Profit) AS TotalProfit
FROM FactSales f
JOIN DimDate d ON f.OrderDateKey = d.DateKey
GROUP BY d.Year
ORDER BY d.Year;

-- Query 2: Top 5 products by sales
SELECT TOP 5
    p.ProductName,
    SUM(f.SalesAmount) AS TotalSales
FROM FactSales f
JOIN DimProduct p ON f.ProductKey = p.ProductKey
GROUP BY p.ProductName
ORDER BY TotalSales DESC;

-- Query 3: Sales by customer segment
SELECT 
    c.Segment,
    SUM(f.SalesAmount) AS TotalSales,
    COUNT(DISTINCT c.CustomerKey) AS CustomerCount
FROM FactSales f
JOIN DimCustomer c ON f.CustomerKey = c.CustomerKey
GROUP BY c.Segment;

-- Query 4: Monthly sales trend (last 12 months)
SELECT TOP 12
    d.Year,
    d.Month,
    d.MonthName,
    SUM(f.SalesAmount) AS MonthlySales
FROM FactSales f
JOIN DimDate d ON f.OrderDateKey = d.DateKey
GROUP BY d.Year, d.Month, d.MonthName
ORDER BY d.Year DESC, d.Month DESC;