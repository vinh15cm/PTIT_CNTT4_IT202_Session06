CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(255) NOT NULL,
    price DECIMAL(10,2) NOT NULL CHECK (price >= 0)
) ENGINE=InnoDB;

CREATE TABLE order_items (
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    PRIMARY KEY (order_id, product_id),
    CONSTRAINT fk_order_items_products
        FOREIGN KEY (product_id) REFERENCES products(product_id)
) ENGINE=InnoDB;

INSERT INTO products (product_name, price) VALUES
('Bàn phím cơ', 1800000),
('Chuột gaming', 1200000),
('Tai nghe bluetooth', 1500000),
('SSD 512GB', 1900000),
('Router Wifi', 1400000),
('Webcam Full HD', 1600000),
('Loa Bluetooth', 2200000);

INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 5),
(2, 1, 4),
(3, 1, 6),

(1, 2, 6),
(2, 2, 5),

(1, 3, 4),
(2, 3, 4),
(3, 3, 5),

(2, 4, 7),
(3, 4, 6),

(1, 5, 3),
(2, 5, 4),
(3, 5, 5),

(2, 6, 4),
(3, 6, 3),

(1, 7, 6),
(2, 7, 5);

SELECT
    p.product_name,
    SUM(oi.quantity) AS total_quantity_sold,
    SUM(oi.quantity * p.price) AS total_revenue,
    AVG(p.price) AS avg_price
FROM products p
JOIN order_items oi
    ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name
HAVING SUM(oi.quantity) >= 10
ORDER BY total_revenue DESC
LIMIT 5;
