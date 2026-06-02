--  YOU ARE WELCOME TO SQL CLASS---
-- INTRODUCTION TO STRUCTURAL QUERY LANGUAGE
-- OBJECTIVE OF THE COURSE
-- 1. TO UNDERSTAND A RELATIONAL DATABASE
-- 2. TO UNDERSTAND SQL


-- 3. TO UNDERSTAND WHAT YOU CAN DO TO A TRELATIONAL DATABASER USING SQL

-- A ROB IS A COLLECTION OF DATA STORED IN TABLES.ATABLE CONTAIN COLUMNS AND ROWS.
-- TABLE NAMES MUST BE UNIQUE WITHIN A DATABASE . TABLE NAME MUST STARTS WITH A LETTER WHILE
-- other character can be combinations of letters, characters and numbers
-- the rows of a table does not have a name and their position is not fixed in the table

-- SQL is the most popular relational database language .its full meaning is STRUCTURAL LANGUAGE. it 
-- IT WAS DEVOLOPED BY IBM TEAM IN 1974

/*-- SQL CONSISTS OF SIX BASIC STATEMENT(CREATE, SELECT , INSERT , UPDATE, DROP, DELETE).
THEY CAN GROUPED INTO THREE CATEGORIES
-- DEFINATION  STATEMENT-----(CREATE, DROP). CREATE IS USED TO DEFINE NEW TABLE , DATABASE , VIEWS , INDICES,
DROP STATEMENT REMOVES THIS COMPONENTS WHEN THEY ARE LONGER NEEDED
-- MAINTANANCE STATEMENT ---(INSERT, UPDATE, ALTER , DELETE) INSERT CREATE NEW SINGLE OR MULTIPLE ROWS IN 
UPDATE MODIFY THE VALUES IN A ROW , DELETE REMOVES A ROW FROM THE TABLE
--  QUERY STATEMENT----(SELECT). IT IS USED TO FORMULATE ALL THE QUERIES.
TO ASK QUESTIONS THAT ALL THE ANSWEERS ARE IN THE TABLE OF A DATABASE*/

-- A SQL STATEMENT CONTAINS A COLLECTION OF CLAUSES , KEYWORDS , AND PARAMETERS THAT FORMS A PARTICULAR FUNCTION
-- E.G SELECT column_name
    # FROM table_name
    #  WHERE column comparison;

-- CLAUSES
-- VARIOUS CLAUSES IN SQL ARE NAMED AFTER THEIR INITIAL WORDS . EACH CLAUSE SHOULD BE WRITTEN ON A SINGLE letter
-- EXAMPLE OF CLAUSES ARE SELECT, FROM, WHERE, GROUP BY, ORDER BY. ETC


-- Keyword
-- this are reserved words that are used for special purposes. they they are not to be used as column names or
-- table names
-- they can be written in lowercase, uppercase or mixed case--

-- parameters
-- these are variable  parts of a SQL statements.they are the table names, column names

-- constraints
-- Constraints in SQL  are used to define  rules for data stored in a table . they help maintain accuracy , integrity and reliability
-- rules and the action performed on that specific piece of data , then it will not complete successfully.
-- Constraints may be specified at either column or table level. --
-- 7 major constraints are
-- NOT NULL : stop blank or null values being enterd into a certain column of an SQL table,
-- UNIQUE : The Unique constraints prevents the same value from being entered twice into  a specified column
-- PRIMARY KEY: A primary of a database table serves as a unique identifier for each now.
-- It must have distinct values and can not be null , combining the NOT NULL and UNIQUE constraints--
-- FOREIGN KEY: A foreign key is a type of field in our table that links it to another
-- by refrencing the primary key of the other 
-- THis allows for each row in both tables to be identified uniquely through this link between them.
-- CHECK : the CHECK constraint is one of the types of constraints in SQL 
-- that can be used to make sure that data  meets certain reqirement before it is inserted into a table
-- DEFAULT : when you use the default constraints with a SQL column, it will automatically 
-- insert the specified  default value when no other value is provided
-- This means that if someone tries to add data without specifying any values for this particular column, then the DEFAULT value when 
-- It helps ensure column have some value  in them and can help prevent unexpected empty fields from appearing
-- CREATE INDEX:IN SQL , the Create INDEX  constraints is used to make it easier for a database system to 
-- This works like an index in a book where each page has its number or heading and you can find information
 
