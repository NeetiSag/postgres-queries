/* ==============================================================================
   SQL Data Definition Language (DDL)
-------------------------------------------------------------------------------
   This guide covers the essential DDL commands used for defining and managing
   database structures, including creating, modifying, and deleting tables.

   Table of Contents:
     1. CREATE - Creating Tables
     2. ALTER - Modifying Table Structure
     3. DROP - Removing Tables

=================================================================================
*/

/* ============================================================================== 
   CREATE
=============================================================================== */

/* Create a new table called persons 
   with columns: id, person_name, birth_date, and phone */

CREATE TABLE persons(
 id INT NOT NULL,
 person_name VARCHAR(50) NOT NULL,
 birth_date INT,
 phone VARCHAR(14)NOT NULL,
 CONSTRAINT pk_persons PRIMARY KEY(id)
 )
 
 
 
)