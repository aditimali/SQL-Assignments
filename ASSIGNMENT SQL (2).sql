-- QUE-1)
-- a.	Fetch the employee number, first name and last name of those employees who are working as Sales Rep reporting to employee with employeenumber 1102 
USE CLASSICMODELS;
SELECT EMPLOYEENUMBER, LASTNAME, FIRSTNAME FROM EMPLOYEES
WHERE JOBTITLE="SALES REP" AND REPORTSTO=1102;

SELECT* FROM EMPLOYEES;
 
 
-- b.	Show the unique productline values containing the word cars at the end from the products table.

SELECT DISTINCT PRODUCTLINE FROM PRODUCTS
WHERE PRODUCTLINE LIKE"%CARS";

SELECT* FROM PRODUCTS;

-- QUE-2)
-- a. Using a CASE statement, segment customers into three categories based on their country
SELECT* FROM CUSTOMERS; 
SELECT CUSTOMERNUMBER,CUSTOMERNAME,
CASE 
WHEN COUNTRY IN("USA","CANADA")
THEN "NORTH AMERICA"
WHEN COUNTRY IN("UK","FRANCE","GERMANY")
THEN "EUROPE"
ELSE "OTEHR"
END "CUSTOMERSEGMENT"	
FROM CUSTOMERS;



-- QUE-3)
-- a.	Using the OrderDetails table, identify the top 10 products (by productCode) with the highest total order quantity across all orders.

SELECT* FROM ORDERDETAILS;

SELECT PRODUCTCODE  ,SUM(QUANTITYORDERED) TOTAL_ORDERED FROM ORDERDETAILS
GROUP BY PRODUCTCODE
ORDER BY TOTAL_ORDERED DESC
LIMIT 10;

/* b.	Company wants to analyse payment frequency by month. Extract the month name from the payment date to count the total number of payments for each month and include only those months 
with a payment count exceeding 20. Sort the results by total number of payments in descending order */

SELECT * FROM PAYMENTS;

SELECT MONTHNAME(PAYMENTDATE) PAYMENT_MONTH,COUNT(PAYMENTDATE) AS NUM_PAYMENTS FROM PAYMENTS
GROUP BY PAYMENT_MONTH HAVING NUM_PAYMENTS>20 ORDER BY NUM_PAYMENTS DESC;


-- QUE-4)
-- a.	Create a table named Customers to store customer information. Include the following columns:

CREATE DATABASE CUSTOMERS_ORDERS;

USE CUSTOMERS_ORDERS;

CREATE TABLE CUSTOMERS
(
CUSTOMER_ID INT PRIMARY KEY AUTO_INCREMENT,
FIRST_NAME VARCHAR(50) NOT NULL,
LAST_NAME VARCHAR(50)NOT NULL,
EMAIL VARCHAR(255) UNIQUE,
PHONE_NUMBER VARCHAR(20)
);


SELECT * FROM CUSTOMERS;

DROP TABLE CUSTOMERS;



-- b.	Create a table named Orders to store information about customer orders. Include the following columns:


CREATE TABLE ORDERS 
(
ORDER_ID INT PRIMARY KEY AUTO_INCREMENT,
CUSTOMER_ID INT,
ORDER_DATE DATE,
TOTAL_AMOUNT DECIMAL(10,2),
FOREIGN KEY (CUSTOMER_ID) REFERENCES CUSTOMERS(CUSTOMER_ID),
CONSTRAINT TOTAL_AMOUNT CHECK (TOTAL_AMOUNT>0)
);


-- QUE-5)
-- a. List the top 5 countries (by order count) that Classic Models ships to

USE CLASSICMODELS;
SELECT* FROM CUSTOMERS;
SELECT* FROM ORDERS;

SELECT C.COUNTRY ,COUNT(O.ORDERNUMBER) TOTAL_ORDERS
FROM CUSTOMERS C
JOIN ORDERS O
ON C.CUSTOMERNUMBER =O.CUSTOMERNUMBER 
GROUP BY C.COUNTRY 
ORDER BY 
TOTAL_ORDERS DESC
LIMIT 5;


-- QUE-6)
-- A)CERATE A TABLE PROJECT WITH BELOW FIELD 
CREATE TABLE PROJECT
(
EMPLOYEEID INT PRIMARY KEY AUTO_INCREMENT,
FULLNAME VARCHAR(50) NOT NULL,
GENDER  ENUM("MALE","FEMALE"),
MANAGERID INT
);

INSERT INTO project (FullName, Gender, ManagerID) VALUES
('Pranaya', 'Male', 3),
('Priyanka', 'Female', 1),
('Preety', 'Female', NULL),
('Anurag', 'Male', 1),
('Sambit', 'Male', 1),
('Rajesh', 'Male', 3),
('Hina', 'Female', 3);

select * from project;

select  m.fullname as `manager name`,e.fullname as `emp name`
from project e
left join project m
on e.managerid=m.employeeid;


-- que-7)\
/*Q7. DDL Commands: Create, Alter, Rename
a. Create table facility. Add the below fields into it.
●	Facility_ID
●	Name
●	State
●	Country

i) Alter the table by adding the primary key and auto increment to Facility_ID column.
ii) Add a new column city after name with data type as varchar which should not accept any null values.*/


create table facility 
(
Facility_ID int,
Name varchar(100),
State varchar(100),
Country varchar(100)
);

select* from facility;

alter table facility
modify column facility_id int primary key auto_increment;


alter table facility 
ADD COLUMN CITY VARCHAR(100) NOT NULL AFTER NAME ;

DESC FACILITY;

