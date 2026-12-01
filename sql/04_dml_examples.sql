-- Original DML examples, isolated from seed. Portfolio revision: rollback by default.
USE CS660_Portfolio_20261130;
GO
BEGIN TRANSACTION;
-- Required DML: update product price by ProductID
UPDATE Product SET Price = 84.99 WHERE ProductID = 1;
GO

-- Required DML: delete an entire order by OrderID

DELETE FROM OrderDetail WHERE OrderID = 1000;
DELETE FROM Orders WHERE OrderID = 1000;

GO

-- Additional DML 1: update inventory quantity after a sale
UPDATE Product SET QuantityOnHand = QuantityOnHand - 2 WHERE ProductID = 18;
GO

-- Additional DML 2: update customer contact information
UPDATE Customer SET PhoneNumber = '916-555-2999' WHERE CustomerID = 5;
GO

-- Additional DML 3: add a new customer
INSERT INTO Customer (FirstName, LastName, Email, PhoneNumber, Address) VALUES ('Jordan', 'Miller', 'jordan.miller@example.com', '916-555-2021', '888 New Customer Road');
GO

-- Additional DML 4: update product reorder level
UPDATE Product SET ReorderLevel = 12 WHERE ProductID = 4;
GO

-- End of DML.sql
ROLLBACK TRANSACTION;
GO

