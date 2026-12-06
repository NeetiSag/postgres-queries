/* ============================================================================== 
   MULTIPLE TABLE JOINS (4 Tables)
=============================================================================== */
/* Task: Using SalesDB, Retrieve a list of all orders, along with the related customer, product, 
   and employee details. For each order, display:
   - Order ID
   - Customer's name
   - Product name
   - Sales amount
   - Product price
   - Salesperson's name */

SELECT 
 	o.orderid,
	CONCAT_WS(' ', c.firstname, c.lastname) AS customer_name,
	p.product AS product_name,
	p.price,
	o.sales,
	CONCAT_WS(' ', e.firstname, e.lastname) AS employee_name
FROM sales.orders AS o
LEFT JOIN sales.customers AS c
ON o.customerid = c.customerid
LEFT JOIN sales.products AS p
ON o.productid = p.productid
LEFT JOIN sales.employees AS e
ON o.salespersonid = e.employeeid




 
 