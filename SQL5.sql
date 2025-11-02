create database ineuron_partition 
use ineuron_partition 

create table ineuron_course(
course_name varchar(50),
course_id int (10),
course_title varchar(60),
course_desc varchar(60),
launch_date date ,
course_fee int ,
course_mentor varchar(60),
course_launch_year int)
select * from ineuron_course;
INSERT INTO ineuron_course VALUES 
('machine_learning', 101, 'ML', 'this is ML course', '2019-07-07', 3540, 'sudanshu', 2019),
('data analytics', 101, 'ML', 'this is ML course', '2019-07-07', 3540, 'sudanshu', 2019),
('aviops', 101, 'ML', 'this is ML course', '2020-07-07', 3540, 'sudanshu', 2020),
('blockchain', 101, 'ML', 'this is ML course', '2021-07-07', 3540, 'sudanshu', 2021),
('RL', 101, 'ML', 'this is ML course', '2021-07-07', 3540, 'sudanshu', 2021),
('DL', 101, 'ML', 'this is ML course', '2022-07-07', 3540, 'sudanshu', 2022),
('interview prep', 101, 'ML', 'this is ML course', '2022-07-07', 3540, 'sudanshu', 2022),
('fsda', 101, 'ML', 'this is ML course', '2020-07-07', 3540, 'sudanshu', 2020),
('fsda', 101, 'ML', 'this is ML course', '2021-07-07', 3540, 'sudanshu', 2021),
('fabe', 101, 'ML', 'this is ML course', '2019-07-07', 3540, 'sudanshu', 2019),
('java', 101, 'ML', 'this is ML course', '2021-07-07', 3540, 'sudanshu', 2021),
('react', 101, 'ML', 'this is ML course', '2019-07-07', 3540, 'sudanshu', 2019),
('mern', 101, 'ML', 'this is ML course', '2019-07-07', 3540, 'sudanshu', 2019),
('data_science', 101, 'ML', 'this is ML course', '2021-07-07', 3540, 'sudanshu', 2021),
('data_analysis', 101, 'ML', 'this is ML course', '2020-07-07', 3540, 'sudanshu', 2020),
('data_mining', 101, 'ML', 'this is ML course', '2020-07-07', 3540, 'sudanshu', 2020),
('Big_data', 101, 'ML', 'this is ML course', '2020-07-07', 3540, 'sudanshu', 2020),
('python', 101, 'ML', 'this is ML course', '2022-07-07', 3540, 'sudanshu', 2022);

select * from ineuron_course where course_launch_year = 2020
select * from ineuron_course where course_launch_year = 2022
select * from ineuron_course where course_launch_year = 2019

drop table ineuron_course1

CREATE TABLE ineuron_course1 (
    course_name VARCHAR(50),
    course_id INT,
    course_title VARCHAR(60),
    course_desc VARCHAR(60),
    launch_date DATE,
    course_fee INT,
    course_mentor VARCHAR(60),
    course_launch_year INT
)
PARTITION BY RANGE (course_launch_year) (
    PARTITION p0 VALUES LESS THAN (2019),
    PARTITION p1 VALUES LESS THAN (2020),
    PARTITION p2 VALUES LESS THAN (2021),
    PARTITION p3 VALUES LESS THAN (2022),
    PARTITION p4 VALUES LESS THAN (2023)
);

SELECT * FROM ineuron_course1;

INSERT INTO ineuron_courses6 VALUES 
('machine_learning', 101, 'ML', 'this is ML course', '2019-07-07', 3540, 'sudanshu', 2019),
('data analytics', 102, 'ML', 'this is ML course', '2019-07-07', 3540, 'sudanshu', 2019),
('aviops', 103, 'ML', 'this is ML course', '2020-07-07', 3540, 'sudanshu', 2020),
('blockchain', 104, 'ML', 'this is ML course', '2021-07-07', 3540, 'sudanshu', 2021),
('RL', 105, 'ML', 'this is ML course', '2021-07-07', 3540, 'sudanshu', 2021),
('DL', 106, 'ML', 'this is ML course', '2022-07-07', 3540, 'sudanshu', 2022),
('interview prep', 107, 'ML', 'this is ML course', '2022-07-07', 3540, 'sudanshu', 2022),
('fsda', 108, 'ML', 'this is ML course', '2020-07-07', 3540, 'sudanshu', 2020),
('fsda', 109, 'ML', 'this is ML course', '2021-07-07', 3540, 'sudanshu', 2021),
('fabe', 110, 'ML', 'this is ML course', '2019-07-07', 3540, 'sudanshu', 2019),
('java', 111, 'ML', 'this is ML course', '2021-07-07', 3540, 'sudanshu', 2021),
('react', 112, 'ML', 'this is ML course', '2019-07-07', 3540, 'sudanshu', 2019),
('mern', 113, 'ML', 'this is ML course', '2019-07-07', 3540, 'sudanshu', 2019),
('data_science', 114, 'ML', 'this is ML course', '2021-07-07', 3540, 'sudanshu', 2021),
('data_analysis', 115, 'ML', 'this is ML course', '2020-07-07', 3540, 'sudanshu', 2020),
('data_mining', 116, 'ML', 'this is ML course', '2020-07-07', 3540, 'sudanshu', 2020),
('Big_data', 117, 'ML', 'this is ML course', '2020-07-07', 3540, 'sudanshu', 2020),
('python', 118, 'ML', 'this is ML course', '2022-07-07', 3540, 'sudanshu', 2022);


