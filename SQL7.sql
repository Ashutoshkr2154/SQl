create database ineuron
use ineuron
 
create table course1 (
course_id int , 
course_desc varchar(50),
course_metnor varchar(60),
course_price int,
course_discount int ,
create_date TIMESTAMP )

create table course_update (
course_mentor_update varchar(50),
course_price_update int,
course_discount_update int)

DELIMITER //
CREATE TRIGGER course_before_insert
BEFORE INSERT
ON course1 FOR EACH ROW
BEGIN
    SET NEW.create_date = CURRENT_TIMESTAMP();
END;
//

select * from course1 

insert into course1 (course_id ,course_desc,course_metnor,course_price,course_discount)value(101,'FSDA','sudhanshu',4000,10)

drop table course2 
CREATE TABLE course2 (
    course_id INT,
    course_desc VARCHAR(50),
    course_mentor VARCHAR(60),
    course_price INT,
    course_discount INT,
    create_date DATE,
    user_info VARCHAR(50)
);

DELIMITER //

CREATE TRIGGER course_before_insert12 
BEFORE INSERT
ON course2 FOR EACH ROW 
BEGIN 
	declare user_val varchar(50);
    set new.create_date = sysdate();
    select user() into user_val;
    set new.user_info = user_val ;
END;
//

DELIMITER ;

drop trigger  course_before_insert 

select * from course2

insert into course2(course_id ,course_desc ,course_mentor ,course_price ,course_discount )value (101,'FSDA','sudhanshu',4000,10)

select sysdate()

create table ref_course (
record_insert_date date ,
record_insert_user varchar(50)
)


delimiter//
create trigger course_before_insert123
before insert 
on course2 for each row 
begin 
	declare user_val varchar (50);
    set new.create_date = sysdate();
    select user() into user_val ;
    set new.user_info = user_val ;
    insert into ref_course values(sysdate(), user_val);
    
end;//

create table test1 (
c1 varchar(50),
c2 date,
c3 int 
)

create table test2
(
c1 varchar(50),
c2 date ,
c3 int )


create table test3
(
c1 varchar(50),
c2 date ,
c3 int )

delimiter //
create trigger to_update_others 
before insert on test1 for each row 
begin
	INSERT INTO test2 (c1, c2, c3) values ("xyz", sysdate(),23354);
    INSERT INTO test3 (c1, c2, c3)values ("xyz", sysdate(),23354);
end;//

insert into test1 values("sudhashu",sysdate(),234234)

select * from test1;
select * from test2;
select * from test3;

delimiter //
create trigger to_update_others_table
after insert on test1 for each row 
begin 
	update test2 set c1 ='abc' where c1 ='xyz';
    delete from test3 where c1 ='xyz';
end ;//

insert into test1 values ("krish",sysdate(),90077897)

delimiter //
create trigger to_delete_others_table
after delete on test1 for each row 
begin 
	insert into test3 values("after delete" , sysdate() , 435456);
end ;//

select * from test1 

delete from test1 where c1 = 'krish'

delimiter //
create trigger to_delete_others_before
before delete on test1 for each row 
begin 
	insert into test3 values("after delete ", sysdate() ,435456);
end ;//

select * from test3 


delimiter //
create trigger to_delete_others_before_observation 
before delete on test1 for each row 
begin 
	insert into test1 values(old.c1,old.c2,old.c3);
end;//
select * from test1 

delete from test1 where c1 ='abc'


create table test11 
(
c1 varchar(50),
c2 date ,
c3 int )

create table test12(
c1 varchar(50),
c2 date ,
c3 int )

create table test13(
c1 varchar(50),
c2 date ,
c3 int )

delimiter //
create trigger to_delete_others_before_observation3
before delete on test11 for each row 
begin
	 insert into test12(c1,c2,c3) values(old.c1, old.c2,old.c3);
end; //

insert into test11 values("after delete ", sysdate() , 435456);
insert into test11 values("Ashutosh ", sysdate() , 435456);
insert into test11 values("Sudh  ", sysdate() , 435456);

select * from test11

delete from test11 where c1 = 'sudh'
select * from test12


delimiter //
create trigger to_delete_others_before_observation4
after delete on test11 for each row 
begin 
	insert into test12(c1,c2,c3) values (old.c1,old.c2,old.c3);
    end; //


delete from test11 where c1 ='sudhanshu'

delimiter //
create trigger to_update_others
after update on test11 for each row 
begin 
	insert into test12(c1,c2,c3) values(old.c1,old.c2,old.c3);
end;//

select * from test11;

insert into test11 values("sudh",sysdate(),23454)

update test11 set c1="after update " where c1 ="after delete"

select * from test12;

delimiter //
create trigger to_update_others_before
before update on test11 for each row 
begin 
	insert into test12(c1,c2,c3) values(new.c1,new.c2,new.c3);
end; //

select * from test11;

update test11 set c1 = 'insert new' where c1 ='sudh'

1.create a table col  =name ,mail_id ,phone_number , address , user_sys , time _sys ,salary ,incentive,final_salary
2.try to time all the time that user name should start with s for each and every insert operation 

use ineuron_partition 

select * from ineuron_partition.ineuron_course

select *,
case 
	when course_name ='fsda' then 'this is my batch'
	when course_name ='fsda' then 'this is my batch'
    else 'this is not your batch'
end as statement 
from ineuron_course

select * , 
case 
	when course_name ='fsda' then 'this is my batch'
    when course_name = 'fsds' then 'this is my batch'
    else ' this is not my batch ' 
end as statement 
from ineuron_course 

select * ,
case 
	 when length (course_name ) = 4 then 'len 4'
     when length (course_name ) = 2 then 'len 2'
     else 'other length'
end as statement
from ineuron_course 

update ineuron_course set course_name = case
when course_name = 'RL' then 'renforcement learning'
when course_name = 'dl' then ' deep learning'
end 

select * from ineuron_course 
























