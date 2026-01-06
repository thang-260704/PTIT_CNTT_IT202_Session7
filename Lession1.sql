drop table if exists customers;
drop table if exists orders;
create table customers(
    customer_id int primary key,
    customer_name varchar(255) not null,
    email varchar(255) unique not null
);

create table orders(
    order_id int primary key,
    customer_id int,
    order_date date not null,
    total_amount decimal(10,2) not null
);

insert into customers(customer_id, customer_name, email) 
values
    (1, 'Nguyen Van A', 'a@example.com'), 
    (2, 'Tran Thi B', 'b@example.com'), 
    (3, 'Le Van C', 'c@example.com'), 
    (4, 'Pham Thi D', 'd@example.com'), 
    (5, 'Hoang Van E', 'e@example.com'), 
    (6, 'Do Thi F', 'f@example.com'), 
    (7, 'Vu Van G', 'g@example.com');

insert into orders (order_id, customer_id, order_date, total_amount) 
values
    (101, 1, '2025-01-10', 500000),
    (102, 2, '2025-01-12', 300000),
    (103, 1, '2025-02-01', 150000),
    (104, 3, '2025-02-05', 700000),
    (105, 5, '2025-02-10', 250000),
    (106, 2, '2025-02-15', 450000),
    (107, 6, '2025-02-20', 600000);

select customer_id, customer_name, email from customers
where customer_id in (
    select customer_id from orders
);