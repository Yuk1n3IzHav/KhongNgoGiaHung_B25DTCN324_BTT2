CREATE DATABASE IF NOT EXISTS minimart_2_db;
USE minimart_2_db;

DROP TABLE IF EXISTS order_details;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) UNIQUE NOT NULL,
    address VARCHAR(255),
    customer_type ENUM('Normal', 'VIP') DEFAULT 'Normal'
);

CREATE TABLE products (
    id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL
);

CREATE TABLE orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    status ENUM('completed', 'cancelled') NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

CREATE TABLE order_details (
    id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_id INT,
    quantity INT,
    total_price DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

INSERT INTO customers (full_name, phone, address, customer_type) VALUES
('Nguyễn Văn An', '090000001', 'Hà Nội', 'VIP'),
('Nguyễn Thị Bình', '090000002', 'Hải Phòng', 'Normal'),
('Trần Văn Cường', '090000003', 'Hà Nội', 'VIP'),
('Lê Thị Dung', '090000004', 'Đà Nẵng', 'Normal'),
('Phạm Văn Em', '090000005', 'Huế', 'Normal'),
('Hoàng Thị Hoa', '090000006', 'Cần Thơ', 'Normal'), 
('Vũ Văn Giang', '090000007', 'Quảng Ninh', 'Normal'); 

INSERT INTO products (product_name, category, price, stock) VALUES
('Coca Cola', 'Nước giải khát', 15000, 100),
('Pepsi', 'Nước giải khát', 12000, 50),
('7Up', 'Nước giải khát', 8000, 30),
('Trà xanh', 'Nước giải khát', 20000, 40),
('Nước cam', 'Nước giải khát', 30000, 0), 
('Bánh mì', 'Thực phẩm', 10000, 60),
('Sữa tươi', 'Thực phẩm', 25000, 70),
('Dầu gội', 'Hóa mỹ phẩm', 50000, 20),
('Xà phòng', 'Hóa mỹ phẩm', 15000, 0),
('Kem đánh răng', 'Hóa mỹ phẩm', 30000, 25);

INSERT INTO orders (customer_id, status) VALUES
(1, 'completed'),
(2, 'completed'),
(3, 'cancelled'),
(4, 'completed'),
(5, 'completed');

INSERT INTO order_details (order_id, product_id, quantity, total_price) VALUES
(1, 1, 2, 30000),
(1, 2, 1, 12000),

(2, 4, 2, 40000),
(2, 6, 1, 10000),

(3, 1, 1, 15000),
(3, 5, 2, 60000),

(4, 7, 1, 25000),
(4, 8, 1, 50000),

(5, 3, 3, 24000),
(5, 10, 1, 30000),
(5, 1, 1, 15000),
(5, 2, 2, 24000);

-- 1. Sản phẩm nước giải khát 10k–50k còn hàng
SELECT *
FROM products
WHERE category = 'Nước giải khát'
  AND price BETWEEN 10000 AND 50000
  AND stock > 0;

-- 2. Khách họ Nguyễn hoặc ở Hà Nội
SELECT *
FROM customers
WHERE full_name LIKE 'Nguyễn%'
   OR address LIKE '%Hà Nội%';

-- 3. Danh sách đơn hàng
SELECT 
    o.id AS order_id,
    o.order_date,
    o.status,
    c.full_name
FROM orders o
JOIN customers c ON o.customer_id = c.id
ORDER BY o.order_date DESC;

-- 4. Biên lai chi tiết
SELECT 
    c.full_name,
    o.order_date,
    p.product_name,
    od.quantity,
    p.price AS unit_price
FROM orders o
JOIN customers c ON o.customer_id = c.id
JOIN order_details od ON o.id = od.order_id
JOIN products p ON od.product_id = p.id
WHERE o.id = 1;

-- 5. Khách chưa từng mua
SELECT *
FROM customers c
LEFT JOIN orders o ON c.id = o.customer_id
WHERE o.id IS NULL;