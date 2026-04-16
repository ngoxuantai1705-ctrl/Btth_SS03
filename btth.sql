create database cntt3_ss03;
use cntt3_ss03;

create table products(
pro_id char(3) not null primary key,
pro_name varchar(150) not null unique,
pro_size enum("L", "M", "XL"),
pro_price decimal(10,2) not null check(pro_price>0)
);

insert into products(pro_id, pro_name, pro_size, pro_price)
value
 ('P01', 'ao so mi', 'L', 250000),
  ('P02', 'quan jean', 'L', 450000),
   ('P03', 'ao thun', 'L', 150000);

UPDATE products
SET pro_price = 400000
WHERE pro_id = 'P02';
UPDATE products
SET pro_price = pro_price * 1.1;

delete from products
where pro_id='P03';

SELECT * FROM products;
SELECT pro_name, pro_size
FROM products;
SELECT *
FROM products
WHERE pro_price > 300000;


 