-- DATA TYPE
-- DATA TYPE define the type of value a column can hold , such as numbers , text, or dates
-- It ensures that data is stored efficiently and accurately
-- why you need to choose the right data type
-- Data integrity : Prevents invalid data from being entered into the database(e.g storing text in a num
-- Efficient Storage: Reduces storage costs by allocating only the necessary space for data.
-- Query Performance: Improves query performance byu enabling  faster indexing and each operations
-- Application Compatibility: Ensures smooth interaction between the dtabase and application by enforcing consistency in data handling 
-- float, int, chare, varchar(non_unicode with max length of 8000), tinyint, bignit,date, time, datetime,
-- binary, biot,image,boolean,geometry, xml.
-- DEFINING DATABASE AND TABLES
-- WE DEFINE DATABASE AND TABLE USING THE CREATE STATEMENT
-- To create a new database or data warehouse


CREATE DATABASE school_db;
-- -- the above line of code is used to create a database

-- -- to activate the database so that we can make use of it
USE school_db;

-- -- -- to create a table student
CREATE TABLE student(
   student_id  INT PRIMARY KEY AUTO_INCREMENT,
   first_name VARCHAR(50) NOT NULL,
   last_name VARCHAR(50) NOT NULL,
   date_of_birth DATE NOT NULL,
   age INT NOT NULL CHECK (Age>=15 and Age<=21),
   gender VARCHAR(10)  NOT NULL,
   email VARCHAR(30) NOT NULL UNIQUE,
   phone_number INT NOT NULL UNIQUE
);

-- CREATE TABLE staff(
--      staff_id INT PRIMARY KEY AUTO_INCREMENT,
--      student_id INT,
--      first_name VARCHAR(50) NOT NULL,
--      last_nme VARCHAR (50) NOT NULL,
--      job_title VARCHAR(50) NOT NULL,
--      hire_date DATE NOT NULL,
--      exit_date DATE NOT NULL,
--      education_level VARCHAR(30) NOT NULL,
--      displine VARCHAR(50),
--      salary DECIMAL(10, 2) NOT NULL,
--      FOREIGN KEY (student_id) REFERENCES student(student_id)
--      
-- )

-- CREATE TABLE subject(
--    subject_id INT PRIMARY KEY AUTO_INCREMENT,
--    subject_name VARCHAR(50) NOT NULL UNIQUE,
--    subject_code VARCHAR(20),
--    student_id INT NOT NULL,
--    staff_id INT NOT NULL,
--    FOREIGN KEY (student_id) REFERENCES student(student_id)
--    
-- )   

-- CREATE TABLE performance(
--       student_id INT NOT NULL,
--       score INT CHECK (score BETWEEN 0 and 100),
--       grade CHAR(2) NOT NULL,
--       FOREIGN KEY (student_id) REFERENCES student(student_id)
--       
-- )

-- CREATE TABLE student_payment(
--          payment_id INT PRIMARY KEY AUTO_INCREMENT,
--          student_id INT NOT NULL,
--          amount_paid DECIMAL(10,2) NOT NULL DEFAULT 0,
--          date_paid DATE NOT NULL,
--          amount_expected DECIMAL (10,2) NOT NULL,
--          FOREIGN KEY (student_id) REFERENCES student(student_id)
-- )

-- INSERT INTO student (first_name, last_name, date_of_birth, age, gender, email, phone_number) VALUES
-- ('John', 'Doe', '2005-04-15', 18, 'Male', 'john.doe@example.com', 1234567890),
-- ('Emma', 'Smith', '2006-07-22', 17, 'Female', 'emma.smith@example.com', 1234567891),
-- ('Michael', 'Brown', '2004-02-10', 19, 'Male', 'michael.brown@example.com', 1234567892),
-- ('Sophia', 'Johnson', '2007-12-05', 16, 'Female', 'sophia.johnson@example.com', 1234567893),
-- ('David', 'Wilson', '2005-09-30', 18, 'Male', 'david.wilson@example.com', 1234567894);

-- INSERT INTO staff (first_name, last_nme, job_title, hire_date, exit_date, education_level, displine, salary) VALUES
-- ('Alice', 'Williams', 'Math Teacher', '2015-08-15', '2025-10-10', 'Bsc.', 'Sciences', 55000.00),
-- ('Robert', 'Jones', 'Science Teacher', '2018-06-12', '2021-10-10', 'Bsc.', 'HR', 60000.00),
-- ('Maria', 'Davis', 'English Teacher', '2016-04-20', '2025-12-10', 'Bsc.', 'Sales', 52000.00),
-- ('James', 'Miller', 'History Teacher', '2017-09-10', '2026-03-04', 'Bsc.', 'Sales', 53000.00),
-- ('Emily', 'Anderson', 'PE Teacher', '2019-01-05', '2026-03-04', 'Bsc.', 'HR', 48000.00);

-- INSERT INTO subject (subject_name, subject_code, student_id, staff_id) VALUES
-- ('Mathematics', 'MTH101', 1, 1),
-- ('Science', 'SCI101', 2, 2),
-- ('English', 'GNS111', 3, 3),
-- ('History', 'HIS201', 4,4),
-- ('Physical education', 'PHE22', 5,5);

-- INSERT INTO performance (student_id, score, grade) VALUES
-- (1, 85, 'B'),
-- (2, 92, 'A'),
-- (3, 78, 'C'),
-- (4, 88, 'B'),
-- (5, 95, 'A');

-- INSERT INTO student_payment (student_id, amount_paid, date_paid, amount_expected) VALUES
-- (1, 500.00, '2024-01-15', 1000.00),
-- (2, 750.00, '2024-02-10', 1000.00),
-- (3, 300.00, '2024-03-05', 1000.00),
-- (4, 1000.00, '2024-04-01', 1000.00),
-- (5, 800.00, '2024-05-20', 1000.00);

-- USING THE ALTER STATEMENT
/*
ThE SQL ALTER TABLE TABLE statements is a powerful tool that allows you
to modify the struture of an existing table in a database.
whether you're adding new columns , modifying existing ones,
deleting columns or renaming them, the ATER TABLE statement
enables you to make changes without losing the data stored in the table
*/
USE school_db;
-- some of the use cases of the alter statement
-- ADD CLAUSE: TO add  a new column into an existing table
-- -- here is the syntax
-- ALTER TABLE table_name ADD column_name datatype;
-- -- example
-- ALTER TABLE student
-- ADD Level  VARCHAR(10) NOT NULL;

-- -- to add a single column to a table
-- ALTER TABLE performance
-- ADD Remarks VARCHAR(30) NOT NULL;

-- -- to add multiple column to a table
-- ALTER TABLE staff
-- ADD staff_level INT NOT NULL,
-- ADD staff_LEVEL_title VARCHAR(50) NOT NULL;

ALTER TABLE staff_table 
ADD staff_level_title VARCHAR(50) NOT NULL;

/* Modify column clause: is used to modify the data definition 
of an existing column, such as changing its data type or size*/

-- here is the syntax
-- ALTER TABLE table_name MODIFY COLUMN column_name datatype;
-- -- example
-- ALTER TABLE Student
-- MODIFY COLUMN First_name VARCHAR(100),
-- MODIFY COLUMN Last_name VARCHAR(100);

-- ALTER TABLE staff MODIFY COLUMN staff_level VARCHAR(50);

/* DROP COLUMN CLAUSE: To delete an existing column from the table.
DROP COLUMN will permanently remove the column and it's data,
therefore , becareful when using it*/

-- -- Here is the syntax
-- ALTER TABLE staff DROP COLUMN staff_LEVEL_title;

/* RENAME COLUMN Clause: THis is used to rename an existing 
column . This means that you are changing the name of the
column without a loss to the existing data type and content*/
-- -- here is the syntax
-- ALTER TABLE table_name RENAME COLUMN old_name to new_name;
-- -- example

-- ALTER TABLE performance
-- RENAME COLUMN student_id TO STUDENT_ID;

-- RENAME TO CLAUSE- This is used to rename the table itself
-- -- here is the syntax
-- ALTER TABLE table_name RENAME TO new_table_name;
-- -- example
-- ALTER TABLE staff RENAME TO staff_table;


/* ADD CONSTRAINT CLAUSE: THIS is used to add any constraint 
to a column , such as if a table has no primary key before 
we can use ADD CONSTRAINT clause to add a primary key constraint
 to a column*/
 
 -- -- here is the syntax
 -- ALTER TABLE table_name ADD CONSTRAINT column_name CONSTRAINT (column_name);
 -- -- example
 -- ALTER TABLE subject
--  ADD CONSTRAINT student_id UNIQUE (student_id),
--  ADD CONSTRAINT subject_id UNIQUE (subject_id);

-- -- CHECK, PRIMARY KEY , UNIQUE, FOREIGN KEY are the supportd constraints
-- ALTER TABLE subject ADD CONSTRAINT student_id PRIMARY KEY (student_id);

-- -- example
-- ALTER TABLE subject
-- ADD CONSTRAINT staff_id
-- FOREIGN KEY (staff_id) REFERENCES staff_table(staff_id);

-- -- -- to add a constraint check on a column

-- ALTER TABLE student
-- ADD CONSTRAINT phone_number CHECK (phone_number>11);

-- ALTER CLAUSE : this alters the column directly
-- ALTER TABLE student_payment ALTER amount_expected SET DEFAULT 100;

-- ALTER TABLE Student_payment ALTER amount_expected DROP DEFAULT





-- -- UPDATE STATEMENT
-- -- THE UPDATE statement allows to make changes to the information in a row.
-- -- that is UPDATE statement is used to modify existing records in a table
-- -- it also uses the WHERE clause and the SET statement
-- -- SET STATEMENT is used to set new values to the particular column and the 
-- -- WHERE Clause is used to select the rows for which the columns are neded to be updated 
-- -- to update a single cell in a row record

-- USE school_db;
-- -- updating single column

-- UPDATE student SET Date_of_birth="2006-02-21" WHERE student_id=1;
-- UPDATE staff_table SET exit_date="2023-04-03" WHERE staff_id=2;

-- -- updating record for multiple column
-- UPDATE staff_table SET first_name="Oluchi", last_nme="Amarachi", job_title="Analyst",
-- hire_date="1996-2-12", salary= 2000, staff_level=4 WHERE staff_id=5;

-- UPDATE staff_table SET salary=52000, staff_level=12, staff_level_title="Director of Works"
-- WHERE staff_id=5;

UPDATE staff_table SET staff_level=5, staff_level_title="Chief Secretary" WHERE staff_id=1;


UPDATE staff_table SET staff_level=2, staff_level_title="Clerical Staff" WHERE staff_id=3;
UPDATE staff_table SET staff_level=7, staff_level_title="Junior Staff" WHERE staff_id=4;
UPDATE staff_table SET staff_level=1, staff_level_title="Senior Staff" WHERE staff_id=5;

-- omitting WHERE CLAUSE IN UPDATE Statement
-- if you omit the WHERE CLAUSE FROM THE update query then all of the rows in the specified column will

-- -- CLASS 3
-- -- DATABASE DESCRIPTION STATEMENTS
SHOW databases;
-- This shows all the database available in the server

-- USE school_db;
-- -- THis activate the database to be used within the server
SELECT database();
-- -- This is the print the name of  current database 
SHOW TABLES;
-- This print all the tables currently available in the database
SHOW CREATE TABLE student;
-- -- This shows all the SQL queries that were used to create the table 
-- -- SELECT STATEMENT is used for executing sql queries
-- SELECT now();
-- -- This shows the current system time


--- -- CLASS 3
-- USING THE SELECT statement
-- selecting all the rows and column of a table using the select FROM clause
-- general syntax
-- SELECT * FROM table_name
-- the asterik(*) means ""all""
-- USE sakila;
-- one can equally write SELECT * FROM sakila.actor;
-- this is calling both the database and the table name
-- SHOW TABLES;
-- SELECT * FROM actor;
-- SELECT * FROM sakila.actor;
-- This select all the rows and column in a Actor table
-- SHOW CREATE TABLE actor;
-- SELECTING SPECIFIC COLUMNS FROM A TABLE
-- HERE IS THE GENERAL SYNTAX
-- SELECT column_name FROM table_name;
-- example
-- selecting  multiple columns
-- SELECT first_name,last_name 
-- FROM actor;

-- -- filter with comparison operator
 SELECT * FROM payment;
-- -- to select all free movies
-- SELECT * FROM payment WHERE amount=0.00;
-- -- how many free movies do we have?
-- SELECT count(payment_id) FROM payment WHERE amount=0.00;
-- -- what is the total payment amount realised?
-- SELECT SUM(amount) FROM payment;
-- -- display the record of all the transactions performed by customer_id 1
-- SELECT * FROM payment WHERE customer_id =1;
-- -- how many transaction was performed by customer_id=1?
--  SELECT count(payment_id) FROM payment WHERE customer_id=1;
-- SELECT count(*) FROM payment WHERE customer_id=1;
-- -- HOW MUCH HAS the customer_id=1 spent?

 SELECT SUM(amount) FROM payment WHERE customer_id=1;

-- SELECT distinct(customer_id), amount FROM payment WHERE amount=0.99;
-- SELECT customer_id , amount FROM payment WHERE amount=0.99;
-- -- how many unique customer paid 0.99?
-- SELECT count(distinct(customer_id)) AS "Number of customers"
-- FROM payment WHERE amount=0.99;
-- -- total number of customers in the table
-- SELECT count(distinct(customer_id)) AS "Total customer", sum(amount) AS "Total Amount"
-- FROM payment WHERE amount=0.99;
-- -- total number of customers in the table
-- SELECT count(distinct(customer_id)) AS "Total customers" FROM payment;
-- -- Total amount realised (Revenue ) from film rentage
-- SELECT SUM(amount) AS "Revenue" FROM payment;

-- SELECT customer_id AS "customer" , amount FROM payment WHERE amount>4.99;
-- -- customers record with amount greater than or equal to 4.99
-- SELECT distinct(customer_id) AS "Customer" , amount FROM payment WHERE  amount>=4.99;
-- -- customers record with amount less than 4.99
-- SELECT customer_id AS "Customer", amount FROM payment WHERE amount<4.99;
-- -- SELECT customer_id AS "Customer" , amount FROM  payment WHERE amount<4.99;
-- SELECT customer_id AS "Customer", amount FROM payment WHERE amount<=4.99;
-- -- SELECT customer_id AS "Customer" , amount FROM  payment WHERE amount<=4.99;
-- -- customers records who does not pay 4.99 , <> or !=
--  SELECT customer_id AS "Customer" ,  amount FROM payment WHERE amount!=4.99;
--  SELECT * FROM payment WHERE amount!=0;
--  SELECT customer_id AS "Customer", amount FROM payment WHERE amount!=0.99;

-- -- -- class 4

-- -- -- Filter with logical operators
-- -- -- Filter with logical operators
-- -- -- the AND operator is used to combine two comparism operators to create a compound comparison.
-- -- -- Both comparison must evaluate to TRUE before the compound comparism can be true
-- SELECT * FROM payment;
-- -- Customers that made a rental payment of greater than or equal to 4.99 but not greater than 6.99
-- SELECT customer_id AS "Customer", amount FROM payment WHERE amount<=4.99 AND amount<=6.99;
-- -- how many are they?
-- SELECT count(customer_id) AS "Customer who paid between 4.99 AND 6.99"
-- FROM payment WHERE amount>=4.99 AND amount<=6.99;

-- SELECT count(distinct(customer_id)) AS "Customer who paid between 4.99 and 6.99"
-- FROM payment WHERE amount>=4.99 AND amount<=6.99;
USE sakila;

-- SELECT customer_id AS "Customer", amount 
-- FROM payment 
-- WHERE amount<=4.99 AND amount<=6.99 
-- ORDER BY amount DESC;

-- SELECT customer_id AS "Customer", amount 
-- FROM payment 
-- WHERE amount<=4.99AND amount<=6.99 
-- ORDER BY amount ASC;

-- SELECT customer_id AS "Customer", amount,rental_id 
-- FROM payment 
-- WHERE amount<=4.99AND amount<=6.99 
-- ORDER BY amount ASC;

-- SELECT customer_id AS "Customer", amount , rental_id
-- FROM payment 
-- WHERE amount<=4.99AND amount<=6.99 
-- ORDER BY amount DESC;

 USE sakila;
 -- SELECT customer_id AS "Customer", rental_id , amount FROM payment WHERE amount>=6;
 SELECT * FROM customer;
 SELECT  * FROM customer ORDER BY  first_name ASC;
 SELECT * FROM customer ORDER BY first_name DESC;
 SELECT * FROM  customer  ORDER BY first_name, last_name DESC;
 
--   SELECT * FROM  customer  ORDER BY first_name, last_name DESC;
 -- SELECT * FROM customer ORDER BY address_id ASC, first_name DESC ; --it orders by the address_id
 SELECT first_name, last_name , email, address_id FROM customer;
 SELECT concat(first_name, ", ", last_name) AS "fullname", email, address_id FROM customer;
 
 SELECT (customer_id) AS "Customer", amount  FROM payment
 WHERE amount> 4.99 AND amount<=6.99 ORDER BY customer_id DESC;
 
 SELECT sum(amount) AS "Total Amount" FROM payment;
SELECT sum(amount) AS "Total Amount" FROM payment Group by customer_id;
  
  SELECT * FROM film;
  SELECT * FROM film WHERE rental_rate=4.99 AND rating="PG";
  SELECT * FROM film WHERE rental_rate=4.99 OR rating="PG";
  SELECT * FROM film WHERE replacement_cost<10 AND rental_duration>=5;
  SELECT * FROM film WHERE rental_rate=4.99 AND (rating ="PG" OR release_year=2006);
  
  SELECT distinct(rating) FROM film;
  SELECT * FROM film WHERE NOT rating="PG";
   SELECT distinct(count( * )) AS distinct_Count FROM film WHERE NOT rating="PG";
  SELECT * FROM film WHERE NOT rating="PG" AND NOT rating="PG-13";
  
  -- FILTER with LIKE and a wildcard
  -- LIKE is Used to find values that match a pattern.
  -- the patterns are entered in quote
  -- the % PERCENT SYMBOL is used to represent many
  -- unknown characters while the under_score _ is used to represent single unknown
  -- character
  
  SELECT * FROM film WHERE NOT rating LIKE "PG";
  SELECT * FROM film WHERE NOT rating LIKE "PG" AND NOT rating LIKE "PG -13";
  -- WILDCARDS
  SELECT * FROM film  WHERE NOT rating LIKE "PG%";  
  SELECT * FROM film WHERE title LIKE "AC%"; -- startswith
  SELECT * FROM film WHERE title LIKE "%CE"; -- Endswith
  SELECT * FROM film WHERE title LIKE "A%" AND title LIKE "%A"; -- Startswith and endswith
  
  -- Contains
  SELECT * FROM film WHERE title LIKE "%Z%"; -- COntains
  USE sakila;
  SELECT * FROM customer;
  SELECT * FROM customer WHERE first_name LIKE "%Y";
  -- PLACEHOLDERS
  SELECT * FROM customer WHERE first_name LIKE "_A_Y"; #placeholder
  SELECT * FROM customer WHERE first_name LIKE "A____Y";
  SELECT * FROM film WHERE rental_rate LIKE 4.99 AND rating LIKE "PG%";
  SELECT * FROM film WHERE title LIKE "A%N" ; -- startwith ENDSWith
  
 -- CLass 5
 -- Filtering with BETWEEN OPERATOR
 -- the between operator compares each column values with a range of values\
 SELECT * FROM payment;
 -- To select payments between 2.99 and 6.99 inclusive payment>=2.99 AND payment <=6.99
 SELECT customer_id, amount FROM payment WHERE amount BETWEEN 2.99 AND 6.99 ORDER BY (customer_id) DESC;
 
  SELECT customer_id, amount FROM payment WHERE amount>= 2.99 AND amount<=6.99 ORDER BY (customer_id) DESC;
  
  -- To select all transactions between feb 14 and feb 15 2006
  SELECT * FROM customer WHERE create_date BETWEEN "2006-02-14" AND "2006-02-15" ORDER BY first_name;
  
  SELECT * FROM customer WHERE (address_id BETWEEN 100 AND 200) OR (customer_id<300) ORDER BY first_name;
  -- how many customers do we have between feb 14 and 15
  
  SELECT * FROM customer WHERE (address_id BETWEEN 100 AND 200) AND (customer_id<300) ORDER BY address_id;
  
USE sakila;
-- filter with IN , NOT  IN  and BETWEEn operators
-- the IN operrator compares each column values with a list of values

SELECT * FROM film;
-- to view all groups or categories in the rating column
SELECT DISTINCT(rating) FROM film;

SELECT * FROM film WHERE rating IN ("PG" ,"G", "PG-13");

SELECT * FROM film WHERE rating IN ("PG" ,"G", "PG-13") AND rental_rate<=4;

SELECT * FROM film WHERE rental_duration IN("3" , "4");

--  the NOT IN operator filters out values of a column not in a list

SELECT * FROM film WHERE rating NOT IN ("PG" , "G", "PG-13");
SELECT title, description, rental_rate, length, rating  FROM film WHERE length BETWEEN 50 AND 100;
-- SELECT distinct(rating) FROM film;
SELECT title, description, rental_rate, length, rating  FROM film
WHERE length BETWEEN 50 AND 100 AND rating  IN ("PG" , "G", "PG-13");

-- FIlter with NULL , NOT NULL and LIMIT
-- IS NULL operator allows to select all rows of a column that contain null values

-- to count the number of missing rows in the rental_rate column 
SELECT count(rental_rate) FROM film WHERE rental_rate IS NULL;
SELECT count(rental_rate) FROM film WHERE rental_rate IS NOT NULL;
SELECT distinct(count(*))  rental_rate FROM film;
SELECT * FROM film WHERE original_language_id IS NULL;

-- IS NOT NULL operator select all rows which does not contain null while excluding rows with nulls.
SELECT * FROM film WHERE rental_rate IS NOT NULL;
-- limit allows to select a limited number of rows
SELECT * FROM payment LIMIT 10;
SELECT * FROM payment ORDER BY amount LIMIT 10; #botom 10 payment
SELECT * FROM payment ORDER BY amount  DESC LIMIT 10;  # top 10 payment

-- using subquery
SELECT title, description, rental_rate, length, rating  FROM film
WHERE length BETWEEN 50 AND 100 AND rating  IN ("PG" , "G", "PG-13");

SELECT avg(rental_rate), avg(length), rating
FROM (SELECT title, description, rental_rate, length, rating  FROM film
WHERE length BETWEEN 50 AND 100 AND rating  IN ("PG" , "G", "PG-13")) AS 
SUBQUERY GROUP BY rating;

SELECT round(avg(rental_rate), 2), round(avg(length),2) ,rating
FROM (SELECT title, description, rental_rate, length, rating  FROM film
WHERE length BETWEEN 50 AND 100 AND rating  IN ("PG" , "G", "PG-13")) AS 
SUBQUERY GROUP BY rating;

SELECT distinct(customer_id), SUM(amount) AS "Total Amount" FROM payment 
GROUP BY customer_id;

SELECT * FROM 
(SELECT customer_id, SUM(amount) AS "Total amount" FROM payment GROUP BY customer_id)
AS SUBQUERY WHERE customer_id BETWEEN 1 AND 5;


SELECT count(distinct(customer_id)) FROM
(SELECT payment_id, customer_id, amount FROM payment) AS SUBQUERY WHERE amount=0;

SELECT distinct(customer_id ), amount FROM payment WHERE amount>4.99;

SELECT distinct(customer_id), sum(amount) AS "Total Amount"
FROM(SELECT distinct(customer_id ), amount FROM payment WHERE amount>4.99)
AS SUBQUERY
GROUP BY customer_id;

SELECT COUNT(*) FROM
(SELECT * FROM payment ORDER BY amount DESC LIMIT 10)
AS SUBQUERY;

-- To know the total amount each customer paid for those who paid between 2.99 and 6.99 inclusive

SELECT SUM(amount), customer_id
FROM(SELECT customer_id, amount
FROM payment WHERE amount BETWEEn 2.99 AND 6.99 ORDER BY (customer_id) DESC)
AS SUBQUERY
GROUP BY customer_id ORDER BY SUM(amount) DESC LIMIT 5;

USE sakila;
#selecting from current view using subquery
SELECT * FROM payment;
SELECT * FROM 
(SELECT CONCAT(first_name, " " , last_name) AS "Full_name", email, address_id
FROM customer ORDER BY last_name ASC)
AS SUBQUERY
WHERE full_name LIKE "RA%";

SELECT COUNT(*) FROM payment; -- TOTAL NUMBER OF ROWS ON THE TABLE

SELECT COUNT(customer_id) FROM
(SELECT  * FROM customer
WHERE create_date BETWEEn "2006-02-14" AND "2006-02-15" 
ORDER BY first_name)
AS SUBQUERY;

-- ARITHMETIC EXPRESSIONS
-- Arithmetic Operators are +, -, *, /, (precedence)
-- Arithmetic expression is a phrase formed with operands (numeric values and/or column names)
-- Expression produces a new column as a result and it calculated for each row

SELECT * FROM payment;
SELECT amount, amount*2 AS "Amount multiplied by 2" FROM payment;

SELECT SUM(amount_squared) AS "Total Amount_squared"
FROM(SELECT amount,amount*2 AS "Amount_squared" FROM payment)
AS 
SUBQUERY;

SELECT amount, amount/2 AS "Amount divided by 2" FROM payment;
-- Expressions can be used in place of column names in the WHERE AND ORDER BY clauses
SELECT payment_id, amount, amount*2
FROM Payment WHERE amount/2.99 >2 ORDER BY payment_id DESC;

USE sakila;
-- Filtyer with Aggregate /stastical functions
-- SUM(). COUNT(), COUNTDISTINCT(), MIN(), MAX(), AVG(), VAR(), STD()
-- This are inbuilt functions that accept parameters
-- (columns name or an expresion )and returns summary values
SELECT distinct(staff_id) FROM payment;
-- count(): it count all rows , counts all not null rows , count all unique rows
SELECT COUNT(distinct(staff_id)) FROM payment;
SELECT min(amount) AS "Lowest amount" FROM payment;
SELECT max(amount) AS "Highest amount" FROM payment;
SELECT max(amount) AS "Highest amount" ,min(amount) AS "Lowest amount",
avg(amount) AS "Average amount", SUM(amount) AS "Total Amount" FROM payment;

SELECT SUM(amount) AS "Total Amount", staff_id FROM payment group by staff_id;
-- to know the total amount per staff id, we can use a group by clause with an aggregate function
SELECT SUM(amount) AS "Total Amount" , staff_id FROM payment GROUP BY staff_id;

-- group by
-- if an sql statement contains column names and functions, SQL displays subtotals,
-- a group by clause can also be used to
-- return the totals per groups
-- total revenue made by each staff
SELECT SUM(amount) AS "Total Amount" FROM payment;
SELECT SUM(amount) AS "Total Amount" , staff_id FROM payment GROUP BY staff_id;

-- total amount paid by each customer
SELECT customer_id, SUM(amount) AS "Total_Amount"
FROM payment GROUP BY customer_id order by Total_Amount  DESC LIMIT 5;

SELECT payment_id, customer_id, AVG(amount) AS "Average_amount" FROM payment
GROUP by payment_id;
-- average amount paid by a customer
SELECT customer_id, AVG(amount) AS "Average_amount" FROM payment
GROUP BY customer_id;

SELECT * FROM customer;
SELECT store_id, COUNT(customer_id) AS "Customer count"
FROM customer GROUP BY store_id ORDER BY "Customer count" DESC;

SELECT store_id, count(customer_id) AS "Total customers"
FROM customer GROUP BY store_id ORDER BY count(store_id) DESC;

SELECT store_id, COUNT(customer_id) AS "Total customers"
FROM customer WHERE first_name LIKE "MARY" GROUP BY store_id ORDER  BY COUNT(store_id) DESC;


-- HAVING CLAUSE
SELECT customer_id, SUM(amount) AS "Total_Amount"
FROM payment GROUP BY customer_id;
-- functions cannot be used after the where clause because the function is evaluated
-- before grouping and function execution takes place
-- However , functions can appear in the HAVING CLAUse which can be evaluated after groupind has occured.
-- the  having clause, invariably is used to filter the output of a group by clause using aggregate
-- function with comparison operators
-- Having syntax
-- SELECT column_name(s)
-- FROM table_name
-- WHERE condition
-- GROUP BY column_name(s);

USE sakila;
SELECT store_id, COUNT(customer_id) AS "Total_Customer"
FROM customer 
GROUP BY store_id
HAVING
Total_Customer >= 300 
ORDER By
COUNT(store_id)
DESC;

sELECT * fROM film WHERE rating IN ("PG" ,"G", "PG-13");
SELECT SUM(replacement_cost) AS "Total_Replacement-Cost";



USE sakila;
-- SQL CASE EXPRESSION
/*
The SQL CASE Expression
The CASE expression goes through conditions and returns a value when the first condition is met 
(like an if -then-else statement). SO, once a codition is true , it will stop reading and return
the result . if no conditions are true , it returns the value in the else clause .
if there is no else part and no conditions are true , it returns NULL

*/
/*CASE
   WHEN condition1 THEN result1
   WHEN condition2 THEN result2
   WHEN conditionN THEN resultN
 
END; 
*/  
use sakila;

SELECT * FROM film;
SELECT film_id, title, replacement_cost,
CASE
   WHEN replacement_cost>= 20 THEN "fragile_film"
   WHEN replacement_cost between 15 and 19.9 THEN "critical film"
   WHEN replacement_cost between 10 and 14.9 THEN "Not Serious"
   ElSE "ORDINARY FILM"
END
   AS "replacement_category"
FROM film;

-- evaluating case expression by group
SELECT * FROM film;
SELECT count(film_id),replacement_cost_category FROM
(SELECT (film_id), title, replacement_cost,
CASE
   WHEN replacement_cost>= 20 THEN "fragile_film"
   WHEN replacement_cost between 15 and 19.9 THEN "critical film"
   WHEN replacement_cost between 10 and 14.9 THEN "Not Serious"
   ElSE "ORDINARY FILM"
END
   AS "replacement_cost_category"
FROM film) AS SUBQUERY group by replacement_cost_category;

SELECT * FROM payment;
SELECT * ,
CASE
	WHEN amount>6.99 THEN 'expensive film'
    WHEN amount between 4.99 and 6.99 THEN 'average priced film'
    ELSE 'cheap film'
END
AS 'film_price_category'
FROM payment;

SELECT film_id, title, description, (replacement_cost), rating,
	CASE
		WHEN rating = 'PG' THEN 'Parental Guide'
        WHEN rating = 'G' THEN 'Guidance'
        WHEN rating = 'PG-13' THEN 'Parental Guide under 13'
        ELSE 'No guardance needed'
	END AS rating_category
FROM film;

-- Filter with join Clause satement
-- SQL JOIN
-- A JOIN clause is used to combine rows from two or more tables, based on a related
-- column between them.
-- The IINER JOIN kayword selects records that have matching values in both tables.
-- The intersection
USE sakila;
SELECT * FROM payment;
SELECT * FROM rental;
SELECT * FROM customer;

SELECT * FROM payment
INNER JOIN rental
ON payment.rental_id=rental.rental_id;

SELECT payment.payment_id, payment.amount,payment.customer_id,
rental.rental_date, rental.rental_id
FROM paymment
INNER JOIN rental
ON payment.rental_id=rental.rental_id
WHERE amount>5.99;

SELECT payment.amount, payment.customer_id, payment.rental_id,
rental.rental_date, rental.return_date
FROM payment
JOIN rental
ON payment.customer_id = rental.customer_id;

-- inner join on three tables

SELECT customer.customer_id, customer.first_name, customer.last_name,
customer.email, payment.rental_id, payment.amount
FROM customer
INNER JOIN payment ON customer_id = payment.customer_id
INNER JOIN rental ON payment.customer_id = rental.customer_id;


SELECT 
    *
FROM
    film_actor;
SELECT a.first_name, a.last_name, f.title, f.description, f.release_year, fa.film_id
FROM actor AS a 
LEFT JOIN film_actor AS fa ON a.actor_id=fa.actor_id
LEFT JOIN film as f ON fa.film_id = f.film_id;

-- SQL VIEWS
-- A view is a virtual table based on a SELECT statement,
-- simplifying complex queries and enhancing security.alter
use sakila;
CREATE VIEW customer_actor_film_details AS
SELECT concat(c.first_name, " ", c.last_name) AS "Customer Full Name", f.title, f.description, f.rating
 FROM customer AS c
 JOIN rental r ON c.customer_id = r.customer_id
 JOIN inventory i ON r.inventory_id = i.inventory_id
 JOIN film AS f ON i.film_id = f.film_id
 JOIN film_actor AS fa ON f.film_id = fa.film_id
 JOIN actor AS a ON a.actor_id = a.actor_id;
 
CREATE VIEW customer_details AS
SELECT customer.customer_id, customer.first_name, customer.last_name,
customer.email,payment.rental_id,payment.amount
FROM customer
INNER JOIN payment
ON customer.customer_id=payment.customer_id WHERE payment.rental_id>=76;

SELECT * FROM customer;
CREATE VIEW customer_make_payment AS
SELECT customer.customer_id, customer.first_name, customer.last_name,
customer.email, payment.rental_id, payment.amount,
rental.rental_date, rental.return_date
FROM customer
INNER JOIN payment ON customer.customer_id = payment.customer_id
INNER JOIN rental ON payment.customer_id = rental.customer_id;

SELECT * FROM customer_make_payment;
SELECT SUM(amount) AS "Total Amount" FROM customer_make_payment;

CREATE OR REPLACE VIEW customer_make_payment AS
SELECT customer.customer_id, customer.first_name, customer.last_name,
customer.email, payment.rental_id, payment.amount,
rental.rental_date, rental.return_date
FROM customer
INNER JOIN payment ON customer.customer_id = payment.customer_id
INNER JOIN rental ON payment.customer_id = rental.customer_id;


-- drop a View
DROP VIEW customer_make_payment;

 -- Creating Stored Procedure
-- A stored procedure is a set of SQL statements that is stored in the server.
--  Clients make a single call to the stored procedure, passing parameters that can influence the
 -- procedure logic and query conditions, rather than issuing individual hardcoded SQL statements.
 --  Stored procedures can be particularly useful in situations such as the following:  
-- Stored procedures can act as an API or abstraction layer, allowing multiple client
-- applications to perform the same database operations. The applications can be written in different 
-- languages and run on different platforms. The applications do not need to hardcode table and column names, 
-- complicated queries, and so on. When you extend and optimize the queries in a stored procedure,
--  all the applications that call the procedure automatically receive the benefits. 

-- When security is paramount , stored procvedures keep applications from directly manipulating tables,
-- or even knowing details such as table and column name. Banks , for example, use stored procvedures
-- for all common operations . This provides a consistent and secure enviroment , and procedures can 
-- ensure tha ensure that each operation is properly logged . in such setup , appilications and users would not
-- get any access to the database tables directly , but can only execute specific stored procedures.

-- listing all created stored procedure
SHOW PROCEDURE STATUS WHERE db="sakila";
-- deleting procedure
DROP PROCEDURE procedure_name;


SELECT COUNT(film_id)
FROM film_actor
WHERE film_actor.actor_id = 2;

DELIMITER //
CREATE PROCEDURE film_count_by_actor (IN actor_id INT, OUT film_count INT)
BEGIN
	SELECT COUNT(film_id) INTO film_count
    FROM film_actor
    WHERE film_actor.actor_id = actor_id;
END //

DELIMITER ;
CALL film_count_by_actor(20, @film_count); -- Actor ID 1 (Penelope Guiness)
SELECT @film_count; -- view the result

DELIMITER //
CREATE PROCEDURE film_cat(IN category_id INT)
BEGIN
	SELECT fc.category_id, f.title, f.description, f.rating, c.name
    FROM film AS f
    Join film_category AS fc ON f.film_id=fc.film_id
    JOIN category c ON fc.category_id=c.category_id
    WHERE f.film_id = ANY(SELECT film_id FROM film_category WHERE fc.category_id = category_id);
END //
CALL film_cat(2)

DELIMITER ;

DELIMITER //
CREATE PROCEDURE film_rating(IN rating VARCHAR(50), IN rental_rate INT)
BEGIN
	SELECT title, description, release_year, rental_rate, replacement_cost, rating FROM film
		WHERE rating = rating AND rental_rate=rental_rate;
END //

DELIMITER ;
CALL film_rating('PG-13', 4.99);

SELECT * FROM film;
