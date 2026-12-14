
USE internship_db;

-- Task 1: Create students table
-- Table already created, so no need to run CREATE TABLE again.

-- Insert sample student records (run only once)
INSERT INTO students
(student_id, name, department, year, marks)
VALUES
(1, 'Rahul', 'CSE', 1, 85),
(2, 'Priya', 'IT', 2, 90),
(3, 'Aman', 'CSE', 1, 70),
(4, 'Neha', 'ECE', 3, 95),
(5, 'Riya', 'IT', 2, 80),
(6, 'Karan', 'CSE', 3, 60);

-- Task 1: Display all student records
SELECT * FROM students;

-- Task 2: Display only name and department
SELECT name, department FROM students;

-- Task 3: Find students with marks greater than 75
SELECT * FROM students
WHERE marks > 75;

-- Task 4: Display students from CSE department
SELECT * FROM students
WHERE department = 'CSE';

-- Task 5: Sort students by marks in descending order
SELECT * FROM students
ORDER BY marks DESC;

-- Task 6: Display top 3 scorers
SELECT * FROM students
ORDER BY marks DESC
LIMIT 3;
