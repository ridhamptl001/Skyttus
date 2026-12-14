-- Create database
CREATE DATABASE company_db;

-- Select database
USE company_db;


-- Create employees table
CREATE TABLE employees (
    emp_id INT,
    emp_name VARCHAR(50),
    dept_id INT,
    salary INT
);


-- Create departments table
CREATE TABLE departments (
    dept_id INT,
    dept_name VARCHAR(50)
);


-- Insert sample data into departments
INSERT INTO departments (dept_id, dept_name)
VALUES
(1, 'HR'),
(2, 'IT'),
(3, 'Finance'),
(4, 'Marketing');

-- Insert sample data into employees
INSERT INTO employees (emp_id, emp_name, dept_id, salary)
VALUES
(101, 'Rahul', 1, 40000),
(102, 'Priya', 2, 60000),
(103, 'Aman', 2, 55000),
(104, 'Neha', 3, 70000),
(105, 'Riya', 2, 45000),
(106, 'Karan', NULL, 35000),
(107, 'Anjali', 4, 52000);

-- Task 1: Display employee name with department name

SELECT
    employees.emp_name,
    departments.dept_name
FROM employees
INNER JOIN departments
ON employees.dept_id = departments.dept_id;

-- Task 2: Display employees earning more than 50,000

SELECT *
FROM employees
WHERE salary > 50000;

-- Task 3: Display department-wise total salary


SELECT
    departments.dept_name,
    SUM(employees.salary) AS total_salary
FROM employees
INNER JOIN departments
ON employees.dept_id = departments.dept_id
GROUP BY departments.dept_name;



-- Task 4: Display departments with more than 2 employees


SELECT
    departments.dept_name,
    COUNT(employees.emp_id) AS total_employees
FROM departments
INNER JOIN employees
ON departments.dept_id = employees.dept_id
GROUP BY departments.dept_id, departments.dept_name
HAVING COUNT(employees.emp_id) > 2;


-- Task 5: Display employees without a department

SELECT
    employees.emp_id,
    employees.emp_name,
    employees.salary
FROM employees
LEFT JOIN departments
ON employees.dept_id = departments.dept_id
WHERE departments.dept_id IS NULL;
