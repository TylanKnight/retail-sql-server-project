-- AI-assisted tests. Only targets the separate portfolio database.
-- Temporary UPDATE operations are rolled back; no identity inserts or deletes.
-- Run the entire file. Do not run inside another open transaction.
USE [CS660_Portfolio_20261130];
SET NOCOUNT ON;
IF @@TRANCOUNT <> 0 THROW 51000, 'An existing transaction is open. Stop.', 1;
IF DB_NAME() <> N'CS660_Portfolio_20261130' THROW 51000, 'Wrong database. Stop.', 1;
IF NOT EXISTS (SELECT 1 FROM dbo.Customer WHERE CustomerID=2)
 OR NOT EXISTS (SELECT 1 FROM dbo.Customer WHERE CustomerID=1)
 OR NOT EXISTS (SELECT 1 FROM dbo.Product WHERE ProductID=1)
 OR NOT EXISTS (SELECT 1 FROM dbo.Orders WHERE OrderID=1000)
 OR NOT EXISTS (SELECT 1 FROM dbo.OrderDetail WHERE OrderDetailID=1)
 THROW 51000, 'Required seed rows are missing. Stop.', 1;
DECLARE @Results TABLE (TestName varchar(100), Outcome varchar(10), Detail varchar(200));
DECLARE @ErrorNumber int;
SET XACT_ABORT ON;
BEGIN TRY
 BEGIN TRANSACTION;
 UPDATE dbo.Customer SET Email=(SELECT Email FROM dbo.Customer WHERE CustomerID=1) WHERE CustomerID=2;
 ROLLBACK TRANSACTION;
 INSERT @Results VALUES ('Duplicate email rejected','FAIL','Invalid update was accepted');
END TRY
BEGIN CATCH
 SET @ErrorNumber=ERROR_NUMBER();
 IF @@TRANCOUNT>0 ROLLBACK TRANSACTION;
 INSERT @Results VALUES ('Duplicate email rejected',CASE WHEN @ErrorNumber IN (2601,2627) THEN 'PASS' ELSE 'FAIL' END,CONCAT('SQL error ',@ErrorNumber));
END CATCH;

BEGIN TRY
 BEGIN TRANSACTION;
 UPDATE dbo.Orders SET CustomerID=-1 WHERE OrderID=1000;
 ROLLBACK TRANSACTION;
 INSERT @Results VALUES ('Unknown customer rejected','FAIL','Invalid update was accepted');
END TRY
BEGIN CATCH
 SET @ErrorNumber=ERROR_NUMBER();
 IF @@TRANCOUNT>0 ROLLBACK TRANSACTION;
 INSERT @Results VALUES ('Unknown customer rejected',CASE WHEN @ErrorNumber IN (547) THEN 'PASS' ELSE 'FAIL' END,CONCAT('SQL error ',@ErrorNumber));
END CATCH;

BEGIN TRY
 BEGIN TRANSACTION;
 UPDATE dbo.Product SET CategoryID=-1 WHERE ProductID=1;
 ROLLBACK TRANSACTION;
 INSERT @Results VALUES ('Unknown category rejected','FAIL','Invalid update was accepted');
END TRY
BEGIN CATCH
 SET @ErrorNumber=ERROR_NUMBER();
 IF @@TRANCOUNT>0 ROLLBACK TRANSACTION;
 INSERT @Results VALUES ('Unknown category rejected',CASE WHEN @ErrorNumber IN (547) THEN 'PASS' ELSE 'FAIL' END,CONCAT('SQL error ',@ErrorNumber));
END CATCH;

BEGIN TRY
 BEGIN TRANSACTION;
 UPDATE dbo.Product SET SupplierID=-1 WHERE ProductID=1;
 ROLLBACK TRANSACTION;
 INSERT @Results VALUES ('Unknown supplier rejected','FAIL','Invalid update was accepted');
END TRY
BEGIN CATCH
 SET @ErrorNumber=ERROR_NUMBER();
 IF @@TRANCOUNT>0 ROLLBACK TRANSACTION;
 INSERT @Results VALUES ('Unknown supplier rejected',CASE WHEN @ErrorNumber IN (547) THEN 'PASS' ELSE 'FAIL' END,CONCAT('SQL error ',@ErrorNumber));
END CATCH;

BEGIN TRY
 BEGIN TRANSACTION;
 UPDATE dbo.OrderDetail SET OrderID=-1 WHERE OrderDetailID=1;
 ROLLBACK TRANSACTION;
 INSERT @Results VALUES ('Unknown order rejected','FAIL','Invalid update was accepted');
END TRY
BEGIN CATCH
 SET @ErrorNumber=ERROR_NUMBER();
 IF @@TRANCOUNT>0 ROLLBACK TRANSACTION;
 INSERT @Results VALUES ('Unknown order rejected',CASE WHEN @ErrorNumber IN (547) THEN 'PASS' ELSE 'FAIL' END,CONCAT('SQL error ',@ErrorNumber));
