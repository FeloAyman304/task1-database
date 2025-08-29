--1.Create a table named "Employees" with columns for ID (integer), Name (varchar), and Salary (decimal)
CREATE DATABASE DEGINITION 
GO
use DEGINITION
GO
CREATE TABLE EMPLOYEES (
ID INT  PRIMARY KEY ,
NAME VARCHAR,
SALARY DECIMAL
)
--2.Add a new column named "Department" to the "Employees" table with data type varchar(50).
ALTER TABLE EMPLOYEES
ADD  DEPARTMENT VARCHAR(50)
--3.Remove the "Salary" column from the "Employees" table.
ALTER TABLE EMPLOYEES 
DROP column  SALARY

--4 Rename the "Department" column in the "Employees" table to "DeptName".
EXEC sp_rename 'EMPLOYEES.DEPARTMENT', 'DEPTNAME','column '
--5.Create a new table called "Projects" with columns for ProjectID (integer) and ProjectName (varchar).
CREATE TABLE PROJECTS (
PROJECT_ID INT,
PROJECTNAME VARCHAR
)
--6.Add a primary key constraint to the "Employees" table for the "ID" column.
ALTER TABLE EMPLOYEE
ADD CONSTRAINT ID PRIMARY KEY (ID)
--7.Add a unique constraint to the "Name" column in the "Employees" table.
ALTER TABLE EMPLOYEE
ADD CONSTRAINT NAME UNIQUE (NAME)
--8.Create a table named "Customers" with columns for CustomerID (integer), FirstName (varchar), LastName (varchar), and Email (varchar), and Status (varchar).
CREATE TABLE CUSTOMERS(
CUSTOMERID INT,
FIRSTNAME VARCHAR,
LASTNAME VARCHAR,
EMAIL VARCHAR,
STATUS VARCHAR

)
--9.Add a unique constraint to the combination of "FirstName" and "LastName" columns in the "Customers" table.
ALTER TABLE CUSTOMERS
ADD CONSTRAINT NAME UNIQUE (FIRSTNAME,LASTNAME)
--10.Create a table named "Orders" with columns for OrderID (integer), CustomerID (integer), OrderDate (datetime), and TotalAmount (decimal).
CREATE TABLE ORDERS(
ORDERID INT ,
CUSTOMERID INT,
ORDERDATE DATETIME,
TOTALAMOUNT DECIMAL
)
--11.Add a check constraint to the "TotalAmount" column in the "Orders" table to ensure that it is greater than zero.
ALTER TABLE ORDERS 
ADD CONSTRAINT TOTALAMOUNT
CHECK(TOTALAMOUNT>0)
--12.Create a schema named "Sales" and move the "Orders" table into this schema.
--CREATE SCHEMA Sales

--13.Rename the "Orders" table to "SalesOrders."
EXEC sp_rename 'ORDER', 'SALESORDERS'
