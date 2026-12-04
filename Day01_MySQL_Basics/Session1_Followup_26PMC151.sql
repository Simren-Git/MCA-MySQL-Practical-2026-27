-- Session 1 Follow-up: Managing and Querying the College Database

USE college_db;

-- PART A: Insert sample data

-- Add two departments and check their IDs.
INSERT INTO department (department_name, building)
VALUES ('Science', 'Block C'),
       ('Arts', 'Block D');

SELECT * FROM department;

-- Add four students.
INSERT INTO student (student_name, email, age, admission_date, department_id)
VALUES ('Priya Sharma', 'priya@gmail.com', 19, '2026-06-15', 1),
       ('Rahul Nair', 'rahul@gmail.com', 22, '2025-06-01', 2),
       ('Meera Joseph', 'meera@gmail.com', 20, '2026-07-10', 1),
       ('Amit Singh', 'amit@gmail.com', 18, '2026-06-20', 3);

-- Add three courses. Duration is stored in months.
INSERT INTO course (course_name, course_code, duration_months, course_fee, status)
VALUES ('BSc Computer Science', 'CS101', 36, 45000.00, 'Active'),
       ('BCom', 'CM101', 36, 30000.00, 'Active'),
       ('BA English', 'EN101', 36, 25000.00, 'Inactive');


-- PART B: Update and delete records

-- Exercise 1: Move Arun Kumar to Commerce.
UPDATE student
SET department_id = 2
WHERE email = 'arun@gmail.com';

-- Exercise 2: Increase every course fee by 10%.
UPDATE course
SET course_fee = course_fee * 1.10;

-- Exercise 4: Try deleting Science while Amit still belongs to it.
-- Expected result: MySQL rejects this because of the foreign key.
DELETE FROM department
WHERE department_id = 3;

-- Exercise 3: Delete Amit after observing the foreign key error.
DELETE FROM student
WHERE email = 'amit@gmail.com';


-- PART C: Change the table structure

-- Exercise 5: Add a phone number column.
ALTER TABLE student
ADD COLUMN phone_number VARCHAR(15);

-- Exercise 6: Allow longer student names and keep the name required.
ALTER TABLE student
MODIFY COLUMN student_name VARCHAR(100) NOT NULL;

-- Exercise 7: Remove the building column.
ALTER TABLE department
DROP COLUMN building;


-- PART D: Query the data

-- Exercise 8: Find students older than 20 in department 1.
SELECT * FROM student
WHERE age > 20 AND department_id = 1;

-- Exercise 9: Find students with Gmail addresses.
SELECT * FROM student
WHERE email LIKE '%@gmail.com';

-- Exercise 10: Show the newest admissions first.
SELECT * FROM student
ORDER BY admission_date DESC;

-- Exercise 11: Find the total number of students and their average age.
SELECT COUNT(*) AS total_students FROM student;
SELECT AVG(age) AS average_age FROM student;

-- Exercise 12: Count the students in each department.
SELECT department_id, COUNT(*) AS student_count
FROM student
GROUP BY department_id;

-- Exercise 13: Show each student's name, email, and department.
SELECT student.student_name, student.email, department.department_name
FROM student
INNER JOIN department
ON student.department_id = department.department_id;