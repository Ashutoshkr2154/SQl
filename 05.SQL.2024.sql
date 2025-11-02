-- 	course id , course name , enrollment count 
SELECT * FROM course_update 

-- CASE STATEMENT IN SQL .
-- Create a new column named "CourseFeeStatus"
/* 
	CourseFee > 3999 -> Expensive course 
    CourseFee > 1499 -> Moderate Course 
    ELSE -> Cheap Course 
*/

SELECT  CourseID , CourseName , CourseFee,
	CASE 
		WHEN CourseFee > 3999 THEN 'EXPENSIVE Course'
        WHEN CourseFee > 1499 THEN 'Moderate Course'
		ELSE 'Cheap Course'
	END AS CourseFeeStatus 
FROM course_
