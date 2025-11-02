show databases
create database if not exists ineuron_fdsa 
use ineuron_fdsa
create table bank_details (
    age int,
    job varchar(30),
    martial varchar(30),
    default_status varchar(30), -- Changed from 'default' to default_status
    balance int,
    housing varchar(30),
    loan varchar(30),
    contact varchar(30),
    day int,
    month varchar(30),
    duration int,
    campaign int,
    pdays int,
    previous int,
    poutcome varchar(30),
    y varchar(30)
);
select *from bank_details
INSERT INTO bank_details VALUES 
(58, 'management', 'married', 'tertiary', 'no', 2143, 'yes', 'no', 'unknown', 5, 'may', 261, 3, -1, 0, 'unknown', 'no'),
(30, 'technician', 'single', 'secondary', 'no', 4789, 'yes', 'no', 'cellular', 8, 'aug', 121, 2, -1, 0, 'unknown', 'no'),
(40, 'entrepreneur', 'married', 'primary', 'no', 1350, 'yes', 'yes', 'cellular', 7, 'jul', 234, 1, -1, 0, 'unknown', 'no'),
(50, 'blue-collar', 'divorced', 'secondary', 'no', 1476, 'yes', 'yes', 'unknown', 8, 'may', 369, 2, -1, 0, 'unknown', 'no'),
(45, 'admin.', 'married', 'secondary', 'no', 0, 'yes', 'no', 'cellular', 29, 'jan', 172, 5, -1, 0, 'unknown', 'no'),
(36, 'management', 'married', 'tertiary', 'no', 159, 'yes', 'no', 'cellular', 16, 'apr', 186, 2, -1, 0, 'unknown', 'no'),
(55, 'blue-collar', 'single', 'unknown', 'no', 0, 'yes', 'no', 'cellular', 3, 'feb', 96, 4, -1, 0, 'unknown', 'no'),
(28, 'technician', 'single', 'tertiary', 'no', 747, 'yes', 'yes', 'cellular', 15, 'may', 178, 1, -1, 0, 'unknown', 'no'),
(32, 'services', 'single', 'secondary', 'no', 307, 'yes', 'no', 'cellular', 15, 'may', 77, 1, -1, 0, 'unknown', 'no'),
(44, 'entrepreneur', 'married', 'tertiary', 'no', 203, 'yes', 'no', 'cellular', 2, 'jun', 187, 2, -1, 0, 'unknown', 'no');
select * from bank_details
select count(*) from bank_details 
select age , loan , job from bank_details
select 'default' from bank_details
select * from bank_details  limit 5
select * from bank_details where age = 58
select * from bank_details where age= 60
select * from bank_details where age =60 and job = 'retired'
select * from bank_details where education ='unknown' or martial = 'single'
select * from bank_details where (education or  martial  = 'single') and balance < 500
select distinct job from bank_details

select * from bank_details order by age
select * from bank_details order by age desc

 // with this data find out sum of balance 
 select sum(balance) as total_balance from bank_details;
 select sum(balance) as total_balance from bank details ;
 
 select avg(balance) as average_balance from bank_details;
 select min(balance) as min_balance from bank_details;
 select max(balance) as max_balance from bank_details
 
 select * from bank_details where loan = "yes"
 
 select * from bank_details where job = "admin"
 
 select * from bank_details where job is null and age<45;
 SELECT * FROM bank_details WHERE job IS NULL AND age < 45;

select * from bank_details where balance<0;
select balance from bank_details where housing = 'no'