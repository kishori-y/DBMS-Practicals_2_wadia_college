
USE kishoridb;
-- Exercise-1 --
-- set A
-- Q 1
-- CREATE TABLE PLAYER (player_id INT, Name VARCHAR(50), Birth_date DATE, Birth_place VARCHAR(100), CONSTRAINT pk_player PRIMARY KEY (player_id));
-- Q 2
-- CREATE TABLE STUDENT (Roll_no INT, Class VARCHAR(20), Weight DECIMAL(6,2), Height DECIMAL(6,2), CONSTRAINT pk_student PRIMARY KEY (Roll_no, Class)); 
-- Q 3
-- CREATE TABLE PROJECT (project_id INT, Project_name VARCHAR(20), Project_description TEXT, Status BOOLEAN, CONSTRAINT pk_project PRIMARY KEY (project_id));
-- Q 4
-- CREATE TABLE DONOR (Donor_no INT, Donor_name VARCHAR(50), Blood_group CHAR(6), Last_date DATE, CONSTRAINT pk_donor PRIMARY KEY (Donor_no));

-- Set B 
-- Q 1
-- CREATE TABLE PROPERTY2 (property_id INT PRIMARY KEY, property_desc VARCHAR(100), area DECIMAL(10,2), rate DECIMAL(10,2), agri_status BOOLEAN);
-- Q 2
-- CREATE TABLE ACTOR (actor_id INT PRIMARY KEY, Actor_name VARCHAR(50), birth_date DATE);
-- Q 3
-- CREATE TABLE MOVIE (`movie-no` INT PRIMARY KEY, name VARCHAR(50), `release-year` YEAR);
-- Q 4
-- CREATE TABLE HOSPITAL2 (hno INT PRIMARY KEY, hname VARCHAR(50), hcity VARCHAR(50));

-- --*-- Exercise-2 -- * --

-- Set A 
-- Q 1
-- CREATE TABLE PROPERTY3 (Pnumber INT PRIMARY KEY, Description VARCHAR(50) NOT NULL, Area CHAR(10), Owner_name VARCHAR(50));

-- CREATE TABLE OWNER2 (Owner_name VARCHAR(50) PRIMARY KEY, Address VARCHAR(50), Phoneno BIGINT);

-- ALTER TABLE PROPERTY3 ADD CONSTRAINT fk_property_owner FOREIGN KEY (Owner_name) REFERENCES OWNER(Owner_name);

-- Q 2
-- CREATE TABLE HOSPITAL3 (Hno INT PRIMARY KEY, Name VARCHAR(50) NOT NULL, City CHAR(10));

-- CREATE TABLE DOCTOR2 (Dno INT PRIMARY KEY, Dname VARCHAR(50) NOT NULL, Specialization CHAR(10));

-- CREATE TABLE HOSPITAL_DOCTOR2 (Hno INT, Dno INT, PRIMARY KEY (Hno, Dno), FOREIGN KEY (Hno) REFERENCES HOSPITAL(Hno), FOREIGN KEY (Dno) REFERENCES DOCTOR(Dno));

-- Q 3
-- CREATE TABLE PATIENT2 (Patient_id INT PRIMARY KEY, Name VARCHAR(50) NOT NULL, Address VARCHAR(50));

-- CREATE TABLE BED2 (Bedno INT PRIMARY KEY, Roomno INT, Description VARCHAR(50), Patient_id INT UNIQUE, FOREIGN KEY (Patient_id) REFERENCES PATIENT2(Patient_id));

-- Set B 
-- Q.1 Bank Database
-- 1. Create Customer table
-- CREATE TABLE Customer2 (Cust_no INT AUTO_INCREMENT PRIMARY KEY, Cust_name CHAR(20), Cust_street CHAR(15), Cust_city VARCHAR(20));

-- 2. Create Branch table
-- CREATE TABLE Branch2 (Branch_no INT PRIMARY KEY, Branch_name CHAR(20) NOT NULL, Branch_city VARCHAR(20));

-- 3. Create Account table
-- (with Warning)CREATE TABLE Account2 (Acc_no INT PRIMARY KEY, Acc_type CHAR(10), Balance FLOAT(8,2), Cust_no INT, Branch_no INT, FOREIGN KEY (Cust_no) REFERENCES Customer(Cust_no), FOREIGN KEY (Branch_no) REFERENCES Branch(Branch_no));
-- (without Warning)CREATE TABLE Account3 (Acc_no INT PRIMARY KEY, Acc_type CHAR(10), Balance DECIMAL(8,2), Cust_no INT, Branch_no INT, FOREIGN KEY (Cust_no) REFERENCES Customer(Cust_no), FOREIGN KEY (Branch_no) REFERENCES Branch(Branch_no));

