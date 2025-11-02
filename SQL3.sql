CREATE TABLE sales_data_final(
	order_id VARCHAR(15) NOT NULL,
    order_date DATE NOT NULL,
    ship_date DATE NOT NULL,
    ship_mode VARCHAR(14) NOT NULL,
    customer_name VARCHAR(22) NOT NULL,
    segement VARCHAR(11) NOT NULL,
    state VARCHAR(36) NOT NULL,
    country VARCHAR(32) NOT NULL,
    market VARCHAR(6) NOT NULL,
    region VARCHAR(14) NOT NULL,
    product_id VARCHAR(16) NOT NULL,
    category VARCHAR(15) NOT NULL ,
    sub_category VARCHAR(11) NOT NULL,
    product_name VARCHAR(127) NOT NULL,
    sales DECIMAL(38, 0 ) NOT NULL,
    quantity DECIMAL(38,0) NOT NULL,
    discount DECIMAL(38 , 5) NOT NULL ,
    profit DECIMAL(38 , 5 ) NOT NULL,
    shipping_cost DECIMAL(38 ,2) NOT NULL,
    order_priority VARCHAR(8) NOT NULL,
    year DECIMAL(38,0) NOT NULL);
    
    
    SET SESSION sql_mode = ' '
    load data infile 
    'D:/sales_data_final.csv'
    into table sales 
    fields terminated by ','
    enclosed by '"'
    lines terminated by '\n'
    ignore rows 1 
    
    
    select * from sales1
    select str_to_date(order_date,'%m,%d,%y') from sales1
    
    alter table sales1
    add column order_date_new  date after order_date 
    
    update sales1
    set order_date_new = str_to_date(order_date,'%m%d%y') 
    
    alter table sales1 
    add column ship_date_new date after ship_date 
    
    update sales1 
    set ship_date_new = str_to_date(ship_date, '%m%d%y')
    
    select * from sales1
    
    SET SQL_SAFE_UPDATES = 0 ;
    
    
    select * from sales1 where ship_date_new = '2011-01-05'
    select * from sales1 where ship_date_new  > '2011-01-05'
    select * from sales1 where ship_date_new < '2011-01-05'
    select * from sales1 where ship_date_new between '2011-01-04'and '2011-30-05'
    
    select * from sales where ship_date_new between '2011-01-05' and '2011-08-30'
    
    select now()
    select curdate()
    select curtime()
    
    select * from sales1 where ship_date_new < date_sub(now() , interval 1 week )
    
    select date_sub(now() , interval 1 week )
    
    select date_sub(now(), interval 30 year)
    
    select year(now())
    select dayname('2024-03-24 21:10:30' )
    
    
    alter table sales1 
    add column flag date after ship_date 
    
    alter table sales1
    add column flag date after order_id 
    
    update sales 
    set flag = now()
    
    select * from sales1 
    
    update sales1
    set year = str_to_date(ship_date ,'%m%d%Y')
    
    update sales1 
    SET year = YEAR(STR_TO_DATE(ship_date,'%m%d%Y'));
    
    UPDATE sales1 
    SET year = SUBSTRING (ship_date , 5,4 );
    
    UPDATE sales1 
    SET  year = EXTRACR(YEAR FROM STR_TO_DATE(ship_date , '%m%d%Y'));
    
    ALTER TABLE sales1 
    modify column year datetime ;
    
    UPDATE sales1 
    SET 
    month = MONTH(ship_date),
    day = DAY(ship_date),
    year = YEAR(ship_date);
    
    update sales1  set month_new =month(order_date, '%m');
    update sales1 set date_new = date(order_date , '%m');
    update sales1 set year_new = year(order_date , '%Y');
    
    select * from sales1 limit 5 
    
    select month(order_date_new) from sales1
    
    ALTER TABLE sales1 
    modify column year datetime ;
    
    alter table sales1 
    modify column year_New int ;
    
    alter table sales1
    modify column Month_New int ;
    
    alter table sales1
    modify column Day_New int ;
    
    update sales1 set Month_new = month(order_date_new)
    update sales1 set day_new = day(order_date_new)
    update sales1 set year_new = year(order_date_new)
    
    select year_new , avg(sales) from sales1 group by year_new
    
    select year_new , sum(sales) from sales1 group by year_new 
    
    select year_new , min(sales) from sales1 group by year_new 
    select year_new , max(sales) from sales1 group by year_new
    
    select year_new , sum(quantity) from sales1 group by year_new 
    
    
    select year_new , sum(quantity) as total_quantity 
    from sales1 
    group by year_new ;
    
    select (sales*discount+ shipping_cost) as CTC from sales1;
    // since here discount is in percentage so it is converted to cost 
    //and added with the shipping cost price 
    
    select if(discount > 0,'yes','no') as discount_flag from sales1 
    
    ALTER table sales1 
    modify coulmn discount_flag varchar(20) after discount 
    
    select * from sales1 ;
    
    update sales1 
    set dicount_flag = if(discount >0 , 'yes' , 'no');
    
    select discount_flag , count(*) from sales1 group by discount_flag
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    