INSERT INTO FACILITY 
(NAME,CITY,STATE, COUNTRY )
VALUES
("SUYASH KSHIRASSAGAR","AHILYANAGAR","MAHARASHTRA","INDIA"),
("RAJESH KUMAR","DELHI","DELHI","INDIA"),
("JOHN SMITH","NEW YORK","NEW YORK","USA");


-- QUE-8) Views in SQL

    CREATE VIEW PRODUCT_CATEGORY_SALES AS
    SELECT 
   P1.PRODUCTLINE AS PRODUCTLINE,
    SUM(OD.QUANTITYORDERED*OD.PRICEEACH) AS TOTAL_SALES,
    COUNT(DISTINCT O.ORDERNUMBER) AS NUMBER_OF_ORDERS
    FROM
    PRODUCTLINES P1
     JOIN PRODUCTS P ON P1.PRODUCTLINE=P.PRODUCTLINE
     JOIN ORDERDETAILS OD ON  P.PRODUCTCODE=OD.PRODUCTCODE
     JOIN ORDERS O ON OD.ORDERNUMBER=O.ORDERNUMBER 
    GROUP BY
    P1.PRODUCTLINE;
    
  SELECT* FROM PRODUCT_CATEGORY_SALES;
  
  -- QUE-9)
  -- Stored Procedures in SQL with parameters.
  
 DELIMITER $$

CREATE PROCEDURE Get_country_payments(IN in_year INT, IN in_country VARCHAR(100))
BEGIN
    SELECT 
        YEAR(p.paymentDate) AS year,
        c.country AS country,
        CONCAT(ROUND(SUM(p.amount) / 1000, 1), 'K') AS total_amount
    FROM 
        payments p
        JOIN customers c ON p.customerNumber = c.customerNumber
    WHERE 
        YEAR(p.paymentDate) = in_year
        AND c.country = in_country
    GROUP BY 
        YEAR(p.paymentDate), c.country;
END $$
DELIMITER ;
DELIMITER ;
CALL Get_country_payments(2003, 'France');



-- que-10a)
-- Using customers and orders tables, rank the customers based on their order frequency

SELECT 
    c.customerNumber,
    c.customerName,
    COUNT(o.orderNumber) AS order_count
FROM customers c
LEFT JOIN orders o ON c.customerNumber = o.customerNumber
GROUP BY c.customerNumber, c.customerName
ORDER BY order_count DESC;

-- QUE10B)
-- Calculate year wise, month name wise count of orders and year over year (YoY) percentage change. Format the YoY values in no decimals and show in % sign.Table: Orders

Select Year(orderdate) year,monthname(orderdate) Month,
Count(ordernumber) 'Total oreders',
concat(Round(((Count(ordernumber)-lag(Count(ordernumber),1,0) over())/(lag(Count(ordernumber),1,0) over())*100),0),"%") as "% YOY Change"
From orders
Group by month, Year
order by Year(orderdate) asc;



-- Q11.Subqueries and their applications
-- a. Find out how many product lines are there for which the buy price value is greater than the average of buy price value. Show the output as product line and its count.
use classicmodels;

select* from products;


SELECT PRODUCTLINE,COUNT(*) AS TOTAL FROM PRODUCTS
WHERE BUYPRICE>( SELECT AVG(BUYPRICE) FROM PRODUCTS)
GROUP BY PRODUCTLINE;

-- que-12)
-- ERROR HANDLING in SQL

create table emp_eh
(emp_id int primary key,
empname varchar(50),
emailaddress varchar(50)
);

DELIMITER $$

CREATE PROCEDURE Insert_Emp_EH (
    IN p_EmpID INT,
    IN p_EmpName VARCHAR(100),
    IN p_EmailAddress VARCHAR(100)
)
BEGIN
    -- Declare an exception handler
    DECLARE EXIT HANDLER FOR SQLEXCEPTION 
    BEGIN
        SELECT 'Error occurred' AS Message;
    END;

    -- Try inserting values
    INSERT INTO Emp_EH (EmpID, EmpName, EmailAddress)
    VALUES (p_EmpID, p_EmpName, p_EmailAddress);

    -- Success message
    SELECT 'Record inserted successfully' AS Message;
END $$

DELIMITER ;

CALL INSERT_EMP_EH(101,"SUIYASH","SUYASHKSHIRASAGAR@GMAIL.COM"); 

CALL Insert_Emp_EH(101, 'Another Name', 'test@example.com');


-- QUE-13)
-- Q13. TRIGGERS


CREATE TABLE EMP_BIT
(NAME VARCHAR(100),
OCCUPATION VARCHAR(100),
WORKING_DATE DATE,
WORKING_HOURS INT
);


INSERT INTO EMP_BIT
VALUES
('Robin', 'Scientist', '2020-10-04', 12),  
('Warner', 'Engineer', '2020-10-04', 10),  
('Peter', 'Actor', '2020-10-04', 13),  
('Marco', 'Doctor', '2020-10-04', 14),  
('Brayden', 'Teacher', '2020-10-04', 12),  
('Antonio', 'Business', '2020-10-04', 11);  


DELIMITER $$
USE `classicmodels`$$
CREATE DEFINER = CURRENT_USER TRIGGER `classicmodels`.`emp_bit_BEFORE_INSERT` BEFORE INSERT ON `emp_bit` FOR EACH ROW
BEGIN
IF NEW.WORKING_HOURS < 0
THEN
 SET NEW.WORKING_HOURS = ABS(NEW.WORKING_HOURS);
END IF;
END$$
DELIMITER ;


INSERT INTO EMP_BIT VALUES("SUYASH","DATA ANYLASIS","2025-01-01",-9); -- NEGATIVE CONVERT INTOP POSITIVE

    SELECT* FROM EMP_BIT;
    