END CATCH;

BEGIN TRY
 BEGIN TRANSACTION;
 UPDATE dbo.OrderDetail SET ProductID=-1 WHERE OrderDetailID=1;
 ROLLBACK TRANSACTION;
 INSERT @Results VALUES ('Unknown product rejected','FAIL','Invalid update was accepted');
END TRY
BEGIN CATCH
 SET @ErrorNumber=ERROR_NUMBER();
 IF @@TRANCOUNT>0 ROLLBACK TRANSACTION;
 INSERT @Results VALUES ('Unknown product rejected',CASE WHEN @ErrorNumber IN (547) THEN 'PASS' ELSE 'FAIL' END,CONCAT('SQL error ',@ErrorNumber));
END CATCH;

BEGIN TRY
 BEGIN TRANSACTION;
 UPDATE dbo.Product SET Price=-1 WHERE ProductID=1;
 ROLLBACK TRANSACTION;
 INSERT @Results VALUES ('Negative price rejected','FAIL','Invalid update was accepted');
END TRY
BEGIN CATCH
 SET @ErrorNumber=ERROR_NUMBER();
 IF @@TRANCOUNT>0 ROLLBACK TRANSACTION;
 INSERT @Results VALUES ('Negative price rejected',CASE WHEN @ErrorNumber IN (547) THEN 'PASS' ELSE 'FAIL' END,CONCAT('SQL error ',@ErrorNumber));
END CATCH;

BEGIN TRY
 BEGIN TRANSACTION;
 UPDATE dbo.Product SET QuantityOnHand=-1 WHERE ProductID=1;
 ROLLBACK TRANSACTION;
 INSERT @Results VALUES ('Negative stock rejected','FAIL','Invalid update was accepted');
END TRY
BEGIN CATCH
 SET @ErrorNumber=ERROR_NUMBER();
 IF @@TRANCOUNT>0 ROLLBACK TRANSACTION;
 INSERT @Results VALUES ('Negative stock rejected',CASE WHEN @ErrorNumber IN (547) THEN 'PASS' ELSE 'FAIL' END,CONCAT('SQL error ',@ErrorNumber));
END CATCH;

BEGIN TRY
 BEGIN TRANSACTION;
 UPDATE dbo.Product SET ReorderLevel=-1 WHERE ProductID=1;
 ROLLBACK TRANSACTION;
 INSERT @Results VALUES ('Negative reorder level rejected','FAIL','Invalid update was accepted');
END TRY
BEGIN CATCH
 SET @ErrorNumber=ERROR_NUMBER();
 IF @@TRANCOUNT>0 ROLLBACK TRANSACTION;
 INSERT @Results VALUES ('Negative reorder level rejected',CASE WHEN @ErrorNumber IN (547) THEN 'PASS' ELSE 'FAIL' END,CONCAT('SQL error ',@ErrorNumber));
END CATCH;

BEGIN TRY
 BEGIN TRANSACTION;
 UPDATE dbo.Orders SET OrderTotal=-1 WHERE OrderID=1000;
 ROLLBACK TRANSACTION;
 INSERT @Results VALUES ('Negative order total rejected','FAIL','Invalid update was accepted');
END TRY
BEGIN CATCH
 SET @ErrorNumber=ERROR_NUMBER();
 IF @@TRANCOUNT>0 ROLLBACK TRANSACTION;
 INSERT @Results VALUES ('Negative order total rejected',CASE WHEN @ErrorNumber IN (547) THEN 'PASS' ELSE 'FAIL' END,CONCAT('SQL error ',@ErrorNumber));
END CATCH;

BEGIN TRY
 BEGIN TRANSACTION;
 UPDATE dbo.OrderDetail SET Quantity=0 WHERE OrderDetailID=1;
 ROLLBACK TRANSACTION;
 INSERT @Results VALUES ('Zero line quantity rejected','FAIL','Invalid update was accepted');
END TRY
BEGIN CATCH
 SET @ErrorNumber=ERROR_NUMBER();
 IF @@TRANCOUNT>0 ROLLBACK TRANSACTION;
 INSERT @Results VALUES ('Zero line quantity rejected',CASE WHEN @ErrorNumber IN (547) THEN 'PASS' ELSE 'FAIL' END,CONCAT('SQL error ',@ErrorNumber));
END CATCH;

BEGIN TRY
 BEGIN TRANSACTION;
 UPDATE dbo.OrderDetail SET UnitPrice=-1 WHERE OrderDetailID=1;
 ROLLBACK TRANSACTION;
 INSERT @Results VALUES ('Negative line price rejected','FAIL','Invalid update was accepted');
