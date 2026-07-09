create database electronics_db;
use electronics_db;

create table electronics(
  product_id int,
  product_name varchar(50),
  brand varchar(30),
  price decimal(10,2),
  stock_qty int
);

insert into electronics values
(1,'Smartphone','Samsung',25000.00,15),
(2,'Laptop','Dell',55000.00,8),
(3,'Headphones','Sony',2500.00,30),
(4,'Smartwatch','Apple',18000.00,12),
(5,'Television','LG',40000.00,6);

select * from electronics;
select * from electronics where product_name = 'Laptop';
select * from electronics where price > 20000;
select * from electronics where brand = 'Sony';

set sql_safe_updates = 0;

update electronics set price = 27000.00 where product_name = 'Smartphone';
update electronics set stock_qty = stock_qty - 2 where product_name = 'Headphones';

select * from electronics;

