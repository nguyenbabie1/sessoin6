use bai1;

alter table orders
add column total_amount decimal(10,2);

update orders set total_amount = 1500000 where order_id = 1;
update orders set total_amount = 2200000 where order_id = 2;
update orders set total_amount = 1800000 where order_id = 3;
update orders set total_amount = 900000 where order_id = 4;
update orders set total_amount = 3000000 where order_id = 5;

select
    c.customer_id,
    c.full_name,
    sum(o.total_amount) as total_spent
from customers c
join orders o on c.customer_id = o.customer_id
group by c.customer_id, c.full_name;

select
    c.customer_id,
    c.full_name,
    max(o.total_amount) as max_order_value
from customers c
join orders o on c.customer_id = o.customer_id
group by c.customer_id, c.full_name;

select
    c.customer_id,
    c.full_name,
    sum(o.total_amount) as total_spent
from customers c
join orders o on c.customer_id = o.customer_id
group by c.customer_id, c.full_name
order by total_spent desc;