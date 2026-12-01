-- AI-assisted reporting tests using queries extracted from 03_reports.sql.
-- Temporary updates only; all changes rolled back. Run entire file.
USE [CS660_Portfolio_20261130];
SET NOCOUNT ON;
SET XACT_ABORT ON;
IF @@TRANCOUNT<>0 THROW 51000,'Existing transaction is open. Stop.',1;
IF DB_NAME()<>N'CS660_Portfolio_20261130' THROW 51000,'Wrong database. Stop.',1;
IF (SELECT COUNT(*) FROM dbo.Orders WHERE OrderID IN (1000,1001,1002))<>3
 OR (SELECT COUNT(*) FROM dbo.Customer WHERE CustomerID IN (1,2))<>2
 OR NOT EXISTS(SELECT 1 FROM dbo.Product WHERE ProductID=20)
 OR NOT EXISTS(SELECT 1 FROM dbo.Category WHERE CategoryID=19)
 THROW 51000,'Required seed rows missing. Stop.',1;
CREATE TABLE #Pivot (CustomerID int,SalesYear int,CustomerName varchar(101),Jan decimal(38,2),Feb decimal(38,2),Mar decimal(38,2),Apr decimal(38,2),May decimal(38,2),Jun decimal(38,2),Jul decimal(38,2),Aug decimal(38,2),Sep decimal(38,2),Oct decimal(38,2),Nov decimal(38,2),Dec decimal(38,2));
CREATE TABLE #Category (CategoryID int,CategoryName varchar(100),ProductCount int);
DECLARE @July bit=0,@December bit=0,@Names bit=0,@Years bit=0,@Empty bit=0;
BEGIN TRY
 BEGIN TRANSACTION;
 UPDATE c SET FirstName=s.FirstName,LastName=s.LastName FROM dbo.Customer c CROSS JOIN dbo.Customer s WHERE c.CustomerID=2 AND s.CustomerID=1;
 UPDATE dbo.Orders SET OrderDate='20260715',OrderTotal=10 WHERE OrderID=1000;
 UPDATE dbo.Orders SET OrderDate='20261215',OrderTotal=20 WHERE OrderID=1001;
 UPDATE dbo.Orders SET CustomerID=1,OrderDate='20270715',OrderTotal=30 WHERE OrderID=1002;
 UPDATE dbo.Product SET CategoryID=19 WHERE CategoryID=20;
 INSERT INTO #Pivot EXEC(N'SELECT 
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
        c.FirstName + '' '' + c.LastName AS CustomerName,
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
ORDER BY SalesYear, CustomerName, CustomerID;');
 INSERT INTO #Category EXEC(N'SELECT 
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
    c.CategoryName;');
 IF EXISTS(SELECT 1 FROM #Pivot WHERE CustomerID=1 AND SalesYear=2026 AND Jul=10) SET @July=1;
 IF EXISTS(SELECT 1 FROM #Pivot WHERE CustomerID=2 AND SalesYear=2026 AND Dec=20) SET @December=1;
 IF (SELECT COUNT(*) FROM #Pivot WHERE SalesYear=2026 AND CustomerID IN (1,2))=2
 AND (SELECT COUNT(DISTINCT CustomerName) FROM #Pivot WHERE SalesYear=2026 AND CustomerID IN (1,2))=1 SET @Names=1;
 IF (SELECT COUNT(*) FROM #Pivot WHERE CustomerID=1)=2
 AND EXISTS(SELECT 1 FROM #Pivot WHERE CustomerID=1 AND SalesYear=2026 AND Jul=10)
 AND EXISTS(SELECT 1 FROM #Pivot WHERE CustomerID=1 AND SalesYear=2027 AND Jul=30) SET @Years=1;
 IF EXISTS(SELECT 1 FROM #Category WHERE CategoryID=20 AND ProductCount=0) SET @Empty=1;
 ROLLBACK TRANSACTION;
END TRY
BEGIN CATCH
 IF @@TRANCOUNT>0 ROLLBACK TRANSACTION;
 THROW;
END CATCH;
SELECT TestName,CASE WHEN Passed=1 THEN 'PASS' ELSE 'FAIL' END AS Outcome
FROM (VALUES ('July sales included',@July),('December sales included',@December),('Same customer names remain separate',@Names),('Different years remain separate',@Years),('Empty category remains with zero products',@Empty)) t(TestName,Passed);
SELECT 5 AS TestsRun,CONVERT(int,@July)+CONVERT(int,@December)+CONVERT(int,@Names)+CONVERT(int,@Years)+CONVERT(int,@Empty) AS TestsPassed,@@TRANCOUNT AS OpenTransactions;