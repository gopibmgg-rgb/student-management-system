
CREATE DATABASE StudentDB;

USE StudentDB;

CREATE TABLE Department (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50)
);

CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50) NOT NULL,
    age INT,
    dept_id INT,
    marks INT,
    FOREIGN KEY (dept_id) REFERENCES Department(dept_id)
);

INSERT INTO Department VALUES
(1, 'ECE'),
(2, 'CSE'),
(3, 'EEE');

INSERT INTO Student VALUES
(101, 'Arun', 21, 1, 85),
(102, 'Priya', 22, 2, 90),
(103, 'Kavin', 21, 1, 75),
(104, 'Divya', 22, 3, 65),
(105, 'Rahul', 21, 2, 95);

-- Display all students
SELECT * FROM Student;

-- Display students with marks above 80
SELECT * FROM Student
WHERE marks > 80;

-- Sort students by marks
SELECT * FROM Student
ORDER BY marks DESC;

-- Count total students
SELECT COUNT(*) AS Total_Students
FROM Student;

-- Calculate average marks
SELECT AVG(marks) AS Average_Marks
FROM Student;

-- Department-wise student count
SELECT dept_id, COUNT(*) AS Total
FROM Student
GROUP BY dept_id;

-- Join Student and Department tables
SELECT
    Student.student_name,
    Department.dept_name,
    Student.marks
FROM Student
INNER JOIN Department
ON Student.dept_id = Department.dept_id;

-- Update student marks
UPDATE Student
SET marks = 88
WHERE student_id = 101;

-- Delete a student record
DELETE FROM Student
WHERE student_id = 105;

-- Display final records
SELECT * FROM Student;
