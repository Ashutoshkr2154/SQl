create database pw ;
use pw ;
## DDL Commands 
## CREATE 
create table Courses(
Course_Id  char(10),
Course_name Varchar(30) ,
 Mode_of_delivery Varchar(10) ,
 Students_Intake int ,
 Faculty Varchar(10));
## Drop Tables . 
drop table Courses;

Create table Courses(
Course_Id char(10),
Course_name Varchar(30),
Mode_of_delivery Varchar(10),
Students_Intake int ,
Faculty Varchar(10));
## Drop the databases 
Drop database ;

## Alter 
Alter table Courses change column Mode_of_delivery Delivery_Mode varchar (10) 
Alter table Courses Change Faculty  
select * from Courses

Alter table Courses add column Location varchar(20);
Alter table Courses drop column Location ;
Alter table Courses rename to Pw_Courses;

use pw ;
create table Courses
(Course_Id char(10) unique, 
Course_name Varchar(30), 
Mode_of_delivery Varchar(10),
Student_Intake int , 
Faculty varchar(30));

select * from courses ;

Alter table Courses Change column Mode_of_delivery Delivery_Mode Varchar(10);
Alter table Courses Change Faculty Faculty varchar(25);

insert into Courses values 
("Pw101" , "Data Analytics" , "Recorded" , 100 ,"Ashutosh");
insert into Courses values 
("Pw102" , "Full Stack" , "Recorded" ,120, "Vijay"),
("pw103" , "Ps Data Science" ,"Live" , 300 , "Saurabh"),
("pw104" , "Web Development" ,  "Hybrid" , 120 , "Vijay");

insert into Courses(Courses_id, Course_name , Students_Intake) values 
("PW104" , "Generative AI " , 90 );


create table Courses 
(Course_Id char(10) unique, 
Course_name Varchar(30) not null,
Delivery_Mode Varchar(15),
Student_Intake int,  
Faculty Varchar(30));

select * from courses 

insert into Courses values 
("Pw101" , "Data Analytics" , "Recorded" , 100 ,"Ashutosh"),
("Pw102" , "Full Stack" , "Recorded" ,120, "Vijay"),
("pw103" , "Ps Data Science" ,"Live" , 300 , "Saurabh"),
("pw104" , "Web Development" ,  "Hybrid" , 120 , "Vijay");

select * from courses 
Describe Courses ;

insert into Courses(Course_id , Course_name , Delivery_Mode , Students_Intake)values 
("pw105" , "Data Science" , "Hybrid" , 90);

insert into Courses(Course_id, Course_name , Delivery_Mode , Students_Intake)values 
("pw106" , "Data Science" , "Hybrid" , 90);
use pw;
CREATE TABLE Courses (
    Course_Id CHAR(10) UNIQUE, 
    Course_name VARCHAR(30) NOT NULL, 
    Delivery_Mode VARCHAR(15), 
    Student_Intake INT check (Student_intake >= 90),
    Faculty VARCHAR(30)
);


insert into Courses values
("Pw101" , "Data Analytics " , "Recorded" , 100 , "Ashutosh" ),
("Pw102" , "Full stack" , "Recorded" , 120 , "Sourab"),
("Pw103" , "Data Science" ,"Live"  , 300 , "Vijay"),
("Pw104" , "Generative AI " , "Live" , 400 , "Ashutosh" );

select * from Courses 

CREATE TABLE Courses (
    Course_Id CHAR(10) UNIQUE, 
    Course_name VARCHAR(10) NOT NULL, 
    Delivery_Mode VARCHAR(15) DEFAULT 'Live Sessions',  -- Use single quotes
    Student_Intake INT CHECK (Student_Intake >= 90),    -- Correct column name
    Faculty VARCHAR(80)
);




















