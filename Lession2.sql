drop database if exists Ss7_Lession2;
create database Ss7_Lession2;
use Ss7_Lession2;

create table products(
    product_id int primary key,
    product_name varchar(255) not null,
    price decimal(10,2) not null
);

create table order_items(
    order_id int,
    product_id int,
    quantity int not null,
    primary key(order_id, product_id),
    Foreign Key (product_id) REFERENCES products(product_id)
);

insert into products (product_id, product_name, price) 
values
    (1, 'Laptop Dell', 1500.00),
    (2, 'iPhone 15', 1200.00),
    (3, 'Tai nghe Sony', 200.00),
    (4, 'Chuột Logitech', 50.00),
    (5, 'Bàn phím cơ Keychron', 100.00),
    (6, 'Màn hình Samsung', 400.00),
    (7, 'Ổ cứng SSD 1TB', 150.00);

insert into order_items (order_id, product_id, quantity) 
values
    (101, 1, 2),
    (101, 3, 1),
    (102, 2, 1),
    (103, 5, 3),
    (104, 1, 1),
    (104, 6, 2),
    (105, 7, 4);


select product_id, product_name, price from products
where product_id in (
    select product_id from order_items
);