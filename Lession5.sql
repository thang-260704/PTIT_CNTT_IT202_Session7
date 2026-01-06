use Ss7_Lession1;
select customer_name from customers c
where customer_id = (
    select customer_id from orders GROUP BY customer_id
    having sum(total_amount) = (
        select max(total_sum) from (
            select sum(total_amount) as total_sum from orders GROUP BY customer_id
        ) as subquery
    )
);