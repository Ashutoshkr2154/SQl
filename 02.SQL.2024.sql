USE techforallwithpriya
SHOW DATABASES
SHOW TABLES
SELECT * FROM employee
DELETE FROM employee WHERE EID = 8;

-- Create a table by the name of courses having feild named
-- "CourseID" , "CourseName" , "Course_duration_months" , "CourseFee".

CREATE TABLE Courses(
CourseId INT AUTO_INCREMENT,
CourseName VARCHAR(50) NOT NULL,
Course_duration_months INT NOT NULL,
CourseFee INT NOT NULL,
PRIMARY KEY (CourseId)
);

SHOW TABLES
SELECT * FROM COURSES

DESC Courses

-- INSERT  the course details iside the table named Courses .
-- "The complete Excel Mastery course " 3 , 1499 
-- "DSA for Interview prepration" , 2 , 4999
-- "SQL Bootcamp" , 1 , 2999

INSERT INTO Courses (CourseId ,CourseName ,Course_duration_months , CourseFee)VALUES (01 , "The complete Excel Mastery course " , 3, 1499 );
INSERT INTO Courses (CourseId ,CourseName ,Course_duration_months , CourseFee)VALUES (02 , "DSA for Interview prepration " , 2, 4999 );
INSERT INTO Courses (CourseId ,CourseName ,Course_duration_months , CourseFee)VALUES (03 , "SQL Bootcamp" , 1, 2999 );

SHOW TABLES 

SELECT * FROM Courses
CREATE TABLE Learners (
    Learner_id INT AUTO_INCREMENT,
    LearnerFirstName VARCHAR(50) NOT NULL,
    LearnerLastName VARCHAR(50) NOT NULL,
    LearnerEmailID VARCHAR(50),
    LearnerEnrollmentDate TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    SelectedCourses INT NOT NULL,
    YearsOfExperience INT NOT NULL,
    LearnerCompany VARCHAR(50),
    SourceOfJoining VARCHAR(50) NOT NULL,
    Batch_Start_Date TIMESTAMP NOT NULL,
    Location VARCHAR(50) NOT NULL,
    PRIMARY KEY (Learner_id),
    UNIQUE KEY (LearnerEmailID),
    FOREIGN KEY (SelectedCourses) REFERENCES Courses(CourseId)
);

SELECT * FROM Learners

DESC learners

-- Insert the learners details in the Learners table .
-- Batch start date '1' - '2024-02-29'
-- Batch start date '2' - '2024-01-16'
-- Batch start date '3' - '2024-03-25'


INSERT INTO Learners (LearnerFirstName,LearnerLastName,LearnerEmailID,LearnerEnrollmentDate,SelectedCourses,YearsOfExperience,LearnerCompany,SourceOfJoining,Batch_Start_Date,Location
) VALUES 
    
    
    
	('Akhil' , 'George' , 'akhil.george.8743@gamil.com' , '2024-01-10 09:00;00' , 1, 4,'TechCrop', 'LinkedIn' , '2024-02-29 08:00:00' , 'Bhubaneswar');
    ('Rishikesh' , 'Joshi','carjkop@gmail.com','2024-01-10 09:00;00' , 1, 4,'TechCrop', 'LinkedIn' , '2024-02-29 08:00:00' , 'Banglore');
    ('Madhuram' , 'Ravichandran' , 'ravichandran.madhur@gmail.com','2024-01-10 09:00;00' , 1, 4,'TechCrop', 'LinkedIn' , '2024-02-29 08:00:00' , 'Bhubaneswar');
    ('Jeevan','Hegde' , 'jeevanhegde@yahoo.co.in','2024-01-10 09:00;00' , 1, 4,'TechCrop', 'LinkedIn' , '2024-02-29 08:00:00' , 'Bhubaneswar');
    ('Sidhish','kumar','sidishkumar@gamil.com' ,'2024-01-10 09:00;00' , 1, 4,'TechCrop', 'LinkedIn' , '2024-02-29 08:00:00' , 'Bhubaneswar');
    ('Naga Sai' ,'Sreedhar' , 'saisreedhar200@gmail.com','2024-01-10 09:00;00' , 1, 4,'TechCrop', 'LinkedIn' , '2024-02-29 08:00:00' , 'Bhubaneswar');

    ('Ashu', 'Kumar', 'ashukr2154@gmail.com', '2024-01-10 09:00:00', 1, 5, 'TechCrop', 'LinkedIn', '2024-02-29 09:00:00', 'Bhubaneswar');
SELECT * FROM Learners

-- Data Analysis [Employee , Course , Learners]
-- 1.  Give me the record of the employees getting highest salary

SELECT * FROM employee
ORDER BY Salary DESC
LIMIT 1 

SELECT * FROM employee
WHERE Salary = (
	SELECT MAX(Salary)
    FROM employee
    );

SELECT * FROM employee

-- 2 . Give me the record of the employee getting highest salary and age is bigger than 19 .

SELECT * FROM employee 
WHERE age > 19 
ORDER BY Salary DESC 
LIMIT 1 

-- 3. Display the number of enrollement in the website of techforallwithpriya .

SELECT COUNT(*) as num_of_enrollements
FROM Learners

-- 4. Display the number of enrollements for the courseid = 3[SQL Boot Camp]

SELECT COUNT(*) AS num_of_learners_SQL
FROM Learners
WHERE SelectedCourses = 3 ;

-- 5. Count the number of learners enrollements in the month of Jan-21

SELECT COUNT(*) FROM Learners_
WHERE LearnerEnrollmentDate LIKE '%-01-%'

-- 6. Update the Jeevan data with years of exprience as 1 and learner company as 'Amazon'.
UPDATE Learners
SET YearsOfExperience = 1, LearnerCompany = 'Amazon'
WHERE Learner_id = 4;


SELECT * FROM Learners

-- 7. Count the number of companies where learner currently doing their job 
SELECT COUNT (LearnerCompany) FROM Learners

-- Count -> count the non null entries 
-- Unique count of the companies 

SELECT COUNT(DISTINCT LearnerCompany) as distinct_companies From Learners

-- Count the number of learners enrolled in the month of jan- 21 
SELECT COUNT(*) as num_learners_jan FROM Learners
WHERE LearnerEnrollmentDate LIKE '%-01-21%'

