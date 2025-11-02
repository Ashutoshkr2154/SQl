CREATE TABLE IF NOT EXISTS dress (
    Dress_ID varchar(30),
    Style varchar(30),
    Price varchar(30),
    Rating varchar(30),
    size varchar(30),
    Season varchar(30),
    Neckline varchar(30),
    sleeveLength varchar(30),
    waiseline varchar(30),
    Martial varchar(30),
    FabricType varchar(30),
    Decoration varchar(30),
    pattern_type varchar(30),
    Recommendation varchar(30)
);
INSERT INTO dress VALUES 
('1', 'A-line', '50', '4.3', 'Small', 'Spring', 'V-neck', 'Full', 'Empire', 'Silk', 'Lace', 'Beaded', 'Print', '1'),
('2', 'Empire Waist', '80', '4.5', 'Medium', 'Summer', 'Scoop', 'Half', 'A-line', 'Cotton', 'Chiffon', 'Embroidery', 'Solid', '0'),
('3', 'Sheath', '70', '4.0', 'Large', 'Autumn', 'Crew', 'Three-quarter', 'Dropped', 'Organza', 'Satin', 'Sequined', 'Floral', '1'),
('4', 'Mermaid', '120', '4.8', 'Small', 'Summer', 'Halter', 'Short', 'Natural', 'Tulle', 'Polyester', 'None', 'Striped', '1'),
('5', 'Ball Gown', '150', '4.9', 'Medium', 'All Seasons', 'Strapless', 'Long', 'Drop', 'Cotton Blend', 'Mesh', 'Ruffles', 'Geometric', '1'),
('6', 'Trumpet/Mermaid', '90', '4.6', 'Large', 'Spring', 'Square', '3/4 length', 'Natural', 'Chiffon', 'Lace', 'None', 'Plaid', '0'),
('7', 'Shift', '40', '3.9', 'Small', 'Summer', 'Off-the-Shoulder', 'Short', 'Empire', 'Cotton Blend', 'Silk', 'None', 'Polka Dot', '0'),
('8', 'Wrap', '60', '4.2', 'Medium', 'Autumn', 'One-Shoulder', 'Sleeveless', 'Dropped', 'Satin', 'Twill', 'None', 'Abstract', '1'),
('9', 'Ball Gown', '200', '4.7', 'Large', 'All Seasons', 'Sweetheart', 'Strapless', 'Empire', 'Chiffon', 'Satin', 'None', 'Floral', '1'),
('10', 'A-line', '55', '4.4', 'Medium', 'Summer', 'V-neck', 'Half', 'Empire', 'Chiffon', 'Lace', 'Ruffles', 'Print', '1');


LOAD DATA INFILE 'D:/AttributeDataSet.csv'
into table dress 
FIELDS TERMINATED BY ','
ENCLOSED BY  ' "" '
lines terminated by'\n'
IGNORE 1 ROWS;
 
select * from dress ;
// MySQL is running at secure-file-private error
 
 
 create table if not exists test (
 test_id int auto_increment ,
 test_name varchar(30),
 test_mail_id varchar(30),
 test_address varchar(30),
 primary key (test_id))
 
 select * from test ;
 
insert into test values 
(1, 'ashutosh', 'ashutoshkr2154@gmail.com', 'bhubaneshwar'),
(2, 'krish', 'krish@ineuron.ai', 'Bangalore'),
(3, 'subham', 'subham@ineuron.ai', 'Bangalore'),
(4, 'sudanshu', 'sydhanshu@ineuron.ai', 'Bangalore');
select * from test;

create table if not exists test2 (
test_id int not null auto_increment,
test_name varchar(30),
test_mail_id varchar(30),
test_address varchar(30),
primary key (test_id))

insert into test2 (test_name , test_mail_id, test_address )values
( 'ashutosh', 'ashutoshkr2154@gmail.com', 'bhubaneshwar'),
('krish', 'krish@ineuron.ai', 'Bangalore'),
( 'subham', 'subham@ineuron.ai', 'Bangalore'),
( 'sudanshu', 'sydhanshu@ineuron.ai', 'Bangalore');
select * from test2;
create table if not exists test3 (
test_id int not null auto_increment,
test_name varchar(30),
test_mail_id varchar(30),
test_address varchar(30),
primary key (test_id));

select * from test3

create table if not exists test4(
test_id int ,
test_name varchar(30),
test_mailid varchar(30),
test_address varchar(30),
test_salary int check (test_salary > 10000))

insert into test4 values (1, 'ashutosh' , 'ashutoshkr2154@gmail.com' ,'bhuvaneshwar',68600)

(2, 'krish' ,'krish@gmail.com' , 'banglore', 300000)
(3,'subham', 'subham@ineuron.ai', 'Bangalore',400000)
(4,'sudanshu', 'sydhanshu@ineuron.ai', 'Bangalore',800000));


create table if not exists test5 (
test_id int not null ,
test_name varchar(30),
test_mail_id varchar(30),
test_address varchar(30) check (test_address = 'banglore'),
test_salary int check(test_salary >10000))

select * from test5

insert into test5(test_id,test_name , test_mail_id , test_address, test_salary )
values(16,'ashutosh' , 'ashutoshkr2154@gmail.com','Bhubaneswar')


create table if not exists test6(
test_id int not null default 0,
test_name varchar (30),
test_mail_id varchar(30),
test_address varchar(30) check (test_address ='banglore'),
test_salary int check (test_salary >10000))

INSERT INTO test6 (test_name, test_mail_id, test_address, test_salary)
VALUES ('ashutoshkumar', 'ashutoshkr2154@gmail.com', 'banglore', 68600);

select * from test6;

create table if not exists test8(
test_id int not null auto_increment,
test_name varchar(30) not null default 'unknown ',
test_mailid varchar(30) unique not null ,
test_address varchar(30) check (test_address = 'banglore')not null,
test_salary int check(test_salary >10000 ) not null,
primary key (test_id))

create table if not exists test8 (
test_id int not null auto_increment ,
test_name varchar(30) not null default 'unknown',
test_mailid varchar(30) unique not null,
test_address varchar(30) check (test_address ="banglore") not null,
test_salary int check(test_salary >10000) not null ,
primary key(test_id ))

select * from test8

insert into test8 (test_id , test_name, test_mailid , test_address , test_salary  )
values (101 , 'sudhanshu','sudhanshu55@ineuron.ai','banglore',50000)


insert into test8 (test_name , test_mailid ,test_mailid , test_address, test_salary )
values 
('sudhanshu','sudhanshu90@21ineuron.ai,'banglore',50000)


CREATE TABLE `machines` (
    `id` int(11) NOT NULL,
    `hostname` varchar(255),
    `ip_address` varchar(15),
    `network` varchar(255) NOT NULL,
    CONSTRAINT CHK_network CHECK (network = 'INTERNAL' OR 'EXTERNAL' OR 'OTHER'),
    PRIMARY KEY (`id`)
    );

INSERT INTO `machines`

VALUES
    (1, 'host1', '123.123.123.1', 'EXTERNAL'),
    (2, 'host2', '192.168.0.1', 'EXTERNAL' ),
    (3, 'host3', '192.168.0.2', '       ' );

