select * from ineuron_course1 where course_launch_year = 2020

select * from ineuron_course where course_launch_year = 2020

select partition_name , table_name , table_rows from information_schema.partitions
where table_name = 'ineuron_course1'

create table ineuron_courses3(
course_name varchar(50),
course_id int (10),
course_title varchar(60),
course_desc varchar(80),
launch_date date ,
course_fee int ,
course_mentor varchar(60),
course_launch_year int )
partition by hash(course_launch_year)
partitions 10;

select partition_name , table_name , table_rows  from information_schema.partitions where  table_name = 'ineuron_courses3'

create table ineuron_courses4(
course_name varchar(50),
course_id int (10) primary key ,
course_title varchar(50),
course_desc varchar(50),
launch_date date ,
course_fee int ,
course_mentor varchar(60),
course_launch_year int)
partition by key ()
partitions 10 ;

drop table ineuron_courses4

select * from ineuron_courses4;

select MD5(1015)

create table ineuron_courses5(
course_name varchar(50) unique key not null ,
course_id int(10),
course_title varchar(60),
course_desc varchar(80),
launch_date date,
course_fee int,
course_mentor varchar(60),
course_launch_year int ) 
partition by key(course_name)
partitions 10 ;

create table ineuron_courses6(
course_name varchar(50) ,
course_id int(10) ,
course_title varchar(60),
course_desc varchar(80),
launch_date date ,
course_fee int ,
course_mentor varchar(60),
course_launch_year int)
partition by list (course_launch_year)(
partition p0 values in (2019,2022),
partition p1 values in (2021,2020))

select partition_name , table_name , table_rows from information_schema.partitions where table_name = 'ineuron_courses6'


create table ineuron_courses7(
course_name varchar(50) ,
course_id int(10),
course_title varchar(60),
course_desc varchar(80),
launch_date date,
course_fee int ,
course_mentor varchar(60),
course_launch_year int)
partition by range columns(course_name ,course_id , course_launch_year)(
partition p0 values less than (2019),
partition p1 values less than (2020),
partition p2 values less than (2021),
partition p3 values less than (2022),
partition p4 vlaues less than (2023))


CREATE TABLE ineuron_courses8 (
    course_name VARCHAR(50),
    course_id INT,
    course_title VARCHAR(60),
    course_desc VARCHAR(80),
    launch_date DATE,
    course_fee INT,
    course_mentor VARCHAR(60),
    course_launch_year INT
) 
PARTITION BY RANGE COLUMNS(course_name, course_id, course_launch_year) (
    PARTITION p0 VALUES LESS THAN ('aviops', 103, 2020),
    PARTITION p1 VALUES LESS THAN ('fsda', 108, 2020),
    PARTITION p2 VALUES LESS THAN ('mern', 113, 2019)
);
select partition_name , table_name , table_rows from information_schema.partitions where table_name = 'ineuron_courses'



INSERT IGNORE INTO ineuron_courses8 VALUES 
('machine_learning', 101, 'ML', 'this is ML course', '2019-07-07', 3540, 'sudanshu', 2019),
('data analytics', 102, 'ML', 'this is ML course', '2019-07-07', 3540, 'sudanshu', 2019),
('aviops', 103, 'ML', 'this is ML course', '2020-07-07', 3540, 'sudanshu', 2020),
('blockchain', 104, 'ML', 'this is ML course', '2021-07-07', 3540, 'sudanshu', 2021),
('RL', 105, 'ML', 'this is ML course', '2021-07-07', 3540, 'sudanshu', 2021),
('DL', 106, 'ML', 'this is ML course', '2022-07-07', 3540, 'sudanshu', 2022),
('interview prep', 107, 'ML', 'this is ML course', '2022-07-07', 3540, 'sudanshu', 2022),
('fsda', 108, 'ML', 'this is ML course', '2020-07-07', 3540, 'sudanshu', 2020),
('fsda', 109, 'ML', 'this is ML course', '2021-07-07', 3540, 'sudanshu', 2021),
('fabe', 110, 'ML', 'this is ML course', '2019-07-07', 3540, 'sudanshu', 2019),
('java', 111, 'ML', 'this is ML course', '2021-07-07', 3540, 'sudanshu', 2021),
('react', 112, 'ML', 'this is ML course', '2019-07-07', 3540, 'sudanshu', 2019),
('mern', 113, 'ML', 'this is ML course', '2019-07-07', 3540, 'sudanshu', 2019),
('data_science', 114, 'ML', 'this is ML course', '2021-07-07', 3540, 'sudanshu', 2021),
('data_analysis', 115, 'ML', 'this is ML course', '2020-07-07', 3540, 'sudanshu', 2020),
('data_mining', 116, 'ML', 'this is ML course', '2020-07-07', 3540, 'sudanshu', 2020),
('Big_data', 117, 'ML', 'this is ML course', '2020-07-07', 3540, 'sudanshu', 2020),
('python', 118, 'ML', 'this is ML course', '2022-07-07', 3540, 'sudanshu', 2022);


