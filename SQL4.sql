create database win_fun
use win_fun 
create table ineuron_students(
student_id int ,
student_batch varchar(40),
student_name varchar(40),
student_stream varchar(30),
student_marks int,
student_mail_id varchar(50));

insert into ineuron_students value(101, 'fsda ','Akshat','CSE','86','Akshat@gmail.com'),
(102, 'fsda ','Aryant','CSEAIML','86','Aryant@gmail.com'),
(103, 'fsda ','Ashu','CSEDS','84','Ashu@gmail.com'),
(104, 'fsda ','Ajay','CSE','83','Ajay@gmail.com'),
(105, 'fsda ','Ashish','CSEDS','83','Ashish@gmail.com'),
(106, 'fsba ','Anshu','CSEDS','82','Anshu@gmail.com'),
(107, 'fsba ','Rahul','CSEDS','87','Rahul@gmail.com'),
(108, 'fsba ','sagar','CSEDS','88','sagar@gmail.com'),
(109, 'fsba ','Rohit','CSEDS','89','Rohit@gmail.com'),
(110, 'fsba ','Mohit','CSEDS','80','Mohit@gmail.com'),
(111, 'fsba ','Badri','CSEDS','80','Badri@gmail.com'),
(112, 'fsba ','Ankita','CSEDS','88','Ankita@gmail.com'),
(113, 'fsba ','Ankit','CSEDS','87','Ankit@gmail.com'),
(114, 'fsds ','Anhubhav','CSEDS','86','Anhubhav@gmail.com'),
(115, 'fsds ','Aqsa','CSEDS','85','Aqsa@gmail.com'),
(116, 'fsds ','Ashutosh','CSEDS','84','ashutoshkr2154@gmail.com'),
(117, 'fsds ','Baishnabi','CSEDS','82','Baishnabi2150@gmail.com'),
(118, 'fsds ','Chinmay','CSEDS','81','Chinmay@gmail.com'),
(119, 'fsds ','Bijay','CSEDS','80','Bijay@gmail.com');
select * from ineuron_students 

select student_batch, sum(student_marks)from ineuron_students group by student_batch 
select student_batch ,min(student_marks) from ineuron_students group by student_batch 
select student_batch , max(student_marks) from ineuron_students group by student_batch 
select student_batch , avg(student_marks) from ineuron_students group by student_batch 
select count(student_batch) from ineuron_students
select count(distinct student_batch ) from ineuron_students 
select student_batch , count(*) from ineuron_students group by student_batch


select student_name from ineuron_students where student_marks in
(select max(student_marks) from ineuron_students where student_batch ='fsds')

select * from ineuron_students

select student_name from ineuron_students where student_marks in 
(select max(student_marks) from ineuron_students where student_batch = 'fsba')


SELECT student_name 
FROM ineuron_students 
WHERE student_marks IN 
    (SELECT MAX(student_marks) 
     FROM ineuron_students 
     WHERE student_batch = 'fsba');

select * from ineuron_students 

select * from ineuron_students where student_batch = 'fsda' order by student_marks desc limit 1,1 ;

select * from ineuron_students where student_batch ='fsda'

select * from ineuron_students where student_batch = 'fsda' order by student_marks desc limit 1 , 2;

select * from ineuron_students where student_batch = 'fsda' order by student_marks desc limit  3, 3
select * from ineuron_students where student_batch = 'fsda' order by student_marks desc limit 3

select * from ineuron_students where students_marks = (
select min(student_marks)from 
(select student_marks from students 
where student_batch = 'fdsa'
order by student_marks desc
limit 3) as top); 

select student_marks from ineuron_students 
where student_batch = 'fdsa'


SELECT student_marks FROM ineuron_students WHERE student_batch = 'fdsa' LIMIT 0, 1000;
SELECT * FROM ineuron_students WHERE student_batch = 'fsba';


drop table ineuron_students 

select * from ineuron_students 

select student_id , student_batch , student_stream , student_marks , 
row_number() over(order by student_marks) as 'row_number' from ineuron_students

select student_id , student_batch , student_stream,student_marks ,
row_number() over(partition by student_batch order by student_marks )as 'row_number'
from ineuron_students

select * from (select student_id , student_batch , student_stream , student_marks ,
row_number() over (partition by student_batch order by student_marks )as 'row_num'
from ineuron_students )as test where row_num = 1

select student_id ,student_batch , student_stream , student_marks,
row_number() over(partition by student_batch order by student_marks desc)
as 'row_num' from ineuron_students

select student_id ,student_batch , student_stream , student_marks,
rank() over (order by student_marks desc) as 'row_rank'
from ineuron_students 

select student_id , student_batch , student_stream , student_marks, 
row_number() over(order by student_marks desc)as 'row_number',
rank() over(order by student_marks desc) as 'row_rank'
from ineuron_students 

select * from (select student_id , student_batch ,student_stream , student_marks,
row_number() over(partition by student_batch  order by student_marks desc )as 'row_number',
rank() over(partition by student_batch order by student_marks desc )as 'row_rank'
from ineuron_students) as test where row_rank = 1


select student_id , student_batch , student_stream , student_marks,
row_number() over (order by student_marks desc )as 'row_number',
rank() over(order by student_marks desc ) as 'row_rank'
from ineuron_students 

select student_id , student_batch , student_stream , student_marks, 
row_number() over (order by student_marks desc )as 'row_number',
rank() over(order by student_marks desc ) as 'row_rank',
dense_rank() over (order by student_marks desc )as 'dense_rank'
from ineuron_students


select * from (select student_id , student_batch , student_stream , student_marks,
row_number() over (partition by student_batch order by student_marks desc) as 'row_number',
rank() over(partition by student_batch order by student_marks desc )as 'row_rank',
dense_rank() over (partition by student_batch order by student_marks desc )as 'dense_rank'
from ineuron_students) as test where 'dense_rank' = 2


























































































































































