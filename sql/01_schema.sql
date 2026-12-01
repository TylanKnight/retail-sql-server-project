-- Portfolio reconstruction, 2026-11-30, with AI assistance.
-- Original CREATE TABLE script was not recovered. Never modifies RetailStoreDB.
USE master;
GO
IF DB_ID(N'CS660_Portfolio_20261130') IS NOT NULL
    THROW 51000, 'Portfolio database already exists. Stop; do not overwrite it.', 1;
GO
CREATE DATABASE CS660_Portfolio_20261130;
GO
USE CS660_Portfolio_20261130;
GO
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
GO
