-- (Tuỳ chọn) Nếu chạy lại nhiều lần
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS products;

-- Bảng products
CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(255) NOT NULL,
    price DECIMAL(10,2) NOT NULL CHECK (price >= 0)
) ENGINE=InnoDB;

-- Bảng order_items
CREATE TABLE order_items (
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    PRIMARY KEY (order_id, product_id),
    CONSTRAINT fk_order_items_products
        FOREIGN KEY (product_id) REFERENCES products(product_id),
    -- Nếu bạn có bảng orders(order_id) thì bật FK này lên:
    -- CONSTRAINT fk_order_items_orders
    --     FOREIGN KEY (order_id) REFERENCES orders(order_id)
    INDEX (product_id)
) ENGINE=InnoDB;

INSERT INTO products (product_name, price) VALUES
('Bàn phím cơ', 1800000),
('Chuột gaming', 1200000),
('Tai nghe bluetooth', 1500000),
('SSD 512GB', 1900000),
('Router Wifi', 1400000);

INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 2),  -- Bàn phím cơ x2
(1, 2, 1),  -- Chuột gaming x1
(2, 3, 3),  -- Tai nghe x3
(3, 4, 4),  -- SSD x4
(4, 1, 2),  -- Bàn phím cơ x2
(4, 5, 3),  -- Router x3
(5, 2, 2);  -- Chuột gaming x2

SELECT
    p.product_id,
    p.product_name,
    SUM(oi.quantity) AS total_sold
FROM products p
JOIN order_items oi ON oi.product_id = p.product_id
GROUP BY p.product_id, p.product_name;

SELECT
    p.product_id,
    p.product_name,
    SUM(oi.quantity) AS total_sold,
    SUM(oi.quantity * p.price) AS revenue
FROM products p
JOIN order_items oi ON oi.product_id = p.product_id
GROUP BY p.product_id, p.product_name;

SELECT
    p.product_id,
    p.product_name,
    SUM(oi.quantity) AS total_sold,
    SUM(oi.quantity * p.price) AS revenue
FROM products p
JOIN order_items oi ON oi.product_id = p.product_id
GROUP BY p.product_id, p.product_name
HAVING SUM(oi.quantity * p.price) > 5000000;
