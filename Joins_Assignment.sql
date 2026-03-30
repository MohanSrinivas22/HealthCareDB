--use adventure works:
--Retrieve the count of orders placed by each customer, but only include customers with more than 5 orders.
--(Sales.SalesOrderHeader)
SELECT * FROM Sales.SalesOrderDetail;

SELECT s.CustomerID, COUNT(s.SalesOrderID) AS order_count
FROM Sales.SalesOrderHeader s
GROUP BY s.CustomerID
HAVING COUNT(s.SalesOrderID) > 5

--Find the average order quantity for each product, but only include products with an average order quantity greater than 10.
--(Sales.SalesOrderDetail)
SELECT s.ProductID, AVG(s.OrderQty) AS avg_order_quantity
FROM Sales.SalesOrderDetail s
GROUP BY s.ProductID
HAVING AVG(s.OrderQty) < 10
order by avg_order_quantity desc

--Calculate the total sales amount for each product category, but only include categories with a total sales amount greater than $100,000.
--(Sales.SalesOrderDetail, Production.Product, Production.ProductSubcategory, Production.ProductCategory)
--Retrieve the maximum list price for each product subcategory, but only include subcategories with a maximum list price greater than $500.
--(Production.Product, Production.ProductSubcategory)
--Find the minimum order date for each customer, but only include customers who have placed an order before January 1, 2023.
--(Sales.SalesOrderHeader)
--Calculate the average unit price for each product color, but only include colors with an average unit price greater than $50.
--(Sales.SalesOrderDetail, Production.Product)
--Retrieve the count of employees in each department, but only include departments with more than 10 employees.
--(HumanResources.EmployeeDepartmentHistory, HumanResources.Department)
--Find the maximum discount percentage for each product model, but only include models with a maximum discount percentage greater than 20%.
--(Sales.SpecialOfferProduct, Production.Product, Production.ProductModel)
--Calculate the total revenue for each sales region, but only include regions with a total revenue greater than $1,000,000.
--(Sales.SalesOrderHeader, Sales.SalesTerritory)
--Retrieve the average days to deliver orders for each ship method, but only include ship methods with an average delivery time less than 5 days.
--(Sales.SalesOrderHeader, Purchasing.ShipMethod)
--Find the minimum list price for each product size, but only include sizes with a minimum list price less than $100.
--(Production.Product)
--Calculate the total sales amount for each year, but only include years where the total sales amount is greater than $1,000,000.
--(Sales.SalesOrderHeader)
--Retrieve the count of products in each product subcategory, but only include subcategories with more than 20 products.
--(Production.Product, Production.ProductSubcategory)
--Find the average standard cost for each product category, but only include categories with an average standard cost greater than $100.
--(Production.Product, Production.ProductSubcategory, Production.ProductCategory)
--Calculate the total quantity sold for each product color, but only include colors with a total quantity sold greater than 100.
--(Sales.SalesOrderDetail, Production.Product)
--Retrieve the maximum weight for each product subcategory, but only include subcategories with a maximum weight less than 50 pounds.
--(Production.Product, Production.ProductSubcategory)
--Find the minimum standard cost for each product model, but only include models with a minimum standard cost less than $50.
--(Production.Product, Production.ProductModel)
--Calculate the total sales amount for each customer city, but only include cities with a total sales amount greater than $50,000.
--(Sales.SalesOrderHeader, Person.Address, Person.BusinessEntityAddress)
--Retrieve the count of orders placed in each month, but only include months with more than 100 orders.
--(Sales.SalesOrderHeader)
--Find the average list price for each product category, but only include categories with an average list price greater than $500.
--(Production.Product, Production.ProductSubcategory, Production.ProductCategory)