select  ('aviops', 103, 2020) < ('fsda', 108, 2020)

create table ineuron_courses9(
course_name varchar(50),
course_id int (10),
course_title varchar (50),
course_desc varchar (80),
launch_date date ,
course_fee int ,
course_mentor varchar (60),
course_lauch_year int)
partition by list columns  (course_name)(
partition p0 values in ('aviops ','data_analytics','DL','RL'),
partition p1 values in ('fsds','big data ', 'blockchain'),
partition p2 values in ('mern' ,'python' ,'interview prep','fsda')
);



INSERT IGNORE INTO ineuron_courses9 VALUES 
('machine_learning', 101, 'ML', 'this is ML course', '2019-07-07', 3540, 'sudanshu', 2019),
('data analytics', 102, 'ML', 'this is ML course', '2019-07-07', 3540, 'sudanshu', 2019),
('aviops', 103, 'ML', 'this is ML course', '2020-07-07', 3540, 'sudanshu', 2020),
('blockchain', 104, 'ML', 'this is ML course', '2021-07-07', 3540, 'sudanshu', 2021),
('RL', 105, 'ML', 'this is ML course', '2021-07-07', 3540, 'sudanshu', 2021),
('DL', 106, 'ML', 'this is ML course', '2022-07-07', 3540, 'sudanshu', 2022),
('interview prep', 107, 'ML', 'this is ML course', '2022-07-07', 3540, 'sudanshu', 2022),
('fsda', 108, 'ML', 'this is ML course', '2020-07-07', 3540, 'sudanshu', 2020),
('fsda', 109, 'ML', 'this is ML course', '2021-07-07', 3540, 'sudanshu', 2021),
('fabe', 110, 'ML', 'this is ML course', '2019-07-07', 3540, 'sudanshu', 2019),
('java', 111, 'ML', 'this is ML course', '2021-07-07', 3540, 'sudanshu', 2021),
('react', 112, 'ML', 'this is ML course', '2019-07-07', 3540, 'sudanshu', 2019),
('mern', 113, 'ML', 'this is ML course', '2019-07-07', 3540, 'sudanshu', 2019),
('data_science', 114, 'ML', 'this is ML course', '2021-07-07', 3540, 'sudanshu', 2021),
('data_analysis', 115, 'ML', 'this is ML course', '2020-07-07', 3540, 'sudanshu', 2020),
('data_mining', 116, 'ML', 'this is ML course', '2020-07-07', 3540, 'sudanshu', 2020),
('Big_data', 117, 'ML', 'this is ML course', '2020-07-07', 3540, 'sudanshu', 2020),
('python', 118, 'ML', 'this is ML course', '2022-07-07', 3540, 'sudanshu', 2022);

select * from ineuron_courses9

drop table ineuron_courses10
create table ineuron_courses10(
course_name varchar(50),
course_id int(10),
course_title varchar(60),
course_desc varchar(80),
launch_date date,
course_fee int ,
course_mentor varchar(60),
course_launch_year int)
partition by range (course_launch_year)
subpartition by hash(course_launch_year)
subpartitions  5(
partition p0 value less than (2019),
partition p1 value less than (2020),
partition p2 value less than (2021),
partition p3 value less than (2022)
);

CREATE TABLE ineuron_courses10 (
    course_name VARCHAR(50),
    course_id INT(10),
    course_title VARCHAR(60),
    course_desc VARCHAR(80),
    launch_date DATE,
    course_fee INT,
    course_mentor VARCHAR(60),
    course_launch_year INT
)
PARTITION BY RANGE (course_launch_year)
SUBPARTITION BY HASH(course_launch_year)
SUBPARTITIONS 5 (
    PARTITION p0 VALUES LESS THAN (2019),
    PARTITION p1 VALUES LESS THAN (2020),
    PARTITION p2 VALUES LESS THAN (2021),
    PARTITION p3 VALUES LESS THAN (2022)
);
select partition_name , table_name , table_rows from information_schema.partitions where table_name = 'ineuron_courses10'














































































































































