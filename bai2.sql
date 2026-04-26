CREATE DATABASE MiniMartDB;
USE MiniMartDB;

CREATE TABLE Categories (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(100) NOT NULL
);

CREATE TABLE Products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    stock_quantity INT DEFAULT 0,
    category_id INT,
    FOREIGN KEY (category_id) REFERENCES Categories(category_id)
);

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100) NOT NULL,
    address VARCHAR(255)
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    order_date DATE,
    status VARCHAR(50),
    customer_id INT,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

CREATE TABLE OrderDetails (
    order_detail_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_id INT,
    quantity INT,
    unit_price DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

INSERT INTO Categories (category_name) VALUES
('Nước giải khát'),
('Đồ ăn'),
('Gia dụng');

INSERT INTO Products (product_name, price, stock_quantity, category_id) VALUES
('Coca Cola', 10000, 50, 1),
('Pepsi', 12000, 30, 1),
('Trà sữa', 45000, 20, 1),
('Bánh mì', 15000, 0, 2),
('Mì gói', 5000, 100, 2);

INSERT INTO Customers (customer_name, address) VALUES
('Nguyễn Văn A', 'Hà Nội'),
('Trần Thị B', 'Hồ Chí Minh'),
('Nguyễn Văn C', 'Đà Nẵng'),
('Lê Văn D', 'Hà Nội');

INSERT INTO Orders (order_date, status, customer_id) VALUES
('2026-04-01', 'Completed', 1),
('2026-04-02', 'Pending', 2),
('2026-04-03', 'Completed', 1);

INSERT INTO OrderDetails (order_id, product_id, quantity, unit_price) VALUES
(1, 1, 2, 10000),
(1, 2, 1, 12000),
(2, 3, 1, 45000),
(3, 5, 5, 5000);

SELECT p.product_id, p.product_name, p.price, p.stock_quantity
FROM Products p
JOIN Categories c ON p.category_id = c.category_id
WHERE c.category_name = 'Nước giải khát'
  AND p.price BETWEEN 10000 AND 50000
  AND p.stock_quantity > 0;

SELECT customer_id, customer_name, address
FROM Customers
WHERE customer_name LIKE 'Nguyễn%'
   OR address LIKE '%Hà Nội%';

SELECT o.order_id, o.order_date, o.status, c.customer_name
FROM Orders o
JOIN Customers c ON o.customer_id = c.customer_id
ORDER BY o.order_date DESC;

SELECT c.customer_name,
       o.order_date,
       p.product_name,
       od.quantity,
       od.unit_price
FROM Orders o
JOIN Customers c ON o.customer_id = c.customer_id
JOIN OrderDetails od ON o.order_id = od.order_id
JOIN Products p ON od.product_id = p.product_id;

SELECT c.customer_id, c.customer_name, c.address
FROM Customers c
LEFT JOIN Orders o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;