-- 4. Create Loan table
-- (with Warning)CREATE TABLE Loan2 (Loan_no INT PRIMARY KEY, Loan_amt DOUBLE(9,2), No_of_years INT, Cust_no INT, Branch_no INT, FOREIGN KEY (Cust_no) REFERENCES Customer(Cust_no), FOREIGN KEY (Branch_no) REFERENCES Branch(Branch_no));
-- (without Warning)CREATE TABLE Loan3 (Loan_no INT PRIMARY KEY, Loan_amt DECIMAL(9,2), No_of_years INT, Cust_no INT, Branch_no INT, FOREIGN KEY (Cust_no) REFERENCES Customer(Cust_no), FOREIGN KEY (Branch_no) REFERENCES Branch(Branch_no));

-- Q.2 Student-Competition Database

-- 1. Create Student table
-- CREATE TABLE Student2 (Sreg_no INT PRIMARY KEY, Name CHAR(30), Class CHAR(10));

-- 2. Create Competition table
-- CREATE TABLE Competition2 (C_no INT PRIMARY KEY, Name CHAR(20), Type CHAR(15));

-- 3. Create Student_Competition table
-- CREATE TABLE Student_Competition (Sreg_no INT, C_no INT, `Rank` INT, Year INT, PRIMARY KEY (Sreg_no,C_no,Year), FOREIGN KEY (Sreg_no) REFERENCES Student2(Sreg_no), FOREIGN KEY (C_no) REFERENCES Competition(C_no));

-- --*-- Exercise-3 --*--

-- set A 
-- Q 1
-- CREATE TABLE Machine (Machine_id INTEGER PRIMARY KEY, Machine_name VARCHAR(50) NOT NULL CHECK (Machine_name=UPPER(Machine_name)), Machine_type VARCHAR(10) CHECK (Machine_type IN ('drilling','milling','lathe','turning','grinding')), Machine_price FLOAT CHECK (Machine_price>0), Machine_cost FLOAT, CHECK (Machine_cost<Machine_price));
-- Q 2
-- CREATE TABLE Employee (Employee_id INTEGER PRIMARY KEY, Employee_name VARCHAR(50) NOT NULL CHECK (Employee_name=UPPER(Employee_name)), Employee_desg VARCHAR(10) CHECK (Employee_desg IN ('Manager','staff','worker')), Employee_sal FLOAT CHECK (Employee_sal>0), Employee_uid VARCHAR(50) UNIQUE, CHECK (Employee_uid<>CAST(Employee_id AS CHAR)));

-- Set B 
-- Q 1 
-- Create Supplier_master table
-- CREATE TABLE Supplier_master (supplier_no INTEGER, supplier_name VARCHAR(100), city VARCHAR(30), phone_no BIGINT, amount FLOAT);

-- 1. Add Primary Key
-- ALTER TABLE Supplier_master ADD PRIMARY KEY (supplier_no);

-- 2. Add CHECK constraint
-- ALTER TABLE Supplier_master ADD CONSTRAINT city_check CHECK (city IN ('pune','mumbai','calcutta'));

-- 3. Drop phone_no column
-- ALTER TABLE Supplier_master DROP COLUMN phone_no;

-- 4. Modify supplier_name size
-- ALTER TABLE Supplier_master MODIFY supplier_name VARCHAR(50);

-- 5. Drop CHECK constraint
--  ALTER TABLE Supplier_master DROP CONSTRAINT city_check;

-- 6. Drop table
-- DROP TABLE Supplier_master;

-- SET C
-- Q.1 Create Employee table and add designation

-- DROP TABLE IF EXISTS Employee;
-- CREATE TABLE Employee (eno INTEGER PRIMARY KEY, ename VARCHAR(50), sal FLOAT);
-- ALTER TABLE Employee ADD COLUMN designation VARCHAR(20) CHECK (designation IN ('Manager','Staff','Worker'));

-- Q.2 Create Student table and add columns

-- DROP TABLE IF EXISTS STUDENT_COMPETITION;
-- DROP TABLE IF EXISTS Student;
-- CREATE TABLE Student (student_no INTEGER PRIMARY KEY, sname VARCHAR(50), date_of_birth DATE);
-- ALTER TABLE Student ADD COLUMN address TEXT NOT NULL;
-- ALTER TABLE Student ADD COLUMN phone INTEGER;

