-- For each location ,  what is the count of each employee and  average salary of employees on those location 
SELECT * FROM Employee
/* 
Location 	Total 	Avg Salary 
Bangaluru	2		(20000+150000)/2
Grugram		1	 	100000
London 		1		300000
Noida 		1		70000
Delhi 		1		90000
*/

SELECT Location , COUNT(Location) as Total , AVG(Salary) as AVG_Salary 
FROM Employee 
GROUP BY Location 

-- For each location , what is the count of each employee and average salary of the employee in those location 
-- But , also display firstname and lastname coressponding to each record 

SELECT Location , COUNT(Location) as Total , AVG(Salary) as Avg_Salary 
From Employee 
GROUP BY Location 

SELECT Location ,FirstName , LastName, COUNT(Location) as Total , AVG(Salary) as Avg_Salary 
FROM Employee
GROUP BY Location , FirstName , LastName 



SELECT  FirstName, LastName , Employee.Location , Total , Avg_Salary 
FROM Employee 
JOIN
(SELECT Location , COUNT(Location) as Total , AVG(Salary) as AVG_Salary
FROM Employee
GROUP BY Location ) AS temp 
ON Employee.Location = temp.Location

-- Optimize the above querries via window functions 
SELECT FirstName , LastName , Location, 
COUNT(Location) OVER (PARTITION BY Location) AS Total ,
AVG(Salary) OVER (PARTITION BY Location) AS AVG_Salary
FROM Employee 

INSERT INTO employee(FirstName , LastName , Age , Salary , Location ) VALUES ("Jeevan" ,"Hedge" , 27 , 200000, "Noida");
INSERT INTO employee(FirstName , LastName , Age , Salary , Location ) VALUES ("Sidish" , "Kumar" , 25 , 200000,"Bengaluru");


SELECT * FROM employee

-- Interview Question :
-- DIFFERENCE BETWEEN ROW_NUMBER() VS RANK() VS DENSE_RANK()
-- IF there is no duplicate entries in your data , then ROW_NUMBER() , RANK() ,DENSE_RANK() Will work exactly same . 
 
SELECT FirstName , LastName , Salary , 
ROW_NUMBER () OVER (ORDER BY Salary DESC) AS priority_Emp
FROM Employee 

SELECT FirstName , LastName , Salary , 
RANK() OVER (ORDER BY salary DESC) AS Priority_Emp
FROM Employee

SELECT FirstName , LastName , Salary , 
DENSE_RANK() OVER (ORDER BY Salary DESC) AS priority_Emp
From Employee
 
 -- Give the record of the employee having the second highest salary.
 
SELECT * FROM 
(SELECT FirstName , LastName , Salary ,
DENSE_RANK() OVER (ORDER BY Salary DESC) AS priority_Emp
FROM Employee) as temp 
WHERE priority_Emp = 2 
 
 -- Give me the first employee having the second highest salary 
SELECT * FROM 
(SELECT FirstName , LastName , Salary ,
ROW_NUMBER() OVER (ORDER BY Salary DESC) AS Priority_Emp 
FROM Employee) as temp 
WHERE Priority_Emp = 2 
 
-- Specify the details of highest salary people in each location 
SELECT * FROM 
(SELECT FirstName , LastName , Salary, Location,
ROW_NUMBER() OVER (PARTITION BY Location ORDER BY Salary DESC) AS Priority_Emp
FROM Employee) as temp 
WHERE Priority_Emp =  1 
 
SELECT FirstName , LastName , Salary, Location,
ROW_NUMBER() OVER (PARTITION BY Location ORDER BY Salary DESC) AS Priority_Emp
FROM Employee
 
 
 
 
 
 
 
 