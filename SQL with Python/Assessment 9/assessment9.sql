
-- Create Database
CREATE DATABASE Assessment9;
USE Assessment9;

-- Create Employees Table
CREATE TABLE Employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    salary INT,
    hire_date DATE
);

-- Insert Records
INSERT INTO Employees VALUES
(1, 'Rahul', 50000, '2026-08-10'),
(2, 'Amit', 60000, '2026-09-15'),
(3, 'Priya', 70000, '2026-10-20'),
(4, 'Neha', 60000, '2026-11-05'),
(5, 'Jay', 40000, '2026-12-01');

-- 1. Find 3rd Highest Salary
SELECT DISTINCT salary
FROM Employees
ORDER BY salary DESC
LIMIT 1 OFFSET 2;


-- 2. Remove Duplicate Records
DELETE e1
FROM Employees e1
JOIN Employees e2
ON e1.emp_name = e2.emp_name
AND e1.emp_id > e2.emp_id;


-- 3. Find Records Common in Two Tables

CREATE TABLE Managers (
    emp_id INT
);

INSERT INTO Managers VALUES
(1), (3), (5);

SELECT e.emp_id, e.emp_name
FROM Employees e
INNER JOIN Managers m
ON e.emp_id = m.emp_id;


-- 4. Find Employees Hired in Last 6 Months

SELECT *
FROM Employees
WHERE hire_date >= DATE_SUB(CURDATE(), INTERVAL 6 MONTH);


-- 5. Find Continuous Duplicate Values

CREATE TABLE Numbers (
    id INT,
    value INT
);

INSERT INTO Numbers VALUES
(1, 10),
(2, 10),
(3, 10),
(4, 20),
(5, 30),
(6, 30);

SELECT DISTINCT n1.value
FROM Numbers n1
JOIN Numbers n2
ON n1.id = n2.id + 1
JOIN Numbers n3
ON n2.id = n3.id + 1
WHERE n1.value = n2.value
AND n2.value = n3.value;
