SHOW DATABASES
USE techforallwithpriya
SELECT database()
CREATE TABLE employee(
	EID INT AUTO_INCREMENT ,
    FirstName varchar(50) NOT NULL,
    LastName varchar(50) NOT NULL,
    Age INT NOT NULL,
    salary INT NOT NULL,
    Location varchar(50) NOT NULL,
    PRIMARY KEY(EID)
    );

SHOW TABLES
DESC employees
DROP TABLE employees
DROP TABLE employee

INSERT INTO employee(FirstName , LastName , Age , Salary , Location)VALUES("Ashutosh" , "kumar" , 20 , 860000 , "Bengaluru");
INSERT INTO employee(FirstName , LastName , Age , Salary , Location)VALUES("Ashu" , "kumar" , 20 , 800000 , "Gurugram");
INSERT INTO employee(FirstName , LastName , Age , Salary , Location)VALUES("Aryant" , "kumar" , 20 , 600000 , "Noida");
INSERT INTO employee(FirstName , LastName , Age , Salary , Location)VALUES("Akshat" , "kumar" , 20 , 400000 , "Bengaluru");
INSERT INTO employee(FirstName , LastName , Age , Salary , Location)VALUES("Somel" , "kumar" , 20 , 300000 , "Bhubaneshwar");
INSERT INTO employee(FirstName , LastName , Age , Salary , Location)VALUES("Rohit" , "kumar" , 20 , 800000 , "kolkata");
INSERT INTO employee(FirstName , LastName , Age , Salary , Location)VALUES("Mohit" , "saw" , 20 , 400000 , "Kolkata");

SELECT * FROM employee

-- This is a single line comment 
/* 
--- multiline comment 
*/

-- Give me the employee details having salary more than 1 , 00, 000 
SELECT * FROM employee WHERE salary >100000

SELECT FirstName , LastName FROM employee 
Where Salary > 600000

-- Give me the records of the employee having age more than 19 .
-- Data Retrival .

SELECT * FROM employee
 WHERE Age > 19;

-- updaate the last name of Rohit  with Dutta 
UPDATE employee SET LastName = "Dutta"
WHERE EID = 6

select * FROM employee

SHOW DATABASES



















