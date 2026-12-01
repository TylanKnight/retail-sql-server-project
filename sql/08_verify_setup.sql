-- Read-only check following the setup's results-label error.
SET NOCOUNT ON;
IF DB_ID(N'CS660_Portfolio_20261130') IS NULL
BEGIN
    SELECT 'Portfolio database does not exist; stop and report this result.' AS VerificationStatus;
END
ELSE
BEGIN
    EXEC(N'USE [CS660_Portfolio_20261130];
SELECT DB_NAME() AS VerifiedDatabase;
SELECT name AS ExistingTable FROM sys.tables ORDER BY name;
SELECT ''Category'' AS TableName, COUNT_BIG(*) AS [RowCount] FROM dbo.Category
UNION ALL SELECT ''Supplier'', COUNT_BIG(*) FROM dbo.Supplier
UNION ALL SELECT ''Customer'', COUNT_BIG(*) FROM dbo.Customer
UNION ALL SELECT ''Product'', COUNT_BIG(*) FROM dbo.Product
UNION ALL SELECT ''Orders'', COUNT_BIG(*) FROM dbo.Orders
UNION ALL SELECT ''OrderDetail'', COUNT_BIG(*) FROM dbo.OrderDetail;
SELECT COUNT_BIG(*) AS MissingLinePrices FROM dbo.OrderDetail WHERE UnitPrice IS NULL;
SELECT ''READ-ONLY CHECK COMPLETED'' AS VerificationStatus;');
END;