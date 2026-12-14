-- Create database
CREATE DATABASE ecommerce_db;

-- Select database
USE ecommerce_db;

-- Create Customers Table
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(50),
    city VARCHAR(50)
);

-- Create Orders Table
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    amount DECIMAL(10,2),
    FOREIGN KEY (customer_id)
    REFERENCES customers(customer_id)
);



-- Create Products Table


CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    price DECIMAL(10,2)
);



-- Create Order Items Table

CREATE TABLE order_items (
    order_id INT,
    product_id INT,
    quantity INT,
    FOREIGN KEY (order_id)
    REFERENCES orders(order_id),
    FOREIGN KEY (product_id)
    REFERENCES products(product_id)
);

-- Insert Sample Customers


INSERT INTO customers
(customer_id, name, city)
VALUES
(1, 'Rahul', 'Surat'),
(2, 'Priya', 'Mumbai'),
(3, 'Aman', 'Delhi'),
(4, 'Neha', 'Surat'),
(5, 'Riya', 'Pune'),
(6, 'Karan', 'Mumbai');

-- Insert Sample Orders

INSERT INTO orders
(order_id, customer_id, order_date, amount)
VALUES
(101, 1, '2026-01-10', 25000),
(102, 2, '2026-01-15', 30000),
(103, 1, '2026-02-05', 35000),
(104, 3, '2026-02-12', 15000),
(105, 4, '2026-02-20', 55000),
(106, 2, '2026-03-01', 28000),
(107, 5, '2026-03-10', 12000);

-- Insert Sample Products

INSERT INTO products
(product_id, product_name, price)
VALUES
(1, 'Laptop', 50000),
(2, 'Mobile', 20000),
(3, 'Headphones', 3000),
(4, 'Keyboard', 1500),
(5, 'Mouse', 800);

-- Insert Sample Order Items

INSERT INTO order_items
(order_id, product_id, quantity)
VALUES
(101, 1, 1),
(101, 3, 2),
(102, 2, 1),
(103, 1, 1),
(103, 5, 3),
(104, 4, 2),
(105, 1, 1),
(106, 2, 1),
(106, 3, 2),
(107, 5, 4);

-- Task 1: Total orders per customer

SELECT
    c.customer_id,
    c.name,
    COUNT(o.order_id) AS total_orders
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.name;

-- Task 2: Customers who never placed an order

SELECT
    c.customer_id,
    c.name,
    c.city
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

-- Task 3: Highest selling product

SELECT
    p.product_id,
    p.product_name,
    SUM(oi.quantity) AS total_quantity_sold
FROM products p
INNER JOIN order_items oi
ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_quantity_sold DESC
LIMIT 1;

-- Task 4: Monthly sales report

SELECT
    DATE_FORMAT(order_date, '%Y-%m') AS sales_month,
    SUM(amount) AS monthly_sales
FROM orders
GROUP BY DATE_FORMAT(order_date, '%Y-%m')
ORDER BY sales_month;

-- Task 5: Customers with total purchase > ₹50,000

SELECT
    c.customer_id,
    c.name,
    SUM(o.amount) AS total_purchase
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.name
HAVING SUM(o.amount) > 50000;

-- Task 6: Top 3 cities by revenue

SELECT
    c.city,
    SUM(o.amount) AS total_revenue
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.city
ORDER BY total_revenue DESC
LIMIT 3;
