-- E-commerce sample database (SQL Server)
-- Run this file first, then analysis.sql

CREATE DATABASE EcommerceDB;
GO

USE EcommerceDB;
GO

-- Customers
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    first_name  NVARCHAR(50),
    last_name   NVARCHAR(50),
    city        NVARCHAR(50),
    signup_date DATE
);
GO

-- Products
CREATE TABLE products (
    product_id   INT PRIMARY KEY,
    product_name NVARCHAR(100),
    category     NVARCHAR(50),
    price        DECIMAL(10,2)
);
GO

-- Orders
CREATE TABLE orders (
    order_id    INT PRIMARY KEY,
    customer_id INT,
    product_id  INT,
    quantity    INT,
    order_date  DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id)  REFERENCES products(product_id)
);
GO

-- Sample data (prices in TRY)
INSERT INTO customers (customer_id, first_name, last_name, city, signup_date) VALUES
(1, N'Ahmet',  N'Yılmaz', N'Izmir',    '2025-01-15'),
(2, N'Ayşe',   N'Demir',  N'Istanbul', '2025-03-10'),
(3, N'Mehmet', N'Kaya',   N'Ankara',   '2025-06-20'),
(4, N'Zeynep', N'Çelik',  N'Izmir',    '2025-08-05');
GO

INSERT INTO products (product_id, product_name, category, price) VALUES
(101, N'Laptop',              N'Electronics', 25000.00),
(102, N'Wireless Headphones', N'Electronics',  1500.00),
(103, N'Running Shoes',       N'Sports',       3000.00),
(104, N'Backpack',            N'Accessories',  1200.00);
GO

INSERT INTO orders (order_id, customer_id, product_id, quantity, order_date) VALUES
(1001, 1, 101, 1, '2026-08-10'),
(1002, 1, 102, 2, '2026-08-25'),
(1003, 2, 103, 1, '2026-07-15'),
(1004, 3, 104, 3, '2026-06-12'),
(1005, 4, 102, 1, '2026-08-28');
GO
