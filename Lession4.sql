use Ss7_Lession1;

select customer_name, (
    select count(*) from orders o 
    where o.customer_id = c.customer_id
) as order_count from customers c;