-- Q.3 Add CHECK constraint on Project

-- ALTER TABLE Project ADD CONSTRAINT project_name_check CHECK (project_name LIKE 'R%');

-- Q.4 Add hbudget column in Hospital

-- ALTER TABLE Hospital ADD COLUMN hbudget INT CHECK (hbudget>50000);

-- --*-- Exercise-4 --*--

-- 1. Create Owner table
-- CREATE TABLE Owner3 (oname VARCHAR(30) PRIMARY KEY, address VARCHAR(50), phone BIGINT);

-- 2. Create Property table
-- CREATE TABLE Property4 (pno INT PRIMARY KEY, description VARCHAR(50), area VARCHAR(30), oname VARCHAR(30), FOREIGN KEY (oname) REFERENCES Owner3(oname));

-- (a) Insert Owner two records

-- INSERT INTO Owner3 VALUES ('Mr. Nene', 'Pune', 9876543210);
-- INSERT INTO Owner3 VALUES ('Mr. Joshi', 'Mumbai', 9876543211);

-- (b) Insert 2 property records for each owner

-- INSERT INTO Property4 VALUES (101, 'Residential Flat', 'Pune', 'Mr. Nene');
-- INSERT INTO Property4 VALUES (102, 'Commercial Shop', 'Mumbai', 'Mr. Nene');
-- INSERT INTO Property4 VALUES (103, 'Residential House', 'Pune', 'Mr. Joshi');
-- INSERT INTO Property4 VALUES (104, 'Office Building', 'Pune', 'Mr. Joshi');

-- (c) Update phone number of Mr. Nene to 9890278008

-- UPDATE Owner3 SET phone = 9890278008 WHERE oname = 'Mr. Nene';

-- (d) Delete all properties from Pune owned by Mr. Joshi

-- DELETE FROM Property4 WHERE area = 'Pune' AND oname = 'Mr. Joshi';

-- Q.2 Create Emp and Dept Tables 
-- 1. Create Dept table

-- CREATE TABLE Dept (dno INT PRIMARY KEY, dname VARCHAR(30), dloc VARCHAR(30));

-- 2. Create Emp table
-- CREATE TABLE Emp (eno INT PRIMARY KEY, ename VARCHAR(30), designation VARCHAR(30), sal DECIMAL(10,2), dno INT, FOREIGN KEY (dno) REFERENCES Dept(dno));

-- (a) Insert 5 records into Department table

-- INSERT INTO Dept VALUES (10, 'HR', 'PUNE');
-- INSERT INTO Dept VALUES (20, 'IT', 'MUMBAI');
-- INSERT INTO Dept VALUES (30, 'SALES', 'DELHI');
-- INSERT INTO Dept VALUES (40, 'FINANCE', 'NASHIK');
-- INSERT INTO Dept VALUES (50, 'MARKETING', 'PUNE');

-- (b) Insert 2 employee records for each department

-- INSERT INTO Emp VALUES (1, 'Amit', 'Manager', 40000, 10),(2, 'Ravi', 'Clerk', 15000, 10);
-- INSERT INTO Emp VALUES (3, 'Neha', 'Manager', 45000, 20), (4, 'Priya', 'Clerk', 12000, 20);
-- INSERT INTO Emp VALUES (5, 'Rahul', 'Manager', 35000, 30),(6, 'Sneha', 'Clerk', 10000, 30);
-- INSERT INTO Emp VALUES (7, 'Kiran', 'Manager', 38000, 40),(8, 'Pooja', 'Clerk', 14000, 40);
-- INSERT INTO Emp VALUES (9, 'Anil', 'Manager', 42000, 50),(10, 'Meena', 'Clerk', 13000, 50);

-- (c) Increase salary of Managers by 15%

-- UPDATE Emp SET sal = sal + (sal * 0.15) WHERE designation = 'Manager' AND eno > 0;

-- (d) Delete all employees of Department 30

-- DELETE FROM Emp WHERE dno = 30;

-- (e) Delete all employees who are working as a Clerk

-- DELETE FROM Emp WHERE designation = 'Clerk' AND eno > 0;

-- (f) Change location of Department 20 to KOLKATA

-- UPDATE Dept SET dloc = 'KOLKATA' WHERE dno = 20;

-- Q.3 Create Sales_order and Client Tables (MySQL)

-- 1. Create Client table
-- CREATE TABLE Client (client_no VARCHAR(10) PRIMARY KEY, name VARCHAR(30), address VARCHAR(50));

