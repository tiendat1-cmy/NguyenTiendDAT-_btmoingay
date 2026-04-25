create database minimart;
use minimart;

CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100),
    phone VARCHAR(15),
    address VARCHAR(255),
    customer_type VARCHAR(10)
);

CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(100),
    price decimal(10,2),
    stock INT
);

CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    status VARCHAR(20),
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

CREATE TABLE order_details (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    total_price decimal(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

INSERT INTO customers (full_name, phone, address, customer_type) VALUES
('Nguyen Van A', '0901234567', 'Ha Noi', 'VIP'),
('Tran Thi B', '0912345678', 'Hai Phong', 'Normal'),
('Le Van C', '0987654321', 'Da Nang', 'VIP'),
('Pham Thi D', '0971234567', 'HCM', 'Normal'),
('Hoang Van E', '0962345678', 'Can Tho', 'Normal'),
('Do Thi F', '0953456789', 'Hue', 'Normal'),  
('Bui Van G', '0944567890', 'Quang Ninh', 'Normal');

INSERT INTO products (product_name, category, price, stock) VALUES
('gạo', 'đồ ăn', 20000, 50),
('bánh mì', 'đồ ăn', 15000, 40),
('táo', 'đồ ăn', 30000, 0),
('điện thoại', 'điện tử', 5000000, 10),
('tai nghe', 'điện tử', 300000, 25),
('laptop', 'điện tử', 500000, 15),
('cocacola', 'nước', 10000, 100),
('pepsi', 'nước', 10000, 80),
('nước cam', 'nước', 20000, 25),
('nước lọc', 'nước', 5000, 200);

INSERT INTO orders (customer_id, order_date, status) VALUES
(1, '2026-04-01', 'completed'),
(2, '2026-04-02', 'completed'),
(3, '2026-04-03', 'cancelled'),
(4, '2026-04-04', 'completed'),
(5, '2026-04-05', 'completed');

INSERT INTO order_details (order_id, product_id, quantity, total_price) VALUES
(1, 1, 2, 40000),
(1, 2, 1, 15000),
(2, 4, 1, 80000),
(2, 5, 2, 20000),
(3, 6, 1, 25000),
(3, 7, 3, 30000),
(4, 1, 1, 20000),
(4, 8, 2, 20000),
(4, 9, 1, 20000),
(5, 2, 2, 30000),
(5, 3, 1, 30000),
(5, 10, 3, 15000);

UPDATE products
SET stock = stock - 5
WHERE id = 1;