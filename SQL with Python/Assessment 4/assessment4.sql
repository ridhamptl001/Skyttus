USE company_db;


-- Task 1: Find employees earning more than average salary

SELECT *
FROM employees
WHERE salary > (
    SELECT AVG(salary)
    FROM employees
);


-- Task 2: Find department with highest total salary

SELECT
    d.dept_id,
    d.dept_name,
    SUM(e.salary) AS total_salary
FROM departments d
INNER JOIN employees e
ON d.dept_id = e.dept_id
GROUP BY d.dept_id, d.dept_name
HAVING SUM(e.salary) = (
    SELECT MAX(department_salary)
    FROM (
        SELECT SUM(salary) AS department_salary
        FROM employees
        WHERE dept_id IS NOT NULL
        GROUP BY dept_id
    ) AS salary_data
);


-- Task 3: Display employee with second highest salary

SELECT *
FROM employees
WHERE salary = (
    SELECT MAX(salary)
    FROM employees
    WHERE salary < (
        SELECT MAX(salary)
        FROM employees
    )
);


-- Task 4: Display employees working in same department as "Amit"

SELECT *
FROM employees
WHERE dept_id IN (
    SELECT dept_id
    FROM employees
    WHERE emp_name = 'Amit'
)
AND emp_name <> 'Amit';
