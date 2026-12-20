/* ==============================================================================
   Step 1: Create Temporary Table (#Orders)
============================================================================== */
CREATE TEMP TABLE temp_orders AS
SELECT 
	*
FROM sales.orders


SELECT 
    table_schema,
    table_name
FROM information_schema.tables
WHERE table_schema LIKE 'pg_temp%';

/* ==============================================================================
   Step 2: Clean Data in Temporary Table
============================================================================== */
DELETE FROM temp_orders
WHERE OrderStatus = 'Delivered';

/* ==============================================================================
   Step 3: Load Cleaned Data into Permanent Table (Sales.OrdersTest)
============================================================================== */
SELECT
    *
INTO Sales.OrdersTest
FROM temp_orders;