-- Create a Heap Table as a copy of Sales.Customers 
SELECT *
INTO sales.DBCustomers
FROM sales.customers

-- Test Query: Select Data and Check the Execution Plan
SELECT *
FROM Sales.DBCustomers
WHERE CustomerID = 1

-- Create a Clustered Index on Sales.DBCustomers using CustomerID
--STEP1 
CREATE INDEX idx_DBCustomers_CustomerID
ON sales.DBCustomers(customerid)

--STEP2
CLUSTER sales.DBCustomers USING idx_DBCustomers_CustomerID

-- Drop the Clustered Index 
DROP INDEX IF EXISTS sales.idx_DBCustomers_CustomerID 