/* ============================================================================== 
   SET FILTERING - IN
=============================================================================== */

-- Retrieve all customers from either Germany or the USA.

SELECT *
FROM customers
WHERE country ='Germany' OR country = 'USA'

-- Retrieve all customers from either Germany or the USA or the UK
SELECT * 
FROM customers
WHERE country ='USA' 
	or country = 'Germany'
	or country = 'UK'

-- Retrieve all customers from either Germany or the USA (MOST EFFICIENT WAY)

SELECT *
FROM  customers
WHERE country IN ('USA','Germany')

-- Retrieve all customers NOT from either Germany or the USA

SELECT *
FROM  customers
WHERE country  NOT IN ('USA','Germany')
