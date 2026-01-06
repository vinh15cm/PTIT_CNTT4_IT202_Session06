drop database b2_s6;
create database b2_s6;
use b2_s6;
create table customers(
customer_id int primary key auto_increment,
full_name varchar(255) not null ,
city varchar(255) not null
) engine=InnoDB;
create table orders(
order_id int primary key auto_increment,
customer_id int not null,
order_date date not null,
status enum ('pending','completed','cancelled') not null,
constraint fk_orders_customers foreign key (customer_id) references customers(customer_id)
) engine=InnoDB;
INSERT INTO customers (full_name, city) VALUES
('Nguyễn Văn An', 'TP.HCM'),
('Trần Thị Bình', 'Hà Nội'),
('Lê Minh Châu', 'Đà Nẵng'),
('Phạm Quốc Dũng', 'TP.HCM'),
('Vũ Thị Hạnh', 'Hà Nội');
INSERT INTO orders (customer_id, order_date, status) VALUES
(1, '2024-09-01', 'completed'),
(1, '2024-09-05', 'pending'),
(2, '2024-09-03', 'completed'),
(3, '2024-09-06', 'cancelled'),
(4, '2024-09-07', 'completed'),
(4, '2024-09-08', 'pending');

alter table orders
add column total_amount decimal(10,2) not null default 0;

UPDATE orders SET total_amount = 3500000 WHERE order_id = 1;
UPDATE orders SET total_amount = 2200000 WHERE order_id = 2;
UPDATE orders SET total_amount = 4800000 WHERE order_id = 3;
UPDATE orders SET total_amount = 1500000 WHERE order_id = 4;
UPDATE orders SET total_amount = 7200000 WHERE order_id = 5;
UPDATE orders SET total_amount = 3100000 WHERE order_id = 6;

select c.customer_id,c.full_name,sum(o.total_amount) as total_spent
from customers c join orders o on c.customer_id = o.customer_id 
group by c.customer_id,c.full_name;
