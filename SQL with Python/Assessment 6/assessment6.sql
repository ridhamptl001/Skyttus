USE company_db;


-- Create accounts table

CREATE TABLE accounts (
    account_id INT PRIMARY KEY,
    account_holder VARCHAR(50) NOT NULL,
    balance DECIMAL(10,2) NOT NULL
);


-- Insert sample accounts

INSERT INTO accounts (account_id, account_holder, balance)
VALUES
(1, 'Rahul', 10000.00),
(2, 'Priya', 15000.00),
(3, 'Aman', 20000.00);


-- Task 1: Start a transaction

START TRANSACTION;


-- Task 2: Insert record into accounts

INSERT INTO accounts (account_id, account_holder, balance)
VALUES (4, 'Neha', 12000.00);


-- Task 3: Rollback changes

ROLLBACK;


-- Check accounts after rollback

SELECT * FROM accounts;


-- Task 4: Commit valid transactions

START TRANSACTION;

INSERT INTO accounts (account_id, account_holder, balance)
VALUES (5, 'Riya', 18000.00);

COMMIT;


-- Check accounts after commit

SELECT * FROM accounts;


-- Task 5: Demonstrate transfer of money using transaction

START TRANSACTION;

-- Deduct 2000 from Rahul's account

UPDATE accounts
SET balance = balance - 2000
WHERE account_id = 1
AND balance >= 2000;

-- Add 2000 to Priya's account

UPDATE accounts
SET balance = balance + 2000
WHERE account_id = 2;

-- Commit transaction

COMMIT;


-- Display final account balances

SELECT * FROM accounts;
