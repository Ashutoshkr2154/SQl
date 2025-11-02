SHOW DATABASES 
USE techforallwithpriya
SHOW TABLES 
SELECT * FROM learners 
-- Count of the number of students who joined the course via LinkedIn , YouTube,Community 
SELECT SourceOfJoining, Location, COUNT(*) AS num_of_students 
FROM Learners 
GROUP BY SourceOfJoining, Location;

-- Groupping via Sourceofjoining and the location 
SELECT SourceOfJoining  ,COUNT(*) as num_of_students 
FROM Learners 
GROUP BY SourceOfJoining 

-- Corresponding to each course , how many students have enrolled 
SELECT SelectedCourses , COUNT(*) AS num_of_students 
FROM Learners 
GROUP BY SelectedCourses;

SELECT * FROM courses 

-- corresponding to individual source of joining , give the maximum years of experience any person holds?   

SELECT SourceOfJoining ,MAX(YearsOfExperience ) as max_years_exp 
FROM Learners 
GROUP BY SourceOfJoining 

-- Corresponding to individual Source of joining , give the minimum years of expericence 

SELECT SourceOfJoining , MIN(YearsOfExperience) as min_years_exp
FROM Learners 
GROUP BY SourceOfJoining 

-- Corresponding to indivisual Source of Joining , give the average experience any person holds ?
SELECT SourceOfJoining , AVG(YearsOfExperience) as avg_years_exp 
FROM Learners 
GROUP BY SourceOfJoining 

-- Corresponding to indivisual Source of Joining , give the summation experience any person holds ?
SELECT SourceOfJoining , SUM(YearsOfExperience) as sum_years_exp 
FROM Learners 
GROUP BY SourceOfJoining 

-- Display the records of those learners who have joined the course via linkdin , Youtube , community .

-- Filteration is required on aggeration .
-- after group by apply having clause 

SELECT SourceOfJoining , COUNT(*) AS num_of_students
FROM Learners 
GROUP BY SourceOfJoining
HAVING num_of_students>1 ;

-- Insert two more enrollements in the learners table 
-- Display the count of those students who joined vai linkedin 


INSERT INTO Learners (LearnerFirstName,LearnerLastName,LearnerEmailID,LearnerEnrollmentDate,SelectedCourses,YearsOfExperience,LearnerCompany,SourceOfJoining,Batch_Start_Date,Location) VALUES ('Kaneesha','Mishra', 'Kanishamishra8743@gamil.com' , '2024-01-10 09:00;00' , 1, 4,'"', 'Google' , '2024-02-29 08:00:00','Bengaluru');
INSERT INTO Learners (LearnerFirstName,LearnerLastName,LearnerEmailID,LearnerEnrollmentDate,SelectedCourses ,YearsOfExperience,LearnerCompany,SourceOfJoining,Batch_start_Date,Location) VALUES('Sidhish' , 'Kumar' ,'sidishkr@gmail.com' , '2024-01-10 09:00;00', 1 , 4 , "Amazon" ,'LinkedIn' ,  '2024-02-29 08:00:00','Grugram');

SELECT * FROM Learners 


SELECT SourceOfJoining , COUNT(*) AS num_of_students
FROM learners 
GROUP BY SourceOfJoining 
HAVING num_of_students>2;

-- Display the count of these students who joined via LinkedIn
SELECT SourceOfJoining , COUNT(*) AS num_of_students 
FROM Learners 
GROUP BY SourceOfJoining
HAVING SourceOfJoining = "LinkedIn" ;

-- Display the count of these students who joined via Youtube 
SELECT SourceOfJoining , COUNT(*) AS num_of_students
FROM Learners 
GROUP BY SourceOfJoining
HAVING SourceOfJoining = "Youtube";

-- Display the course which doesnot include "Excel"
SELECT * FROM Courses
WHERE CourseName  NOT LIKE "%Excel%"

-- Display the records of those students who have less than 4 years of experience and Source of joining "Youtube ".
-- and location is chennai.

-- Multiple constraints and all of them should be staisfied, then  go for AND Operations .and

SELECT * FROM Learners 
WHERE YearsOfExperience < 4 AND SourceOfJoining = "YouTube" AND Location = "Chennai" 

-- Dispaly the records of those students who have years of exeperience between 1 and 3 years .

SELECT * FROM Learners 
WHERE YearsOfExperience BETWEEN 1 AND 4 
-- HERE 4 is inclusive .

-- Display the records of those students who have less than 4 years of Experience 
-- or Source of joining is youtube or location is chennai
-- Multiple constraints and any one of them should be satisfied then , go for OR operator in SQL 

SELECT * FROM Learners 
WHERE YearsOFExperience < 4 OR SourceOfJoining  = "YouTube" OR Location = "Chennai"

-- Alter is a DDL Command 
-- Alter command in SQL 
DESC employee 
ALTER TABLE employee ADD column jobPosition varchar(50)

ALTER TABLE employee MODIFY column FirstName varchar(40)
-- ALTER TABLE employee DROP PRIMARY KEY (EID)

ALTER TABLE employee DROP column jobPosition 

-- TRUNCATE in SQL.
-- DELETE VS TRUNCATE command in SQL -> Research 

--  DATATYPES in SQL --> DECIMAL 
DESC Courses 
-- IMPLICIT TYPECASTING 
INSERT INTO Courses( CourseName,Course_duration_months , CourseFee) Values ("Foundations of Machine learning", 3.5 , 4999);
SELECT * FROM Courses 

CREATE TABLE Course_Update(
CourseID INT AUTO_INCREMENT, 
CourseName varchar(50) NOT NULL, 
CourseDuration_Months DECIMAL(3, 1)  NOT NULL, 
CourseFee INT NOT NULL , 
PRIMARY KEY(CourseID))

INSERT INTO Course_Update(CourseName , CourseDuration_Months , CourseFee) Values("The Complete Excel MAstery" , 3, 3999);
INSERT INTO Course_Update(CourseName , CourseDuration_Months , CourseFee)Values("DSA For interview prepration ", 2 , 4999);
INSERT INTO Course_Update(CourseName , CourseDuration_Months, CourseFee)Values("SQL Bootcamp" , 1 , 2999);
INSERT INTO Course_Update(CourseName , CourseDuration_Months, CourseFee)Values("Foundations of Machine learning" , 3.5 , 4999);

 SELECT * FROM Course_Update 

DROP TABLE Course_Update 

CREATE TABLE Course_Update (
courseID INT AUTO_INCREMENT, 
courseName varchar(50) NOT NULL , 
courseDuration_Months DECIMAL(3,1) NOT NULL,
CourseFee INT NOT NULL , 
Changed_at TIMESTAMP DEFAULT NOW(),
PRIMARY KEY(COURSEID)) 

SELECT * FROM Course_Update 
INSERT INTO Course_Update(CourseName , CourseDuration_Months , CourseFee) VAlUES ("Statistics for Data Science " , 1.5 ,1999)

-- UPDATE the courseFees of SQL BootCamp to 3999 .
UPDATE Course_Update SET CourseFee = 3999 
WHERE CourseId = 3 

SELECT * FROM Course_Update 

DROP TABLE Course_Update 

CREATE TABLE Course_Update(
CourseID INT AUTO_INCREMENT , 
CourseName varchar(50) NOT NULL , 
CourseDuration_Months DECIMAL (3 , 1)NOT NULL,
CourseFee INT NOT NULL , 
Changed_at TIMESTAMP DEFAULT NOW() ON UPDATE NOW(),
PRIMARY KEY(CourseID))
