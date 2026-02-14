/* =====================================================
   E-COMMERCE SALES ANALYSIS PROJECT
   ===================================================== */

DROP DATABASE IF EXISTS ecommerce_project;
CREATE DATABASE ecommerce_project;
USE ecommerce_project;

/* ===================== TABLES ===================== */

CREATE TABLE customers(
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(50),
    city VARCHAR(50),
    signup_date DATE
);

CREATE TABLE categories(
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(50)
);

CREATE TABLE products(
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100),
    category_id INT,
    price DECIMAL(10,2),
    FOREIGN KEY(category_id) REFERENCES categories(category_id)
);

CREATE TABLE orders(
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATE,
    order_status VARCHAR(20),
    FOREIGN KEY(customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_items(
    order_item_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_id INT,
    quantity INT,
    total_price DECIMAL(10,2),
    FOREIGN KEY(order_id) REFERENCES orders(order_id),
    FOREIGN KEY(product_id) REFERENCES products(product_id)
);

/* ===================== INSERT SAMPLE DATA ===================== */

INSERT INTO customers(customer_name,city,signup_date) VALUES
('Rahul','Delhi','2024-01-01'),
('Aman','Mumbai','2024-01-05'),
('Priya','Lucknow','2024-01-07'),
('Neha','Patna','2024-01-10');

INSERT INTO categories(category_name) VALUES
('Electronics'),
('Clothing'),
('Accessories');

INSERT INTO products(product_name,category_id,price) VALUES
('Mobile Phone',1,15000),
('Laptop',1,55000),
('T-Shirt',2,799),
('Jeans',2,1999),
('Headphones',3,2499),
('Smart Watch',1,4999);

INSERT INTO orders(customer_id,order_date,order_status) VALUES
(1,'2024-02-01','Delivered'),
(2,'2024-02-02','Delivered'),
(3,'2024-02-03','Cancelled'),
(1,'2024-02-05','Delivered'),
(4,'2024-02-06','Delivered');

INSERT INTO order_items(order_id,product_id,quantity,total_price) VALUES
(1,1,1,15000),
(1,5,1,2499),
(2,2,1,55000),
(2,3,2,1598),
(4,6,1,4999),
(5,4,1,1999),
(5,3,3,2397);

/* ===================== ANALYSIS QUERIES ===================== */

-- Total Revenue
SELECT SUM(total_price) AS total_revenue
FROM order_items;

-- Top Selling Products
SELECT p.product_name, SUM(oi.quantity) AS total_sold
FROM order_items oi
JOIN products p ON oi.product_id=p.product_id
GROUP BY p.product_name
ORDER BY total_sold DESC;

-- Best Customers
SELECT c.customer_name, SUM(oi.total_price) AS total_spent
FROM customers c
JOIN orders o ON c.customer_id=o.customer_id
JOIN order_items oi ON o.order_id=oi.order_id
GROUP BY c.customer_name
ORDER BY total_spent DESC;

-- Monthly Sales Trend
SELECT DATE_FORMAT(order_date,'%Y-%m') AS month,
SUM(oi.total_price) AS monthly_sales
FROM orders o
JOIN order_items oi ON o.order_id=oi.order_id
GROUP BY month
ORDER BY month;

-- Category Wise Revenue
SELECT cat.category_name, SUM(oi.total_price) AS revenue
FROM order_items oi
JOIN products p ON oi.product_id=p.product_id
JOIN categories cat ON p.category_id=cat.category_id
GROUP BY cat.category_name
ORDER BY revenue DESC;

-- Customer Retention (repeat customers)
SELECT customer_id, COUNT(*) AS orders_count
FROM orders
GROUP BY customer_id
HAVING COUNT(*) > 1;
