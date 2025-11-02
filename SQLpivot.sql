create database pivot 
use pivot 

create table order_table (
order_id int,
employee_id int ,
vendor_id int )

insert into order_table values
(1,258,1500),
(2,254,1245),
(3,255,1342),
(4,256,1325),
(5,258,1503),
(6,259,1524),
(7,252,1300),
(8,252,1550),
(9,252,1576),
(10,251,1540),
(11,251,1560)

select * from order_table 

select vendor_id,
if (employeeid = 254,1,NULL) as emp254
if (employeeid = 253,1,NULL) as emp253
if (employeeid = 252,1,NULL) as emp252
if (employeeid = 251,1,NULL) as emp251
if (employeeid = 250,1,NULL) as emp250
if (employeeid = 259,1,NULL) as emp259 from 
order_table1 ;