-- 2. Create Sales_order table
-- CREATE TABLE Sales_order (s_order_no VARCHAR(10) PRIMARY KEY, s_order_date DATE, client_no VARCHAR(10), FOREIGN KEY (client_no) REFERENCES Client(client_no));

-- (a) Insert 2 client records into Client table

-- INSERT INTO Client VALUES ('C004', 'Joshi', 'Pune'),('C005', 'Nene', 'Mumbai');

-- (b) Insert 3 sales records for each client

-- INSERT INTO Sales_order VALUES ('S101', '2008-02-01', 'C004'),('S102', '2008-02-15', 'C004'),('S103', '2008-03-01', 'C004'),('S104', '2008-02-05', 'C005'),('S105', '2008-02-20', 'C005');
-- INSERT INTO Sales_order VALUES ('S106', '2008-03-05', 'C005');

-- (c) Change order date of client_no C004 to 12/4/08

-- UPDATE Sales_order SET s_order_date = '2008-04-12' WHERE client_no = 'C004' AND s_order_no > '';

-- (d) Delete all sales records having order date before 10th February 2008

-- DELETE FROM Sales_order WHERE s_order_date < '2008-02-10' AND s_order_no > '';

-- (e) Delete the record of client Joshi

-- First delete sales orders:
-- DELETE FROM Sales_order WHERE client_no = 'C004';

-- Then delete client Joshi:
-- DELETE FROM Client WHERE client_no = 'C004';

-- --*-- Exercise-5 --*--

-- 1. Create Employee table
-- CREATE TABLE emp2 (emp_id INT PRIMARY KEY,emp_name VARCHAR(30),address VARCHAR(30),bdate DATE);
-- INSERT INTO emp2 VALUES (1, 'Amit', 'Pune', '1995-01-10'), (2, 'Neha', 'Mumbai', '1996-02-15'), (3, 'Ravi', 'Pune', '1994-03-20'), (4, 'Pooja', 'Nashik', '1997-04-12'), (5, 'Sneha', 'Mumbai', '1995-05-18'), (6, 'Rahul', 'Pune', '1993-06-25'), (7, 'Kiran', 'Nashik', '1996-07-14'), (8, 'Meena', 'Mumbai', '1994-08-22'), (9, 'Ajay', 'Pune', '1995-09-11'), (10, 'Priya', 'Nashik', '1997-10-19');

-- 2. Create Investor table
-- CREATE TABLE Investor (inv_no INT PRIMARY KEY,inv_name VARCHAR(30),inv_date DATE,inv_amt INT);
-- INSERT INTO Investor VALUES(201, 'Amit', '2026-01-10', 50000),(202, 'Neha', '2026-01-12', 60000),(203, 'Ravi', '2026-01-15', 45000),(204, 'Sneha', '2026-01-18', 70000),(205, 'Meena', '2026-01-20', 55000),(206, 'Suresh', '2026-01-22', 40000),(207, 'Kavita', '2026-01-25', 65000),(208, 'Arjun', '2026-01-28', 80000),(209, 'Varun', '2026-02-01', 35000),(210, 'Nikhil', '2026-02-05', 75000);

-- SELECT * FROM emp;
-- SELECT * FROM Investor;

-- 1. List the distinct names of customers who are either employees, or investors or both.

-- SELECT emp_name AS customer_name FROM emp2 UNION SELECT inv_name FROM Investor;

-- 2. List the names of customers who are either employees, or investors or both.

-- SELECT emp_name AS customer_name FROM emp2 UNION ALL SELECT inv_name FROM Investor;

-- 3. List the names of employees who are also investors.

-- ( run but query shos error)SELECT emp_name FROM emp2 INTERSECT SELECT inv_name FROM Investor;

-- (correct query)
/* SELECT DISTINCT emp2.emp_name 
FROM emp2 
INNER JOIN Investor
ON emp2.emp_name = Investor.inv_name; */

-- 4. List the names of employees who are not investors.

/* run but error in EXCEPT
SELECT emp_name FROM emp2
EXCEPT
SELECT inv_name FROM Investor;
*/

/*  run without error
SELECT emp_name
FROM emp2
WHERE emp_name NOT IN (SELECT inv_name FROM Investor);
*/

-- --*-- Exercise-5 --*--
-- Set A
-- 1. Create Emp Table
/*
CREATE TABLE Emp3 (
    eno INT PRIMARY KEY,
    name VARCHAR(30),
    dno INT,
    salary DECIMAL(10,2),
    job_title VARCHAR(30)
); */

