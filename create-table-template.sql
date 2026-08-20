CREATE TABLE employee (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(100) NOT NULL,
    department VARCHAR(50) NOT NULL,
    salary DECIMAL(10,2) NOT NULL
);


INSERT INTO employee(emp_id, emp_name, department, salary) VALUES
(001, 'Samarth', 'Finance', 45000),
(002, 'Raman', 'HR', 75000),
(003, 'Shreya', 'Sales', 40000),
(004, 'Saha', 'Sales', 50000),
(005, 'Ishika', 'Finance', 65000);


CREATE TABLE employee_details(
    emp_id INT PRIMARY KEY,
    phone_no VARCHAR(15),
    FOREIGN KEY (emp_id) REFERENCES employee(emp_id)
);

INSERT INTO employee_details(emp_id, phone_no) VALUES
(001, '1245078964'),
(002, '2345781457'),
(003, '5421786145'),
(004, '3222541786'),
(005, '5541278639');
-- Display all students
SELECT * FROM students;

-- Display all departments
SELECT * FROM departments;

-- Display all courses
SELECT * FROM courses;

-- Display students with marks greater than 80
SELECT * 
FROM students
WHERE marks > 80;

-- Display female students
SELECT *
FROM students
WHERE gender = 'Female';

-- Display students in descending order of marks
SELECT *
FROM students
ORDER BY marks DESC;

-- Display student names and marks
SELECT student_name, marks
FROM students;

-- COUNT: Number of students
SELECT COUNT(*) AS total_students
FROM students;

-- AVG: Average marks
SELECT AVG(marks) AS average_marks
FROM students;

-- MAX: Highest marks
SELECT MAX(marks) AS highest_marks
FROM students;

-- MIN: Lowest marks
SELECT MIN(marks) AS lowest_marks
FROM students;

-- SUM: Total marks
SELECT SUM(marks) AS total_marks
FROM students;

-- Count students in each department
SELECT department_id, COUNT(*) AS number_of_students
FROM students
GROUP BY department_id;

-- Average marks in each department
SELECT department_id, AVG(marks) AS average_marks
FROM students
GROUP BY department_id;

-- Highest marks in each department
SELECT department_id, MAX(marks) AS highest_marks
FROM students
GROUP BY department_id;

-- Lowest marks in each department
SELECT department_id, MIN(marks) AS lowest_marks
FROM students
GROUP BY department_id;

-- Display students along with their department and course
SELECT 
    s.student_id,
    s.student_name,
    d.department_name,
    c.course_name,
    s.marks
FROM students s
JOIN departments d 
    ON s.department_id = d.department_id
JOIN courses c 
    ON s.course_id = c.course_id;

SELECT
    COUNT(*) AS total_students,
    AVG(marks) AS average_marks,
    MAX(marks) AS highest_marks,
    MIN(marks) AS lowest_marks,
    SUM(marks) AS total_marks
FROM students;