-- Course: MySQL Practical
-- Session: Day 01 - MySQL Basics
-- Topic: Database Creation
-- Purpose: Create and select college_db
-- Author: Simren Aby
-- Date: 02-12-2026

-- Create the database for Day 01.
CREATE DATABASE IF NOT EXISTS college_db;

-- Select it and check that it is active.
USE college_db;
SELECT DATABASE();