USE company_db;
-- Task 1: Create users table with constraints

CREATE TABLE users (
    user_id INT PRIMARY KEY,
    email VARCHAR(100) UNIQUE,
    password VARCHAR(100) NOT NULL
);


-- Task 2: Create orders table with foreign key

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    user_id INT,
    order_date DATE,
    order_amount DECIMAL(10,2),

    CONSTRAINT fk_orders_users
    FOREIGN KEY (user_id)
    REFERENCES users(user_id)
);


-- Task 3: Create index on email column

CREATE INDEX idx_users_email
ON users(email);


-- Task 4: Create view to display user order summary

CREATE VIEW user_order_summary AS
SELECT
    u.user_id,
    u.email,
    COUNT(o.order_id) AS total_orders,
    COALESCE(SUM(o.order_amount), 0) AS total_amount
FROM users u
LEFT JOIN orders o
ON u.user_id = o.user_id
GROUP BY u.user_id, u.email;


-- Display user order summary

SELECT *
FROM user_order_summary;

