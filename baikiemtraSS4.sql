create database ShopManager ;
use ShopManager;

create table categories(
category_id int primary key auto_increment,
category_name varchar(100) not null
);

create table products(
product_id int primary key auto_increment,
product_name varchar(255)not null,
price decimal(12,2) not null, 
stock int not null,
category_id int,
foreign key(category_id) references categories(category_id)
);

insert into categories (category_name)
values ('dien tu'), ('thoi trang');

insert into  products ( product_name, price, stock, category_id)
values
('iPhone 15', 25000000, 10, 1),
('Samsung S23', 20000000, 5, 1),
('Áo sơ mi nam', 500000, 50, 2),
('Giày thể thao', 1200000, 20, 2);

update products
set price = 26000000
where product_name = 'iPhone 15';

update products
set  stock = stock +10 
where catergory = (
select catergory_id
from catergories	
where category_name ='dien tu');

delete from  products
where product_id = 4;

delete from products
where price < 1000000;

select * from products;

select * from products
where stock > 15;

