   
CREATE DATABASE minimart;
USE minimart;

CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) UNIQUE,
    address VARCHAR(255),
    customer_type ENUM('Normal', 'VIP') DEFAULT 'Normal'
);

CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    price DECIMAL(10,2) CHECK (price >= 0),
    stock INT DEFAULT 0 CHECK (stock >= 0)
);

CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    status ENUM('completed', 'cancelled') DEFAULT 'completed',
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

CREATE TABLE order_details (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT CHECK (quantity > 0),
    total_price DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

INSERT INTO customers (full_name, phone, address, customer_type) VALUES
('Nguyen Van A', '0900000001', 'Ha Noi', 'VIP'),
('Tran Thi B', '0900000002', 'Hai Phong', 'Normal'),
('Le Van C', '0900000003', 'Da Nang', 'VIP'),
('Pham Thi D', '0900000004', 'HCM', 'Normal'),
('Hoang Van E', '0900000005', 'Can Tho', 'Normal'),
('Do Thi F', '0900000006', 'Hue', 'Normal'),
('Bui Van G', '0900000007', 'Nha Trang', 'Normal'); 

INSERT INTO products (product_name, category, price, stock) VALUES
('Sua tuoi', 'Food', 20000, 50),
('Banh mi', 'Food', 15000, 100),
('Mi goi', 'Food', 5000, 200),
('Nuoc ngot', 'Drink', 10000, 80),
('Tra sua', 'Drink', 30000, 40),
('Cafe', 'Drink', 25000, 60),
('Xa phong', 'Household', 12000, 70),
('Nuoc rua chen', 'Household', 35000, 30),
('Bot giat', 'Household', 80000, 20),
('Kem danh rang', 'Household', 25000, 0); 

INSERT INTO orders (customer_id, status) VALUES
(1, 'completed'),
(2, 'completed'),
(3, 'cancelled'),
(1, 'completed'),
(4, 'completed');

INSERT INTO order_details (order_id, product_id, quantity, total_price) VALUES
(1, 1, 2, 40000),
(1, 2, 1, 15000),
(2, 3, 5, 25000),
(2, 4, 2, 20000),
(3, 5, 1, 30000),
(3, 6, 1, 25000),
(4, 1, 3, 60000),
(4, 7, 2, 24000),
(4, 8, 1, 35000),
(5, 2, 2, 30000),
(5, 9, 1, 80000),
(5, 4, 1, 10000);

UPDATE products
SET stock = stock - 5
WHERE id = 1;

UPDATE products
SET stock = stock - 5
WHERE id = 1 AND stock >= 5;

SELECT *
FROM products
WHERE category = 'Drink'
  AND price BETWEEN 10000 AND 50000
  AND stock > 0;


SELECT *
FROM customers
WHERE full_name LIKE 'Nguyen%'
   OR address LIKE '%Ha Noi%';


SELECT 
    o.id AS order_id,
    o.order_date,
    o.status,
    c.full_name
FROM orders o
JOIN customers c ON o.customer_id = c.id
ORDER BY o.order_date DESC;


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
ORDER BY o.id;

SELECT *
FROM customers c
LEFT JOIN orders o ON c.id = o.customer_id
WHERE o.id IS NULL;   
   
SELECT 
    SUM(od.total_price) AS total_revenue
FROM orders o
JOIN order_details od ON o.id = od.order_id
WHERE o.status = 'completed';


SELECT 
    category AS category_name,
    COUNT(*) AS total_products,
    AVG(price) AS avg_price
FROM products
GROUP BY category;


SELECT 
    c.full_name,
    SUM(od.total_price) AS total_spent
FROM customers c
JOIN orders o ON c.id = o.customer_id
JOIN order_details od ON o.id = od.order_id
WHERE o.status = 'completed'
GROUP BY c.id, c.full_name
HAVING SUM(od.total_price) > 500000;


SELECT *
FROM products
WHERE price > (
    SELECT AVG(price) FROM products
);