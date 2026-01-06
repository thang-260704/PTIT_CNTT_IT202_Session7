use Ss7_Lession1;

insert into orders (order_id, customer_id, order_date, total_amount)
values
    (108, 4, '2025-03-01', 800000),
    (109, 7, '2025-03-05', 350000),
    (110, 3, '2025-03-10', 400000),
    (111, 5, '2025-03-15', 550000),
    (112, 1, '2025-03-20', 200000);

select order_id, customer_id, order_date, total_amount from orders
where total_amount > (
    select avg(total_amount) from orders
);