-- 2. Create Project Table
/*
CREATE TABLE Project2 (
    pno INT PRIMARY KEY,
    pname VARCHAR(30),
    control_dno INT,
    budget DECIMAL(12,2)
);  */

-- 3. Create Workin Table
/*
CREATE TABLE Workin (
    pno INT,eno INT,no_of_hours INT,
    PRIMARY KEY (pno, eno),
    FOREIGN KEY (pno) REFERENCES Project2(pno),
    FOREIGN KEY (eno) REFERENCES Emp3(eno)
);   

INSERT INTO Emp3 VALUES
(7566, 'Smith', 10, 50000, 'Manager'),
(7788, 'Scott', 20, 45000, 'Analyst'),
(7369, 'John', 10, 20000, 'Clerk'),
(7499, 'Allen', 30, 30000, 'Salesman'),
(7521, 'Ward', 20, 25000, 'Salesman'),
(7698, 'Blake', 30, 40000, 'Manager'),
(7902, 'Ford', 20, 45000, 'Analyst'),
(7900, 'James', 10, 15000, 'Clerk'),
(7839, 'King', 30, 60000, 'Manager'),
(7654, 'Martin', 20, 30000, 'Salesman');


INSERT INTO Project2 VALUES
(101, 'Website', 10, 500000),
(102, 'Database', 20, 700000),
(103, 'AI System', 30, 900000),
(104, 'Mobile App', 10, 400000),
(105, 'Security System', 20, 800000),
(106, 'Cloud System', 30, 600000);


INSERT INTO Workin VALUES
(101, 7566, 15),
(101, 7369, 12),
(102, 7788, 20),
(102, 7902, 15),
(103, 7499, 12),
(103, 7839, 18),
(104, 7521, 8),
(104, 7900, 14),
(105, 7698, 16),
(105, 7654, 12),
(106, 7566, 20),
(106, 7788, 11);
*/

