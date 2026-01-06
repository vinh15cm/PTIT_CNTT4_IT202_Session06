CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(255) NOT NULL
) ENGINE=InnoDB;
CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    total_amount DECIMAL(10,2) NOT NULL,
    CONSTRAINT fk_orders_customers
        FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
) ENGINE=InnoDB;
INSERT INTO customers (full_name) VALUES
('Nguyễn Văn An'),
('Trần Thị Bình'),
('Lê Minh Châu'),
('Phạm Quốc Dũng'),
('Vũ Thị Hạnh');
INSERT INTO orders (customer_id, order_date, total_amount) VALUES
-- Nguyễn Văn An (4 đơn, VIP)
(1, '2024-09-01', 3500000),
(1, '2024-09-05', 4200000),
(1, '2024-09-10', 3800000),
(1, '2024-09-15', 2600000),

-- Trần Thị Bình (3 đơn, VIP)
(2, '2024-09-02', 5000000),
(2, '2024-09-06', 4200000),
(2, '2024-09-12', 2500000),

-- Lê Minh Châu (2 đơn, KHÔNG đủ điều kiện)
(3, '2024-09-03', 3000000),
(3, '2024-09-08', 2800000),

-- Phạm Quốc Dũng (3 đơn, tổng < 10tr → KHÔNG đủ)
(4, '2024-09-04', 3000000),
(4, '2024-09-09', 3200000),
(4, '2024-09-14', 2800000),

-- Vũ Thị Hạnh (1 đơn)
(5, '2024-09-07', 9000000);

SELECT
    c.customer_id,
    c.full_name,
    COUNT(o.order_id) AS total_orders,
    SUM(o.total_amount) AS total_spent,
    AVG(o.total_amount) AS avg_order_value
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.full_name
HAVING COUNT(o.order_id) >= 3
   AND SUM(o.total_amount) > 10000000
ORDER BY total_spent DESC;
