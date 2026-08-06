-- Active: 1786049415307@@127.0.0.1@5432@ecommerce_db

-- ==========================================================
-- PROJECT: Simple E-Commerce Database System
-- Database: PostgreSQL
-- ==========================================================

-- ==========================================================
-- PART:1 --> DATABASE CREATION
-- ==========================================================

-- [--> CREATE DATABASE ]
CREATE DATABASE ecommerce_db;

-- [ --> Connect database ecommerce_db ] 


DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS orders;


-- [ --> CREATE TABLES ]

-- Customers Table
CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(20),
    city VARCHAR(50)
);

-- Categories Table
CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(50) NOT NULL
);

-- Products Table
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2),
    stock INT,
    category_id INT,
    FOREIGN KEY (category_id)
    REFERENCES categories(category_id)
);

-- Orders Table
CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(10,2),
    FOREIGN KEY (customer_id)
    REFERENCES customers(customer_id)
);


-- ==========================================================
-- PART:2 --> INSERT SAMPLE DATA
-- ==========================================================

-- Customers (5)
INSERT INTO customers(name,email,phone,city)
VALUES
('Amit Mondal','amit@gmail.com','01711111111','Dhaka'),
('Rahim Uddin','rahim@gmail.com','01822222222','Khulna'),
('Ayesha Islam','ayesha@gmail.com','01933333333','Dhaka'),
('Nusrat Jahan','nusrat@gmail.com','01644444444','Chattogram'),
('Karim Hasan','karim@gmail.com','01555555555','Rajshahi');

-- Categories (5)
INSERT INTO categories(category_name)
VALUES
('Electronics'),
('Fashion'),
('Grocery'),
('Home'),
('Sports');

-- Products (10)
INSERT INTO products(product_name,price,stock,category_id)
VALUES
('iPhone 15',120000,15,1),
('Samsung Phone',65000,8,1),
('Laptop',80000,20,1),
('Bluetooth Headphone',3000,25,1),
('T-Shirt',900,40,2),
('Jeans Pant',1800,30,2),
('Rice 25kg',2200,50,3),
('Cooking Oil',1800,35,3),
('Office Chair',7000,12,4),
('Football',1500,18,5);

-- Orders (8)
INSERT INTO orders(customer_id,order_date,total_amount)
VALUES
(1,'2026-08-01',120000),
(2,'2026-08-02',65000),
(3,'2026-08-03',3000),
(4,'2026-08-04',7000),
(5,'2026-08-05',2200),
(1,'2026-08-06',1800),
(2,'2026-08-07',1500),
(3,'2026-08-08',80000);


-- ==========================================================
-- PART:3 --> UPDATE
-- ==========================================================

-- Update Laptop Price
UPDATE products
SET price=85000
WHERE product_name='Laptop';

-- Update Customer City
UPDATE customers
SET city='Gazipur'
WHERE customer_id=2;

-- Update Product Stock After Selling
UPDATE products
SET stock=stock-2
WHERE product_name='Laptop';


-- ==========================================================
-- PART:4 --> DELETE
-- ==========================================================

-- Delete One Customer ( Delete the customer's orders first, then delete the customer )
DELETE FROM orders
WHERE customer_id = 5;
DELETE FROM customers
WHERE customer_id = 5;

-- [ HELP: How can i delete one customer without delete the order ????]

-- Delete One Product
DELETE FROM products
WHERE product_name='Football';


-- ==========================================================
-- PART:5 --> BASIC QUERIES
-- ==========================================================

-- 1. Show All Customers
SELECT * FROM customers;

-- 2. Show All Products
SELECT * FROM products;

-- 3. Products Price Greater Than 1000
SELECT * FROM products
WHERE price>1000;

-- 4. Products Stock Less Than 10
SELECT * FROM products
WHERE stock<10;

-- 5. Customers From Dhaka
SELECT * FROM customers
WHERE city='Dhaka';

-- 6. Products Highest To Lowest Price
SELECT * FROM products
ORDER BY price DESC;

-- 7. Customers Alphabetically
SELECT * FROM customers
ORDER BY name ASC;

-- 8. First Five Products
SELECT * FROM products
LIMIT 5;

-- 9. Count Total Customers
SELECT COUNT(*) AS total_customers
FROM customers;

-- 10. Average Product Price
SELECT AVG(price) AS average_product_price
FROM products;


-- ==========================================================
-- PART:6 --> AGGREGATE FUNCTIONS
-- ==========================================================

-- Maximum Product Price
SELECT MAX(price) AS maximum_price
FROM products;

-- Minimum Product Price
SELECT MIN(price) AS minimum_price
FROM products;

-- Total Stock
SELECT SUM(stock) AS total_stock
FROM products;

-- Average Stock
SELECT AVG(stock) AS average_stock
FROM products;

-- Total Number Of Orders
SELECT COUNT(*) AS total_orders
FROM orders;


-- ==========================================================
-- PART:7 --> JOIN QUERIES
-- ==========================================================

-- 1. Customer Name And Their Orders
SELECT
    customers.name AS customer_name,
    orders.order_id 
FROM customers
JOIN orders
ON customers.customer_id = orders.customer_id;

-- 2. Product Name With Category Name
SELECT
    products.product_name,
    categories.category_name
FROM products
JOIN categories
ON products.category_id=categories.category_id;

-- 3. Order Details With Customer Name
SELECT
    orders.order_id,
    customers.name,
    orders.order_date,
    orders.total_amount
FROM orders
JOIN customers
ON orders.customer_id=customers.customer_id;


-- ==========================================================
-- PART:8 --> SEARCH QUERIES
-- ==========================================================

-- Products Containing "Phone"
SELECT * FROM products
WHERE product_name LIKE '%Phone%';

-- Customers Starting With A
SELECT * FROM customers
WHERE name LIKE 'A%';

-- Products Between 500 And 3000
SELECT * FROM products
WHERE price BETWEEN 500 AND 3000;


-- ==========================================================
-- PART:9 --> BONOUS CHALLENGE
-- ==========================================================

-- 1. Which product has the highest price?
SELECT
    products.product_name,
    categories.category_name,
    products.price
FROM products
JOIN categories
ON products.category_id = categories.category_id
ORDER BY products.price DESC
LIMIT 1;

-- 2. Which customer placed the largest order?
SELECT
    customers.name,
    orders.order_id,
    orders.total_amount
FROM customers
JOIN orders
ON customers.customer_id = orders.customer_id
ORDER BY orders.total_amount DESC
LIMIT 1;

-- 3. How many products belong to each category?
SELECT
    categories.category_name,
    COUNT(products.product_id) AS total_products
FROM categories
JOIN products
ON categories.category_id = products.category_id
GROUP BY categories.category_name;

-- 4. Which category has the most products?
SELECT
    categories.category_name,
    COUNT(products.product_id) AS total_products
FROM categories
JOIN products
ON categories.category_id = products.category_id
GROUP BY categories.category_name
ORDER BY total_products DESC
LIMIT 1;

-- 5. List all customers who have placed at least one order.
SELECT
    customers.name,
    orders.order_id,
    orders.order_date
FROM customers
JOIN orders
ON customers.customer_id = orders.customer_id
ORDER BY customers.name;

-- ==========================================================
--                         END
-- ==========================================================