/*
Question 1
Get the details of the person having the minimum salary.

SELECT * FROM Emp3
WHERE salary = (SELECT MIN(salary) FROM Emp3);    

Question 2
Display the employee whose job title is same as that of employee 7566 and
 salary is more than the salary of employee 7788.
 
 
SELECT * FROM Emp3
WHERE job_title = (
	SELECT job_title 
    FROM Emp3 
    WHERE eno = 7566)
AND salary > (
	SELECT salary 
    FROM Emp3 
    WHERE eno = 7788);


Question 3
Find the minimum salary in each department.

SELECT dno, MIN(salary)
FROM Emp3
GROUP BY dno;


Question 4
Find the minimum salary in those departments whose minimum salary 
is greater than the minimum salary of department number 10.


SELECT dno, MIN(salary)
FROM Emp3
GROUP BY dno
HAVING MIN(salary) > (
    SELECT MIN(salary)
    FROM Emp3
    WHERE dno = 10
);

Question 5
Find the name, department number and salary of employees 
drawing minimum salary in that department.
 
SELECT name, dno, salary
FROM Emp3 e1
WHERE salary = (
    SELECT MIN(salary)
    FROM Emp3 e2
    WHERE e2.dno = e1.dno
);


Question 6
Find the salary of employees who are not 'Analyst' but get a salary 
less than or equal to any person employed as 'Analyst'.

SELECT salary
FROM Emp3
WHERE job_title <> 'Analyst'
AND salary <= SOME (
    SELECT salary
    FROM Emp3
    WHERE job_title = 'Analyst'
);

Question 7
Find the average salary in each department.
 
SELECT dno, AVG(salary)
FROM Emp3
GROUP BY dno;

Question 8
Find out the employee who draws 
a salary more than the average salary of all departments.
 
SELECT name, salary
FROM Emp3
WHERE salary > (
    SELECT AVG(salary)
    FROM Emp3
);

Question 9
Find the employee name, salary, department number and average 
salary of their department for those employees whose salary 
is more than the average salary of that department.
 

SELECT name, salary, dno,
       (SELECT AVG(salary)
        FROM Emp3 e2
        WHERE e2.dno = e1.dno) AS avg_salary
FROM Emp3 e1
WHERE salary > (
    SELECT AVG(salary)
    FROM Emp3 e3
    WHERE e3.dno = e1.dno
);

Question 10
Find the department number, name, job title and salary of those 
people who have the same job title and salary as those in department 10.


SELECT dno, name, job_title, salary
FROM Emp3
WHERE (job_title, salary) IN (
    SELECT job_title, salary
    FROM Emp3
    WHERE dno = 10
);

COMPLEX QUERIES

Q1. List the names of departments that control projects 
whose budget is greater than ___.

Step 1: Required Department table
CREATE TABLE Department (
    dno INT PRIMARY KEY,
    dname VARCHAR(30)
);

INSERT INTO Department VALUES
(10, 'Computer'),
(20, 'IT'),
(30, 'Mechanical');

Step 2: SQL Query  

SELECT dname
FROM Department
WHERE dno IN (
    SELECT control_dno
    FROM Project2
    WHERE budget > 500000
);

Q2. List the names of projects, controlled by department No __, 
whose budget is greater than at least one project controlled by department No __.
 
SELECT pname
FROM Project2
WHERE control_dno = 20
AND budget > SOME (
    SELECT budget
    FROM Project2
    WHERE control_dno = 10
);

Q3. List the details of the projects with second maximum budget.

SELECT *
FROM Project2
WHERE budget = (
    SELECT MAX(budget)
    FROM Project2
    WHERE budget < (
        SELECT MAX(budget)
        FROM Project2
    )
);

Question 4: List details of projects with third maximum budget.

 SELECT *
FROM Project2
WHERE budget = (
    SELECT MAX(budget)
    FROM Project2
    WHERE budget < (
        SELECT MAX(budget)
        FROM Project2
        WHERE budget < (
            SELECT MAX(budget)
            FROM Project2
        )
    )
);
 
 Question 5: List names of employees working on some projects that 
 employee number 7566 is working on.
 
 SELECT name
FROM Emp3
WHERE eno IN (
    SELECT eno
    FROM Workin
    WHERE pno IN (
        SELECT pno
        FROM Workin
        WHERE eno = 7566
    )
)
AND eno <> 7566;
 
Question 6 : List names of employees who do not work on any project that employee
 number 7566 is working on.  
  
 SELECT name
FROM Emp3
WHERE eno NOT IN (
    SELECT eno
    FROM Workin
    WHERE pno IN (
        SELECT pno
        FROM Workin
        WHERE eno = 7566
    )
);
 
Question 7: List names of employees who do not work on any project controlled 
  by the 'IT' department.
 
 SELECT name
FROM Emp3
WHERE eno NOT IN (
    SELECT eno
    FROM Workin
    WHERE pno IN (
        SELECT pno
        FROM Project2
        WHERE control_dno = 20
    )
);
 
 Question 8: List names of projects along with controlling department name, 
 for projects which have at least 2 employees working on them.
 
 SELECT P.pname, D.dname
FROM Project2 P
JOIN Department D
ON P.control_dno = D.dno
WHERE P.pno IN (
    SELECT pno
    FROM Workin
    GROUP BY pno
    HAVING COUNT(eno) >= 2
);
 
 Question 9: List names of employees who worked for more than 10 hours on at 
 least one project controlled by the 'IT' department.
 
 SELECT name
FROM Emp3
WHERE eno IN (
    SELECT eno
    FROM Workin
    WHERE no_of_hours > 10
    AND pno IN (
        SELECT pno
        FROM Project2
        WHERE control_dno = 20
    )
);
 
 Question 10: List names of employees who are males and earning the maximum 
 salary in their department.
 
  Step 1: Add gender column
ALTER TABLE Emp3 ADD gender VARCHAR(10);
 
  Step 2: Gender values insert
UPDATE Emp3 SET gender = 'Male' WHERE eno = 7566;
UPDATE Emp3 SET gender = 'Male' WHERE eno = 7788;
UPDATE Emp3 SET gender = 'Male' WHERE eno = 7369;
UPDATE Emp3 SET gender = 'Female' WHERE eno = 7499;
UPDATE Emp3 SET gender = 'Female' WHERE eno = 7521;
UPDATE Emp3 SET gender = 'Male' WHERE eno = 7698;
UPDATE Emp3 SET gender = 'Male' WHERE eno = 7902;
UPDATE Emp3 SET gender = 'Female' WHERE eno = 7900;
UPDATE Emp3 SET gender = 'Male' WHERE eno = 7839;
UPDATE Emp3 SET gender = 'Female' WHERE eno = 7654;
 
SELECT name,
FROM Emp3 E
WHERE gender = 'Male'
AND salary = (
    SELECT MAX(salary)
    FROM Emp3
    WHERE dno = E.dno
); 

 
 Question 11: List names of employees who work in the same department as 'Smith'.
 
 
 SELECT name
FROM Emp3
WHERE dno = (
    SELECT dno
    FROM Emp3
    WHERE name = 'Smith'
)
AND name <> 'Smith';
 
Question 12 : List names of employees who do not live in Pune or Mumbai. 
 
 Step 1: Add city column
 
 
ALTER TABLE Emp3
ADD COLUMN city VARCHAR(30); 

Step 2: Sample city values   

UPDATE Emp3 SET city = 'Pune' WHERE eno = 7566;
UPDATE Emp3 SET city = 'Mumbai' WHERE eno = 7788;
UPDATE Emp3 SET city = 'Nashik' WHERE eno = 7369;
UPDATE Emp3 SET city = 'Pune' WHERE eno = 7499;
UPDATE Emp3 SET city = 'Nagpur' WHERE eno = 7521;
UPDATE Emp3 SET city = 'Mumbai' WHERE eno = 7698;
UPDATE Emp3 SET city = 'Nashik' WHERE eno = 7902;
UPDATE Emp3 SET city = 'Pune' WHERE eno = 7900;
UPDATE Emp3 SET city = 'Nagpur' WHERE eno = 7839;
UPDATE Emp3 SET city = 'Mumbai' WHERE eno = 7654;

Step 3: SQL Query   

SELECT name
FROM Emp3
WHERE city NOT IN ('Pune', 'Mumbai');
 

Question 13 : Get names of employees who are working on all projects.


SELECT name
FROM Emp3 E
WHERE NOT EXISTS (
    SELECT *
    FROM Project2 P
    WHERE NOT EXISTS (
        SELECT *
        FROM Workin W
        WHERE W.eno = E.eno
        AND W.pno = P.pno
    )
);

Question 14 : Give names of projects which are currently not being worked upon.


SELECT pname
FROM Project2
WHERE pno NOT IN (
    SELECT pno
    FROM Workin
);

Set B

Step 1: Create Customer table
CREATE TABLE Customer3 (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(30),
    city VARCHAR(30)
);

Step 2: Create Branch table
CREATE TABLE Branch3 (
    branch_name VARCHAR(30) PRIMARY KEY,
    city VARCHAR(30)
);

Step 3: Create Loan table
CREATE TABLE Loan4 (
    loan_no INT PRIMARY KEY,
    customer_id INT,
    branch_name VARCHAR(30),
    loan_amt DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES Customer3(customer_id),
    FOREIGN KEY (branch_name) REFERENCES Branch3(branch_name)
);

Step 4: Create Account tablez
CREATE TABLE Account4 (
    account_no INT PRIMARY KEY,
    customer_id INT,
    branch_name VARCHAR(30),
    account_type VARCHAR(20),
    FOREIGN KEY (customer_id) REFERENCES Customer3(customer_id),
    FOREIGN KEY (branch_name) REFERENCES Branch3(branch_name)
);


INSERT INTO Customer3 VALUES
(1, 'Asha', 'Pune'),
(2, 'Rahul', 'Mumbai'),
(3, 'Neha', 'Pimpri'),
(4, 'Amit', 'Nagar'),
(5, 'Priya', 'Pune'),
(6, 'Kiran', 'Nashik'),
(7, 'Sneha', 'Pimpri'),
(8, 'Rohan', 'Nagar'),
(9, 'Tara', 'Nagpur');


INSERT INTO Branch3 VALUES
('Pune', 'Pune'),
('Mumbai', 'Mumbai'),
('Pimpri', 'Pimpri'),
('Nagar', 'Nagar');

INSERT INTO Loan4 VALUES
(501, 1, 'Pune', 15000),
(502, 2, 'Mumbai', 9000),
(503, 3, 'Pimpri', 20000),
(504, 4, 'Nagar', 12000),
(505, 5, 'Pimpri', 8000),
(506, 6, 'Nagar', 25000),
(507, 7, 'Pimpri', 11000),
(508, 8, 'Pune', 7000);


INSERT INTO Account4 VALUES
(1001, 1, 'Pune', 'Saving'),
(1002, 2, 'Mumbai', 'Current'),
(1003, 3, 'Pimpri', 'Saving'),
(1004, 5, 'Pimpri', 'Current'),
(1005, 6, 'Nagar', 'Saving'),
(1006, 8, 'Pune', 'Saving'),
(1007, 7, 'Pimpri', 'Saving'),
(1008, 9, 'Pune', 'Saving');

Question 1: Find out customer names having loan amount greater than 10000.

 SELECT C.customer_name
FROM Customer3 C
JOIN Loan4 L
ON C.customer_id = L.customer_id
WHERE L.loan_amt > 10000;
 
 Q2. Select customers having account but not loan.


SELECT C.customer_name
FROM Customer3 C
JOIN Account4 A
ON C.customer_id = A.customer_id
WHERE C.customer_id NOT IN (
    SELECT customer_id
    FROM Loan4
);

Q3. Select customers having account as well as loan.

SELECT C.customer_name
FROM Customer3 C
WHERE C.customer_id IN (
    SELECT customer_id FROM Account4
)
AND C.customer_id IN (
    SELECT customer_id FROM Loan4
);

Q4. Find out customer names having loan at 'Pimpri' branch.

SELECT C.customer_name
FROM Customer3 C
JOIN Loan4 L
ON C.customer_id = L.customer_id
WHERE L.branch_name = 'Pimpri';

Q5. Find out customer names having Saving account.
 
SELECT C.customer_name
FROM Customer3 C
JOIN Account4 A
ON C.customer_id = A.customer_id
WHERE A.account_type = 'Saving';

Q6. Find out the total loan amount at Nagar Branch.
 
SELECT SUM(loan_amt) AS total_loan_amount
FROM Loan4
WHERE branch_name = 'Nagar';

Q7. List the names of customers who have taken loan from the branch in the 
same city they live.

SELECT C.customer_name
FROM Customer3 C
JOIN Loan4 L
ON C.customer_id = L.customer_id
JOIN Branch3 B
ON L.branch_name = B.branch_name
WHERE C.city = B.city;

Set B – Student Competition Database

Step 1: Create Student Table
 
CREATE TABLE Student3 (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(30),
    class VARCHAR(10)
);

Step 2: Create Competition Table
 
CREATE TABLE Competition3 (
    competition_id INT PRIMARY KEY,
    competition_name VARCHAR(40),
    competition_type VARCHAR(20)
);

Step 3: Create Participation Table

CREATE TABLE Participation (
    student_id INT,
    competition_id INT,
    year INT,
    `rank` INT,
    FOREIGN KEY (student_id) REFERENCES Student3(student_id),
    FOREIGN KEY (competition_id) REFERENCES Competition3(competition_id)
);

Step 1: Insert Student Records

INSERT INTO Student3 VALUES
(1, 'Asha', '10th'),
(2, 'Rahul', '10th'),
(3, 'Neha', '9th'),
(4, 'Amit', '9th'),
(5, 'Priya', '10th');

Step 2: Insert Competition Records

INSERT INTO Competition3 VALUES
(101, 'Running Race', 'Sports'),
(102, 'Long Jump', 'Sports'),
(103, 'Chess', 'Sports'),
(104, 'Debate', 'Literary');

Step 3: Insert Participation Records

INSERT INTO Participation VALUES
(1, 101, 1998, 1),
(2, 101, 1999, 1),
(3, 101, 2005, 1),
(5, 101, 2003, 1),
(4, 101, 2001, 2),
(1, 102, 2000, 1),
(2, 102, 2002, 2),
(1, 103, 2001, 1),
(2, 103, 2002, 1),
(3, 103, 2003, 2),
(1, 104, 2004, 2),
(4, 104, 2005, 1);

Q1. List out all the competitions held in the school.

SELECT competition_name
FROM Competition3;

Q2. List the names of all the students who have secured 1st rank in running 
race from 1995 to 2005.

SELECT S.student_name
FROM Student3 S
JOIN Participation P
ON S.student_id = P.student_id
JOIN Competition3 C
ON P.competition_id = C.competition_id
WHERE C.competition_name = 'Running Race'
AND P.rank = 1
AND P.year BETWEEN 1995 AND 2005;

Q3. Give the name of a student who has won maximum number of competitions.


SELECT S.student_name
FROM Student3 S
JOIN Participation P
ON S.student_id = P.student_id
WHERE P.rank = 1
GROUP BY S.student_id, S.student_name
ORDER BY COUNT(*) DESC
LIMIT 1;

Q4. Find out the total number of competitions organized in the school for 
competition type 'sports'.

SELECT COUNT(*) AS total_competitions
FROM Competition3
WHERE competition_type = 'Sports';

Q5. Find out the details of students participating in different competitions.
*/
SELECT S.student_id,
       S.student_name,
       S.class,
       C.competition_name,
       P.year,
       P.rank
FROM Student3 S
JOIN Participation P
ON S.student_id = P.student_id
JOIN Competition3 C
ON P.competition_id = C.competition_id;













