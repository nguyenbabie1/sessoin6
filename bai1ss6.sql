create database bai1;
use bai1;

 create table Customers (
	Customer_id int primary key auto_increment,
    full_name varchar(255) not null,
    city varchar(255) not null
 );
  create table Orders (
  Order_id int primary key auto_increment,
  Customer_id int,
  Order_date date,
  status enum('pending', 'completed', 'cancelled'),
  foreign key (customer_id) references customers(customer_id)
  );
  
insert into customers (full_name, city) value
('Nguyễn Văn An', 'Hà Nội'),
('Trần Thị Bình', 'TP HCM'),
('Lê Quốc Cường', 'Đà Nẵng'),
('Phạm Minh Đức', 'Hà Nội'),
('Hoàng Thị Em', 'Cần Thơ');

insert into orders (customer_id, order_date, status) value
(1, '2025-01-01', 'completed'),
(1, '2025-01-05', 'pending'),
(2, '2025-01-03', 'completed'),
(3, '2025-01-04', 'cancelled'),
(2, '2025-01-06', 'pending');

select
    o.order_id,
    c.full_name,
    o.order_date,
    o.status
from orders o
join customers c on o.customer_id = c.customer_id;

select
    c.customer_id,
    c.full_name,
    count(o.order_id) as total_orders
from customers c
left join orders o on c.customer_id = o.customer_id
group by c.customer_id, c.full_name;

select
    c.customer_id,
    c.full_name,
    count(o.order_id) as total_orders
from customers c
join orders o on c.customer_id = o.customer_id
group by c.customer_id, c.full_name
having count(o.order_id) >= 1;

