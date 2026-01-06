drop database b3_s6;
create database b3_s6;
use b3_s6;
CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    order_date DATE NOT NULL,
    total_amount DECIMAL(10,2) NOT NULL CHECK (total_amount >= 0)
) ENGINE=InnoDB;
INSERT INTO orders (order_date, total_amount) VALUES
('2024-09-01', 3500000),
('2024-09-01', 4200000),
('2024-09-01', 3800000),

('2024-09-02', 5200000),
('2024-09-02', 6100000),

('2024-09-03', 2500000),
('2024-09-03', 3100000),
('2024-09-03', 2900000),

('2024-09-04', 8000000),
('2024-09-04', 4500000),

('2024-09-05', 12000000);

SELECT 
    order_date,
    SUM(total_amount) AS total_revenue
FROM orders
GROUP BY order_date;

SELECT 
    order_date,
    COUNT(order_id) AS total_orders
FROM orders
GROUP BY order_date;

SELECT 
    order_date,
    SUM(total_amount) AS total_revenue
FROM orders
GROUP BY order_date
HAVING SUM(total_amount) > 10000000;