END TRY
BEGIN CATCH
 SET @ErrorNumber=ERROR_NUMBER();
 IF @@TRANCOUNT>0 ROLLBACK TRANSACTION;
 INSERT @Results VALUES ('Negative line price rejected',CASE WHEN @ErrorNumber IN (547) THEN 'PASS' ELSE 'FAIL' END,CONCAT('SQL error ',@ErrorNumber));
END CATCH;

BEGIN TRY
 BEGIN TRANSACTION;
 UPDATE dbo.OrderDetail SET UnitPrice=NULL WHERE OrderDetailID=1;
 ROLLBACK TRANSACTION;
 INSERT @Results VALUES ('Missing line price rejected','FAIL','Invalid update was accepted');
END TRY
BEGIN CATCH
 SET @ErrorNumber=ERROR_NUMBER();
 IF @@TRANCOUNT>0 ROLLBACK TRANSACTION;
 INSERT @Results VALUES ('Missing line price rejected',CASE WHEN @ErrorNumber IN (515) THEN 'PASS' ELSE 'FAIL' END,CONCAT('SQL error ',@ErrorNumber));
END CATCH;

-- Exercise the actual low-stock report predicate below, at and above threshold.
DECLARE @Below bit=0,@Equal bit=0,@Above bit=0,@PriceStable bit=0;
DECLARE @RevenueBefore decimal(38,2),@RevenueAfter decimal(38,2);
BEGIN TRY
 BEGIN TRANSACTION;
 UPDATE dbo.Product SET ReorderLevel=10,QuantityOnHand=9 WHERE ProductID=1;
 IF EXISTS(SELECT 1 FROM dbo.Product p JOIN dbo.Category c ON c.CategoryID=p.CategoryID JOIN dbo.Supplier s ON s.SupplierID=p.SupplierID WHERE p.ProductID=1 AND p.QuantityOnHand<=p.ReorderLevel) SET @Below=1;
 UPDATE dbo.Product SET QuantityOnHand=10 WHERE ProductID=1;
 IF EXISTS(SELECT 1 FROM dbo.Product p JOIN dbo.Category c ON c.CategoryID=p.CategoryID JOIN dbo.Supplier s ON s.SupplierID=p.SupplierID WHERE p.ProductID=1 AND p.QuantityOnHand<=p.ReorderLevel) SET @Equal=1;
 UPDATE dbo.Product SET QuantityOnHand=11 WHERE ProductID=1;
 IF NOT EXISTS(SELECT 1 FROM dbo.Product p JOIN dbo.Category c ON c.CategoryID=p.CategoryID JOIN dbo.Supplier s ON s.SupplierID=p.SupplierID WHERE p.ProductID=1 AND p.QuantityOnHand<=p.ReorderLevel) SET @Above=1;
 SELECT @RevenueBefore=SUM(od.Quantity*od.UnitPrice) FROM dbo.Product p JOIN dbo.OrderDetail od ON p.ProductID=od.ProductID JOIN dbo.Orders o ON o.OrderID=od.OrderID WHERE p.ProductID=1;
 UPDATE dbo.Product SET Price=Price+100 WHERE ProductID=1;
 SELECT @RevenueAfter=SUM(od.Quantity*od.UnitPrice) FROM dbo.Product p JOIN dbo.OrderDetail od ON p.ProductID=od.ProductID JOIN dbo.Orders o ON o.OrderID=od.OrderID WHERE p.ProductID=1;
 IF @RevenueBefore=@RevenueAfter AND @RevenueBefore IS NOT NULL SET @PriceStable=1;
 ROLLBACK TRANSACTION;
 INSERT @Results VALUES
 ('Below reorder threshold included',CASE WHEN @Below=1 THEN 'PASS' ELSE 'FAIL' END,'Stock 9, threshold 10'),
 ('At reorder threshold included',CASE WHEN @Equal=1 THEN 'PASS' ELSE 'FAIL' END,'Stock 10, threshold 10'),
 ('Above reorder threshold excluded',CASE WHEN @Above=1 THEN 'PASS' ELSE 'FAIL' END,'Stock 11, threshold 10'),
 ('Line revenue survives catalog price change',CASE WHEN @PriceStable=1 THEN 'PASS' ELSE 'FAIL' END,CONCAT('Before ',@RevenueBefore,'; after ',@RevenueAfter));
END TRY
BEGIN CATCH
 IF @@TRANCOUNT>0 ROLLBACK TRANSACTION;
 THROW;
END CATCH;
SELECT * FROM @Results;
SELECT COUNT(*) AS TestsRun,SUM(CASE WHEN Outcome='PASS' THEN 1 ELSE 0 END) AS TestsPassed,SUM(CASE WHEN Outcome='FAIL' THEN 1 ELSE 0 END) AS TestsFailed FROM @Results;
SELECT @@TRANCOUNT AS OpenTransactions;