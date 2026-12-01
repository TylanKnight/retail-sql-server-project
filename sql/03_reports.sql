-- Portfolio revision 2026-11-30 with AI assistance. Executed via user-run SSMS on 2026-11-30; edge-case tests pending.
/*==========================================================
  CS660 - Unit 3 Individual Project
  REPORT.sql
  Tylan Knight
  Microsoft SQL Server
  Purpose: Generate required reports for the retail store database.
==========================================================*/

USE CS660_Portfolio_20261130;
GO

/*==========================================================
  REPORT 1:
  Total revenue per month, grouped by customer
==========================================================*/

SELECT 
    c.CustomerID,
    c.FirstName + ' ' + c.LastName AS CustomerName,
    YEAR(o.OrderDate) AS SalesYear,
    MONTH(o.OrderDate) AS SalesMonth,
    SUM(o.OrderTotal) AS TotalRevenue
FROM Customer c
INNER JOIN Orders o
    ON c.CustomerID = o.CustomerID
GROUP BY 
    c.CustomerID,
    c.FirstName,
    c.LastName,
    YEAR(o.OrderDate),
    MONTH(o.OrderDate)
ORDER BY 
    SalesYear,
    SalesMonth,
    CustomerName;
GO

/*==========================================================
  REPORT 2:
  Total revenue per month, grouped by product
==========================================================*/

SELECT 
    p.ProductID,
    p.ProductName,
    YEAR(o.OrderDate) AS SalesYear,
    MONTH(o.OrderDate) AS SalesMonth,
    SUM(od.Quantity * od.UnitPrice) AS TotalRevenue
FROM Product p
INNER JOIN OrderDetail od
    ON p.ProductID = od.ProductID
INNER JOIN Orders o
    ON od.OrderID = o.OrderID
GROUP BY 
    p.ProductID,
    p.ProductName,
    YEAR(o.OrderDate),
    MONTH(o.OrderDate)
ORDER BY 
    SalesYear,
    SalesMonth,
    ProductName;
GO

/*==========================================================
  REPORT 3:
  Total count of products, grouped by category
==========================================================*/

SELECT 
    c.CategoryID,
    c.CategoryName,
    COUNT(p.ProductID) AS ProductCount
FROM Category c
LEFT JOIN Product p
    ON c.CategoryID = p.CategoryID
GROUP BY 
    c.CategoryID,
    c.CategoryName
ORDER BY 
    c.CategoryName;
GO

/*==========================================================
  REPORT 4:
  CROSSTAB / PIVOT report
  Monthly sales totals by customer
==========================================================*/

SELECT 
    CustomerID,
    SalesYear,
    CustomerName,
    ISNULL([1], 0) AS JanuarySales,
    ISNULL([2], 0) AS FebruarySales,
    ISNULL([3], 0) AS MarchSales,
    ISNULL([4], 0) AS AprilSales,
    ISNULL([5], 0) AS MaySales,
    ISNULL([6], 0) AS JuneSales,
    ISNULL([7], 0) AS JulySales,
    ISNULL([8], 0) AS AugustSales,
    ISNULL([9], 0) AS SeptemberSales,
    ISNULL([10], 0) AS OctoberSales,
    ISNULL([11], 0) AS NovemberSales,
    ISNULL([12], 0) AS DecemberSales
FROM
(
    SELECT 
        c.CustomerID,
        YEAR(o.OrderDate) AS SalesYear,
        c.FirstName + ' ' + c.LastName AS CustomerName,
        MONTH(o.OrderDate) AS SalesMonth,
        o.OrderTotal
    FROM Customer c
    INNER JOIN Orders o
        ON c.CustomerID = o.CustomerID
) AS SourceTable
PIVOT
(
    SUM(OrderTotal)
    FOR SalesMonth IN ([1], [2], [3], [4], [5], [6], [7], [8], [9], [10], [11], [12])
) AS PivotTable
ORDER BY SalesYear, CustomerName, CustomerID;
GO

/*==========================================================
  REPORT 5:
  Low inventory report
  Shows products at or below their reorder level
==========================================================*/

SELECT 
    p.ProductID,
    p.ProductName,
    p.QuantityOnHand,
    p.ReorderLevel,
    c.CategoryName,
    s.SupplierName
FROM Product p
INNER JOIN Category c
    ON p.CategoryID = c.CategoryID
INNER JOIN Supplier s
    ON p.SupplierID = s.SupplierID
WHERE p.QuantityOnHand <= p.ReorderLevel
ORDER BY 
    p.QuantityOnHand ASC,
    p.ProductName;
GO

/*==========================================================
  REPORT 6:
  Top-selling products by quantity sold
==========================================================*/

SELECT 
    p.ProductID,
    p.ProductName,
    SUM(od.Quantity) AS TotalQuantitySold
FROM Product p
INNER JOIN OrderDetail od
    ON p.ProductID = od.ProductID
GROUP BY 
    p.ProductID,
    p.ProductName
ORDER BY 
    TotalQuantitySold DESC,
    p.ProductName;
GO

/*==========================================================
  REPORT 7:
  Customer order history
  Shows all customer orders with order totals
==========================================================*/

SELECT 
    c.CustomerID,
    c.FirstName + ' ' + c.LastName AS CustomerName,
    o.OrderID,
    o.OrderDate,
    o.OrderTotal
FROM Customer c
INNER JOIN Orders o
    ON c.CustomerID = o.CustomerID
ORDER BY 
    CustomerName,
    o.OrderDate;
GO

/*==========================================================
  REPORT 8:
  Supplier product list
  Shows products provided by each supplier
==========================================================*/

SELECT 
    s.SupplierID,
    s.SupplierName,
    p.ProductID,
    p.ProductName,
    p.Price,
    p.QuantityOnHand
FROM Supplier s
INNER JOIN Product p
    ON s.SupplierID = p.SupplierID
ORDER BY 
    s.SupplierName,
    p.ProductName;
GO

/*==========================================================
  REPORT 9:
  Average product price by category
==========================================================*/

SELECT 
    c.CategoryID,
    c.CategoryName,
    AVG(p.Price) AS AverageProductPrice
FROM Category c
INNER JOIN Product p
    ON c.CategoryID = p.CategoryID
GROUP BY 
    c.CategoryID,
    c.CategoryName
ORDER BY 
    AverageProductPrice DESC;
GO

/*==========================================================
  END OF REPORT.sql
==========================================================*/


