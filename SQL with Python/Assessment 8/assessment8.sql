USE ecommerce_db;

-- Task 1: Add index to improve search on orders.customer_id

CREATE INDEX idx_orders_customer_id
ON orders(customer_id);


-- Task 2: Use EXPLAIN to analyze query

EXPLAIN
SELECT *
FROM orders
WHERE customer_id = 1;


-- Task 3: Optimize a slow JOIN query

-- Before optimization

SELECT
    c.name,
    o.order_id,
    o.amount
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
WHERE c.city = 'Surat';


-- After optimization

SELECT
    c.name,
    o.order_id,
    o.amount
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id
WHERE c.city = 'Surat';


-- Analyze optimized JOIN query

EXPLAIN
SELECT
    c.name,
    o.order_id,
    o.amount
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id
WHERE c.city = 'Surat';

