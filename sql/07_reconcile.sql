-- Read-only reconciliation. Preserves all original seed values.
USE [CS660_Portfolio_20261130];
SET NOCOUNT ON;
SELECT o.OrderID, o.OrderTotal AS StoredOrderTotal,
       COUNT(od.OrderDetailID) AS DetailCount,
       SUM(od.Quantity * od.UnitPrice) AS CalculatedLineTotal,
       o.OrderTotal - COALESCE(SUM(od.Quantity * od.UnitPrice),0) AS Difference
FROM dbo.Orders o
LEFT JOIN dbo.OrderDetail od ON od.OrderID=o.OrderID
GROUP BY o.OrderID,o.OrderTotal
HAVING COUNT(od.OrderDetailID)=0
    OR o.OrderTotal <> COALESCE(SUM(od.Quantity * od.UnitPrice),0)
ORDER BY o.OrderID;
SELECT (SELECT SUM(OrderTotal) FROM dbo.Orders) AS AllStoredOrderTotals,
       (SELECT SUM(Quantity * UnitPrice) FROM dbo.OrderDetail) AS AllLineTotals;
