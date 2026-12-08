USE northwind;

-- (Template made by AI)
-- ==========================================
-- WORKBOOK 7 - AGGREGATES AND GROUPING
-- Author: Walen Calderon
-- ==========================================


-- 01. How many suppliers are there?
-- Use a query!
SELECT COUNT(SupplierID) AS TotalSuppliers FROM suppliers;



-- 02. What is the sum of all the
-- employees' salaries?
SELECT SUM(Salary) AS TotalSumOfSalarys FROM employees;


-- 03. What is the price of the cheapest item
-- that Northwind sells?
SELECT MIN(UnitPrice) AS MinPriceOfItem FROM products;


-- 04. What is the average price of items
-- that Northwind sells?
SELECT AVG(UnitPrice) AS AveragagePriceOfItem FROM products;


-- 05. What is the price of the most expensive
-- item that Northwind sells?
SELECT MAX(UnitPrice) AS MaxPriceOfItem FROM products;


-- 06. What is the supplier ID of each supplier
-- and the number of items they supply?
-- Use only the Products table.
SELECT SupplierID, COUNT(SupplierID) AS ItemsSupplied FROM products GROUP BY SupplierID;


-- 07. What is the category ID of each category
-- and the average price of items in that category?
-- Use only the Products table.
SELECT CategoryID, AVG(UnitPrice) AS ItemsSupplied FROM products GROUP BY CategoryID;



-- 08. For suppliers that provide at least 5 items,
-- list the supplier ID and the number of items
-- they supply.
-- Use only the Products table.

SELECT SupplierID, COUNT(SupplierID) AS ItemsSupplied FROM products GROUP BY SupplierID HAVING COUNT(SupplierID) >=5 ;

-- 09. List the product ID, product name,
-- and inventory value (unit price * units on hand).
-- Order by inventory value descending.
-- If values are equal, order by product name ascending.

SELECT ProductID, ProductName, UnitPrice * UnitsInStock AS InventoryValue FROM products


