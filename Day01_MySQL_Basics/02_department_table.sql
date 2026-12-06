-- Course: MySQL Practical
-- Session: Day 01 - MySQL Basics
-- Topic: Department Table
-- Purpose: Create the department table in college_db
-- Author: Simren Aby
-- Date: 02-12-2026

USE college_db;

CREATE TABLE department (
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(50) NOT NULL UNIQUE,
    building VARCHAR(50) DEFAULT 'Main Block'
);

-- Check the table structure.
DESCRIBE department;