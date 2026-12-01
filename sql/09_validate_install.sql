-- Creates a separate validation database and retains it for inspection.
-- No changes to RetailStoreDB or CS660_Portfolio_20261130.
SET NOCOUNT ON;
IF @@TRANCOUNT<>0 THROW 51000,'An existing transaction is open. Stop.',1;
IF DB_ID(N'CS660_Portfolio_Validation') IS NOT NULL
 THROW 51000,'Validation database already exists. Stop; do not overwrite.',1;
DECLARE @Setup nvarchar(max)=N'-- AI-assisted portfolio reconstruction from coursework and verified metadata.
-- Run this entire file in SSMS. No SQLCMD mode is needed.
-- Creates only CS660_Portfolio_Validation; does not modify RetailStoreDB.
-- If setup fails, retain the error and stop. Do not delete or rerun against an existing database.
SET NOCOUNT ON;
IF DB_ID(N''CS660_Portfolio_Validation'') IS NOT NULL
BEGIN
    THROW 51000, ''Portfolio database already exists. Nothing was changed. Stop and review.'', 1;
END;
BEGIN TRY
    EXEC(N''CREATE DATABASE [CS660_Portfolio_Validation];'');
    EXEC(N''USE [CS660_Portfolio_Validation];
SET XACT_ABORT ON;
BEGIN TRANSACTION;
CREATE TABLE dbo.Category (
 CategoryID int IDENTITY(1,1) PRIMARY KEY,
 CategoryName varchar(100) NOT NULL
);
CREATE TABLE dbo.Supplier (
 SupplierID int IDENTITY(1,1) PRIMARY KEY,
 SupplierName varchar(100) NOT NULL,
 ContactPhone varchar(20) NULL
);
CREATE TABLE dbo.Customer (
 CustomerID int IDENTITY(1,1) PRIMARY KEY,
 FirstName varchar(50) NOT NULL, LastName varchar(50) NOT NULL,
 Email varchar(100) NOT NULL UNIQUE,
 PhoneNumber varchar(20) NULL, Address varchar(150) NULL
);
CREATE TABLE dbo.Product (
 ProductID int IDENTITY(1,1) PRIMARY KEY,
 ProductName varchar(100) NOT NULL,
 Price decimal(10,2) NOT NULL CHECK (Price >= 0),
 QuantityOnHand int NOT NULL CHECK (QuantityOnHand >= 0),
 ReorderLevel int NOT NULL CHECK (ReorderLevel >= 0),
 CategoryID int NOT NULL REFERENCES dbo.Category(CategoryID),
 SupplierID int NOT NULL REFERENCES dbo.Supplier(SupplierID)
);
CREATE TABLE dbo.Orders (
 OrderID int IDENTITY(1000,1) PRIMARY KEY,
 OrderDate date NOT NULL,
 CustomerID int NOT NULL REFERENCES dbo.Customer(CustomerID),
 OrderTotal decimal(10,2) NOT NULL CHECK (OrderTotal >= 0)
);
CREATE TABLE dbo.OrderDetail (
 OrderDetailID int IDENTITY(1,1) PRIMARY KEY,
 OrderID int NOT NULL REFERENCES dbo.Orders(OrderID),
 ProductID int NOT NULL REFERENCES dbo.Product(ProductID),
 Quantity int NOT NULL CHECK (Quantity > 0),
 UnitPrice decimal(10,2) NULL CHECK (UnitPrice >= 0)
);

/* CS660 Unit 3 - DML.sql - Tylan Knight */


-- Insert 20 category records
INSERT INTO Category (CategoryName) VALUES (''''Electronics'''');
INSERT INTO Category (CategoryName) VALUES (''''Home Goods'''');
INSERT INTO Category (CategoryName) VALUES (''''Clothing'''');
INSERT INTO Category (CategoryName) VALUES (''''Sporting Goods'''');
INSERT INTO Category (CategoryName) VALUES (''''Outdoor'''');
INSERT INTO Category (CategoryName) VALUES (''''Toys'''');
INSERT INTO Category (CategoryName) VALUES (''''Books'''');
INSERT INTO Category (CategoryName) VALUES (''''Office Supplies'''');
INSERT INTO Category (CategoryName) VALUES (''''Kitchen'''');
INSERT INTO Category (CategoryName) VALUES (''''Automotive'''');
INSERT INTO Category (CategoryName) VALUES (''''Health'''');
INSERT INTO Category (CategoryName) VALUES (''''Beauty'''');
INSERT INTO Category (CategoryName) VALUES (''''Pet Supplies'''');
INSERT INTO Category (CategoryName) VALUES (''''Garden'''');
INSERT INTO Category (CategoryName) VALUES (''''Footwear'''');
INSERT INTO Category (CategoryName) VALUES (''''Jewelry'''');
INSERT INTO Category (CategoryName) VALUES (''''Music'''');
INSERT INTO Category (CategoryName) VALUES (''''Gaming'''');
INSERT INTO Category (CategoryName) VALUES (''''Furniture'''');
INSERT INTO Category (CategoryName) VALUES (''''Seasonal'''');

-- Insert 20 supplier records
INSERT INTO Supplier (SupplierName, ContactPhone) VALUES (''''West Coast Electronics'''', ''''916-555-1001'''');
INSERT INTO Supplier (SupplierName, ContactPhone) VALUES (''''Home Basics Supply'''', ''''916-555-1002'''');
INSERT INTO Supplier (SupplierName, ContactPhone) VALUES (''''Urban Apparel Group'''', ''''916-555-1003'''');
INSERT INTO Supplier (SupplierName, ContactPhone) VALUES (''''Peak Sports Supply'''', ''''916-555-1004'''');
INSERT INTO Supplier (SupplierName, ContactPhone) VALUES (''''Outdoor Trail Products'''', ''''916-555-1005'''');
INSERT INTO Supplier (SupplierName, ContactPhone) VALUES (''''Kids Fun Distributors'''', ''''916-555-1006'''');
INSERT INTO Supplier (SupplierName, ContactPhone) VALUES (''''Readers Warehouse'''', ''''916-555-1007'''');
INSERT INTO Supplier (SupplierName, ContactPhone) VALUES (''''Office Source Direct'''', ''''916-555-1008'''');
INSERT INTO Supplier (SupplierName, ContactPhone) VALUES (''''Kitchen Pro Supply'''', ''''916-555-1009'''');
INSERT INTO Supplier (SupplierName, ContactPhone) VALUES (''''AutoCare Wholesale'''', ''''916-555-1010'''');
INSERT INTO Supplier (SupplierName, ContactPhone) VALUES (''''Wellness Partner Supply'''', ''''916-555-1011'''');
INSERT INTO Supplier (SupplierName, ContactPhone) VALUES (''''Beauty Market Vendor'''', ''''916-555-1012'''');
INSERT INTO Supplier (SupplierName, ContactPhone) VALUES (''''Pet Central Supply'''', ''''916-555-1013'''');
INSERT INTO Supplier (SupplierName, ContactPhone) VALUES (''''Green Garden Wholesale'''', ''''916-555-1014'''');
INSERT INTO Supplier (SupplierName, ContactPhone) VALUES (''''Comfort Footwear Supply'''', ''''916-555-1015'''');
INSERT INTO Supplier (SupplierName, ContactPhone) VALUES (''''Classic Jewelry Vendor'''', ''''916-555-1016'''');
INSERT INTO Supplier (SupplierName, ContactPhone) VALUES (''''Sound House Distribution'''', ''''916-555-1017'''');
INSERT INTO Supplier (SupplierName, ContactPhone) VALUES (''''Next Level Gaming Supply'''', ''''916-555-1018'''');
INSERT INTO Supplier (SupplierName, ContactPhone) VALUES (''''Modern Furniture Supply'''', ''''916-555-1019'''');
INSERT INTO Supplier (SupplierName, ContactPhone) VALUES (''''Seasonal Goods Direct'''', ''''916-555-1020'''');

-- Insert 20 customer records
INSERT INTO Customer (FirstName, LastName, Email, PhoneNumber, Address) VALUES (''''James'''', ''''Wilson'''', ''''james.wilson@example.com'''', ''''916-555-2001'''', ''''101 Main Street'''');
INSERT INTO Customer (FirstName, LastName, Email, PhoneNumber, Address) VALUES (''''Maria'''', ''''Garcia'''', ''''maria.garcia@example.com'''', ''''916-555-2002'''', ''''102 Main Street'''');
INSERT INTO Customer (FirstName, LastName, Email, PhoneNumber, Address) VALUES (''''Robert'''', ''''Johnson'''', ''''robert.johnson@example.com'''', ''''916-555-2003'''', ''''103 Main Street'''');
INSERT INTO Customer (FirstName, LastName, Email, PhoneNumber, Address) VALUES (''''Ashley'''', ''''Brown'''', ''''ashley.brown@example.com'''', ''''916-555-2004'''', ''''104 Main Street'''');
INSERT INTO Customer (FirstName, LastName, Email, PhoneNumber, Address) VALUES (''''Michael'''', ''''Davis'''', ''''michael.davis@example.com'''', ''''916-555-2005'''', ''''105 Main Street'''');
INSERT INTO Customer (FirstName, LastName, Email, PhoneNumber, Address) VALUES (''''Jessica'''', ''''Martinez'''', ''''jessica.martinez@example.com'''', ''''916-555-2006'''', ''''106 Main Street'''');
INSERT INTO Customer (FirstName, LastName, Email, PhoneNumber, Address) VALUES (''''Daniel'''', ''''Taylor'''', ''''daniel.taylor@example.com'''', ''''916-555-2007'''', ''''107 Main Street'''');
INSERT INTO Customer (FirstName, LastName, Email, PhoneNumber, Address) VALUES (''''Sarah'''', ''''Anderson'''', ''''sarah.anderson@example.com'''', ''''916-555-2008'''', ''''108 Main Street'''');
INSERT INTO Customer (FirstName, LastName, Email, PhoneNumber, Address) VALUES (''''David'''', ''''Thomas'''', ''''david.thomas@example.com'''', ''''916-555-2009'''', ''''109 Main Street'''');
INSERT INTO Customer (FirstName, LastName, Email, PhoneNumber, Address) VALUES (''''Nicole'''', ''''Moore'''', ''''nicole.moore@example.com'''', ''''916-555-2010'''', ''''110 Main Street'''');
INSERT INTO Customer (FirstName, LastName, Email, PhoneNumber, Address) VALUES (''''Christopher'''', ''''Lee'''', ''''christopher.lee@example.com'''', ''''916-555-2011'''', ''''111 Main Street'''');
INSERT INTO Customer (FirstName, LastName, Email, PhoneNumber, Address) VALUES (''''Amanda'''', ''''White'''', ''''amanda.white@example.com'''', ''''916-555-2012'''', ''''112 Main Street'''');
INSERT INTO Customer (FirstName, LastName, Email, PhoneNumber, Address) VALUES (''''Matthew'''', ''''Harris'''', ''''matthew.harris@example.com'''', ''''916-555-2013'''', ''''113 Main Street'''');
INSERT INTO Customer (FirstName, LastName, Email, PhoneNumber, Address) VALUES (''''Brittany'''', ''''Clark'''', ''''brittany.clark@example.com'''', ''''916-555-2014'''', ''''114 Main Street'''');
INSERT INTO Customer (FirstName, LastName, Email, PhoneNumber, Address) VALUES (''''Joshua'''', ''''Lewis'''', ''''joshua.lewis@example.com'''', ''''916-555-2015'''', ''''115 Main Street'''');
INSERT INTO Customer (FirstName, LastName, Email, PhoneNumber, Address) VALUES (''''Kayla'''', ''''Young'''', ''''kayla.young@example.com'''', ''''916-555-2016'''', ''''116 Main Street'''');
INSERT INTO Customer (FirstName, LastName, Email, PhoneNumber, Address) VALUES (''''Andrew'''', ''''King'''', ''''andrew.king@example.com'''', ''''916-555-2017'''', ''''117 Main Street'''');
INSERT INTO Customer (FirstName, LastName, Email, PhoneNumber, Address) VALUES (''''Lauren'''', ''''Scott'''', ''''lauren.scott@example.com'''', ''''916-555-2018'''', ''''118 Main Street'''');
INSERT INTO Customer (FirstName, LastName, Email, PhoneNumber, Address) VALUES (''''Anthony'''', ''''Green'''', ''''anthony.green@example.com'''', ''''916-555-2019'''', ''''119 Main Street'''');
INSERT INTO Customer (FirstName, LastName, Email, PhoneNumber, Address) VALUES (''''Rachel'''', ''''Adams'''', ''''rachel.adams@example.com'''', ''''916-555-2020'''', ''''120 Main Street'''');

-- Insert 20 product records
INSERT INTO Product (ProductName, Price, QuantityOnHand, ReorderLevel, CategoryID, SupplierID) VALUES (''''Wireless Headphones'''', 79.99, 45, 10, 1, 1);
INSERT INTO Product (ProductName, Price, QuantityOnHand, ReorderLevel, CategoryID, SupplierID) VALUES (''''Desk Lamp'''', 24.99, 60, 15, 2, 2);
INSERT INTO Product (ProductName, Price, QuantityOnHand, ReorderLevel, CategoryID, SupplierID) VALUES (''''Cotton T-Shirt'''', 14.99, 120, 25, 3, 3);
INSERT INTO Product (ProductName, Price, QuantityOnHand, ReorderLevel, CategoryID, SupplierID) VALUES (''''Basketball'''', 29.99, 35, 8, 4, 4);
INSERT INTO Product (ProductName, Price, QuantityOnHand, ReorderLevel, CategoryID, SupplierID) VALUES (''''Camping Chair'''', 39.99, 28, 6, 5, 5);
INSERT INTO Product (ProductName, Price, QuantityOnHand, ReorderLevel, CategoryID, SupplierID) VALUES (''''Building Blocks Set'''', 22.99, 50, 10, 6, 6);
INSERT INTO Product (ProductName, Price, QuantityOnHand, ReorderLevel, CategoryID, SupplierID) VALUES (''''Database Design Book'''', 64.99, 18, 5, 7, 7);
INSERT INTO Product (ProductName, Price, QuantityOnHand, ReorderLevel, CategoryID, SupplierID) VALUES (''''Notebook Pack'''', 9.99, 200, 40, 8, 8);
INSERT INTO Product (ProductName, Price, QuantityOnHand, ReorderLevel, CategoryID, SupplierID) VALUES (''''Stainless Steel Pan'''', 34.99, 25, 7, 9, 9);
INSERT INTO Product (ProductName, Price, QuantityOnHand, ReorderLevel, CategoryID, SupplierID) VALUES (''''Car Cleaning Kit'''', 19.99, 40, 10, 10, 10);
INSERT INTO Product (ProductName, Price, QuantityOnHand, ReorderLevel, CategoryID, SupplierID) VALUES (''''First Aid Kit'''', 18.99, 55, 12, 11, 11);
INSERT INTO Product (ProductName, Price, QuantityOnHand, ReorderLevel, CategoryID, SupplierID) VALUES (''''Hair Dryer'''', 49.99, 22, 5, 12, 12);
INSERT INTO Product (ProductName, Price, QuantityOnHand, ReorderLevel, CategoryID, SupplierID) VALUES (''''Dog Leash'''', 12.99, 70, 15, 13, 13);
INSERT INTO Product (ProductName, Price, QuantityOnHand, ReorderLevel, CategoryID, SupplierID) VALUES (''''Garden Hose'''', 27.99, 30, 6, 14, 14);
INSERT INTO Product (ProductName, Price, QuantityOnHand, ReorderLevel, CategoryID, SupplierID) VALUES (''''Running Shoes'''', 89.99, 38, 8, 15, 15);
INSERT INTO Product (ProductName, Price, QuantityOnHand, ReorderLevel, CategoryID, SupplierID) VALUES (''''Silver Necklace'''', 59.99, 16, 4, 16, 16);
INSERT INTO Product (ProductName, Price, QuantityOnHand, ReorderLevel, CategoryID, SupplierID) VALUES (''''Bluetooth Speaker'''', 44.99, 36, 9, 17, 17);
INSERT INTO Product (ProductName, Price, QuantityOnHand, ReorderLevel, CategoryID, SupplierID) VALUES (''''Gaming Mouse'''', 39.99, 42, 10, 18, 18);
INSERT INTO Product (ProductName, Price, QuantityOnHand, ReorderLevel, CategoryID, SupplierID) VALUES (''''Office Chair'''', 129.99, 12, 3, 19, 19);
INSERT INTO Product (ProductName, Price, QuantityOnHand, ReorderLevel, CategoryID, SupplierID) VALUES (''''Holiday Gift Wrap'''', 7.99, 90, 20, 20, 20);

-- Insert 20 order records
INSERT INTO Orders (CustomerID, OrderDate, OrderTotal) VALUES (1, ''''2026-01-05'''', 119.98);
INSERT INTO Orders (CustomerID, OrderDate, OrderTotal) VALUES (2, ''''2026-01-12'''', 24.99);
INSERT INTO Orders (CustomerID, OrderDate, OrderTotal) VALUES (3, ''''2026-01-18'''', 44.97);
INSERT INTO Orders (CustomerID, OrderDate, OrderTotal) VALUES (4, ''''2026-02-02'''', 29.99);
INSERT INTO Orders (CustomerID, OrderDate, OrderTotal) VALUES (5, ''''2026-02-10'''', 79.98);
INSERT INTO Orders (CustomerID, OrderDate, OrderTotal) VALUES (6, ''''2026-02-19'''', 22.99);
INSERT INTO Orders (CustomerID, OrderDate, OrderTotal) VALUES (7, ''''2026-03-03'''', 64.99);
INSERT INTO Orders (CustomerID, OrderDate, OrderTotal) VALUES (8, ''''2026-03-12'''', 19.98);
INSERT INTO Orders (CustomerID, OrderDate, OrderTotal) VALUES (9, ''''2026-03-20'''', 34.99);
INSERT INTO Orders (CustomerID, OrderDate, OrderTotal) VALUES (10, ''''2026-04-01'''', 39.98);
INSERT INTO Orders (CustomerID, OrderDate, OrderTotal) VALUES (11, ''''2026-04-08'''', 18.99);
INSERT INTO Orders (CustomerID, OrderDate, OrderTotal) VALUES (12, ''''2026-04-15'''', 49.99);
INSERT INTO Orders (CustomerID, OrderDate, OrderTotal) VALUES (13, ''''2026-05-01'''', 25.98);
INSERT INTO Orders (CustomerID, OrderDate, OrderTotal) VALUES (14, ''''2026-05-09'''', 27.99);
INSERT INTO Orders (CustomerID, OrderDate, OrderTotal) VALUES (15, ''''2026-05-17'''', 89.99);
INSERT INTO Orders (CustomerID, OrderDate, OrderTotal) VALUES (16, ''''2026-06-02'''', 59.99);
INSERT INTO Orders (CustomerID, OrderDate, OrderTotal) VALUES (17, ''''2026-06-08'''', 44.99);
INSERT INTO Orders (CustomerID, OrderDate, OrderTotal) VALUES (18, ''''2026-06-15'''', 79.98);
INSERT INTO Orders (CustomerID, OrderDate, OrderTotal) VALUES (19, ''''2026-06-22'''', 129.99);
INSERT INTO Orders (CustomerID, OrderDate, OrderTotal) VALUES (20, ''''2026-06-28'''', 15.98);

-- Insert 20 order detail records
INSERT INTO OrderDetail (OrderID, ProductID, Quantity) VALUES (1000, 1, 1);
INSERT INTO OrderDetail (OrderID, ProductID, Quantity) VALUES (1001, 2, 1);
INSERT INTO OrderDetail (OrderID, ProductID, Quantity) VALUES (1002, 3, 3);
INSERT INTO OrderDetail (OrderID, ProductID, Quantity) VALUES (1003, 4, 1);
INSERT INTO OrderDetail (OrderID, ProductID, Quantity) VALUES (1004, 5, 2);
INSERT INTO OrderDetail (OrderID, ProductID, Quantity) VALUES (1005, 6, 1);
INSERT INTO OrderDetail (OrderID, ProductID, Quantity) VALUES (1006, 7, 1);
INSERT INTO OrderDetail (OrderID, ProductID, Quantity) VALUES (1007, 8, 2);
INSERT INTO OrderDetail (OrderID, ProductID, Quantity) VALUES (1008, 9, 1);
INSERT INTO OrderDetail (OrderID, ProductID, Quantity) VALUES (1009, 10, 2);
INSERT INTO OrderDetail (OrderID, ProductID, Quantity) VALUES (1010, 11, 1);
INSERT INTO OrderDetail (OrderID, ProductID, Quantity) VALUES (1011, 12, 1);
INSERT INTO OrderDetail (OrderID, ProductID, Quantity) VALUES (1012, 13, 2);
INSERT INTO OrderDetail (OrderID, ProductID, Quantity) VALUES (1013, 14, 1);
INSERT INTO OrderDetail (OrderID, ProductID, Quantity) VALUES (1014, 15, 1);
INSERT INTO OrderDetail (OrderID, ProductID, Quantity) VALUES (1015, 16, 1);
INSERT INTO OrderDetail (OrderID, ProductID, Quantity) VALUES (1016, 17, 1);
INSERT INTO OrderDetail (OrderID, ProductID, Quantity) VALUES (1017, 18, 2);
INSERT INTO OrderDetail (OrderID, ProductID, Quantity) VALUES (1018, 19, 1);
INSERT INTO OrderDetail (OrderID, ProductID, Quantity) VALUES (1019, 20, 2);

-- Portfolio reconstruction: snapshot the supplied seed prices, not recovered historical prices.
UPDATE od SET UnitPrice = p.Price FROM dbo.OrderDetail od JOIN dbo.Product p ON od.ProductID = p.ProductID;
ALTER TABLE dbo.OrderDetail ALTER COLUMN UnitPrice decimal(10,2) NOT NULL;

COMMIT TRANSACTION;'');
    EXEC(N''USE [CS660_Portfolio_Validation];
SELECT DB_NAME() AS VerifiedDatabase;
SELECT ''''Category'''' AS TableName, COUNT_BIG(*) AS [RowCount] FROM dbo.Category
UNION ALL SELECT ''''Supplier'''', COUNT_BIG(*) FROM dbo.Supplier
UNION ALL SELECT ''''Customer'''', COUNT_BIG(*) FROM dbo.Customer
UNION ALL SELECT ''''Product'''', COUNT_BIG(*) FROM dbo.Product
UNION ALL SELECT ''''Orders'''', COUNT_BIG(*) FROM dbo.Orders
UNION ALL SELECT ''''OrderDetail'''', COUNT_BIG(*) FROM dbo.OrderDetail;
SELECT ''''SETUP COMPLETED'''' AS SetupStatus;'');
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
    THROW;
END CATCH;
';
EXEC(@Setup);
BEGIN TRY
 EXEC(@Setup);
 SELECT 'FAIL' AS CollisionTest,'Setup unexpectedly accepted an existing database' AS Detail;
END TRY
BEGIN CATCH
 IF ERROR_NUMBER()=51000 AND ERROR_MESSAGE() LIKE 'Portfolio database already exists.%'
  SELECT 'PASS' AS CollisionTest,'Existing database was rejected by the setup guard' AS Detail;
 ELSE THROW;
END CATCH;
EXEC(N'USE [CS660_Portfolio_Validation];
SELECT CASE WHEN
 (SELECT COUNT_BIG(*) FROM dbo.Category)=20 AND
 (SELECT COUNT_BIG(*) FROM dbo.Supplier)=20 AND
 (SELECT COUNT_BIG(*) FROM dbo.Customer)=20 AND
 (SELECT COUNT_BIG(*) FROM dbo.Product)=20 AND
 (SELECT COUNT_BIG(*) FROM dbo.Orders)=20 AND
 (SELECT COUNT_BIG(*) FROM dbo.OrderDetail)=20
 THEN ''PASS'' ELSE ''FAIL'' END AS CountsAfterCollision;
SELECT @@TRANCOUNT AS OpenTransactions;');