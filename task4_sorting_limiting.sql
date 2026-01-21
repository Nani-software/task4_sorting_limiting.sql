-- Task 4: Sorting and Limiting Data
-- SQL Developer Internship - Elevate Labs

-- Use database
USE intern_training_db;

-- 1. Sort data using ORDER BY (Ascending - default)
SELECT *
FROM students
ORDER BY age;

-- 2. Sort data using ORDER BY (Descending)
SELECT *
FROM students
ORDER BY age DESC;

-- 3. Sort using multiple columns
SELECT *
FROM students
ORDER BY age DESC, name ASC;

-- 4. Limit number of results
SELECT *
FROM students
ORDER BY age DESC
LIMIT 3;

-- 5. Combine ORDER BY with WHERE
SELECT *
FROM students
WHERE age >= 21
ORDER BY age DESC;

-- 6. Pagination using LIMIT and OFFSET (Page 1)
SELECT *
FROM students
ORDER BY student_id
LIMIT 2 OFFSET 0;

-- 7. Pagination using LIMIT and OFFSET (Page 2)
SELECT *
FROM students
ORDER BY student_id
LIMIT 2 OFFSET 2;

-- 8. Leaderboard-style query (Top oldest students)
SELECT
    name,
    age
FROM students
ORDER BY age DESC
LIMIT 5;

-- 9. Sorting using column alias
SELECT
    name AS Student_Name,
    age AS Student_Age
FROM students
ORDER BY Student_Age DESC;

-- 10. Edge case: LIMIT without ORDER BY
SELECT *
FROM students
LIMIT 2;
