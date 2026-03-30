--use adventure works sales.salesorderheader
SELECT * FROM Sales.SalesOrderHeader

--Rank the top 10 sales orders based on the highest Subtotal amount.
SELECT TOP 10 s.SalesOrderID, s.SubTotal, RANK() OVER (ORDER BY s.SubTotal DESC) rnk
FROM sales.SalesOrderHeader s

--Rank all sales orders for each CustomerID based on the OrderDate, starting with the most recent order.
SELECT s.*, DENSE_RANK() OVER (PARTITION BY CustomerID ORDER BY OrderDate DESC) rnk
FROM Sales.SalesOrderHeader s

--Rank sales orders based on the TaxAmt for each TerritoryID, starting with the highest tax amount.
SELECT s.*, DENSE_RANK() OVER (PARTITION BY TerritoryID ORDER BY TaxAmt DESC) rnk
FROM Sales.SalesOrderHeader s

--Rank the sales orders by Freight within each ShipMethodID, starting with the lowest freight cost.
SELECT s.*, DENSE_RANK() OVER (PARTITION BY ShipMethodID ORDER BY Freight) rnk
FROM Sales.SalesOrderHeader s

--For each year, rank the sales orders by the TotalDue amount, starting with the highest total due.
SELECT s.*, DENSE_RANK() OVER(PARTITION BY YEAR(OrderDate) ORDER BY TotalDue) rnk
FROM Sales.SalesOrderHeader s



