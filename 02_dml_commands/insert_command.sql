/* ============================================================================== 
   INSERT
=============================================================================== */
/* #1 Method: Manual INSERT using VALUES */
-- Insert new records into the customers table

INSERT INTO customers(id,first_name,country,score)
VALUES
	(6,'MAX','USA',NULL),
	(7,'MIKE',NULL,100)

-- Insert a new record without specifying column names (not recommended)
INSERT INTO customers 
VALUES 
    (8, 'Andreas', 'Germany', NULL)
    
-- Insert a record with only id and first_name (other columns will be NULL or default values)
INSERT INTO customers (id, first_name)
VALUES 
    (9, 'Sahra')

/* Create a new table called persons 
   with columns: id, person_name, birth_date, and phone */
   

 CREATE TABLE persons (
    id INT NOT NULL,
    person_name VARCHAR(50) NOT NULL,
    birth_date DATE,
    phone VARCHAR(15) NOT NULL,
    CONSTRAINT pk_persons PRIMARY KEY (id)
)

/* #2 Method: INSERT DATA USING SELECT - Moving Data From One Table to Another */
-- Copy data from the 'customers' table into 'persons'

INSERT INTO persons(id,person_name,birth_date,phone)
SELECT 
	id,
	first_name,
	NULL,
	'UNKNOWN'
FROM customers

/* verify data s inserte into persons table */

SELECT * from persons
