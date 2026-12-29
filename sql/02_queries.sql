-- Runs unchanged in Hive (beeline) and Spark SQL.

-- 1. Top five states by number of sales records
--    (the column alias is from the original submission; see README)
SELECT State, COUNT(Customer) AS NumCustomers
FROM weblogs_1
GROUP BY State
ORDER BY NumCustomers DESC
LIMIT 5;

-- 2. Top ten zip codes by total sales
SELECT Zipcode, SUM(Sales) AS TotalSales
FROM weblogs_1
GROUP BY Zipcode
ORDER BY TotalSales DESC
LIMIT 10;
