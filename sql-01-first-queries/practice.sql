-- Practice Pack · SQL for Beginners #1
-- SQL Foundations · Episode 1: SQL for Beginners: Start Learning SQL in 10 Minutes
--
-- 1. Run this whole file once in PostgreSQL 14+ to create the practice table.
-- 2. Write your answer under each exercise and run it.
-- 3. Check solutions.md.

DROP TABLE IF EXISTS students;

-- Dataset for "SQL for Beginners #1 — Your First Queries".
-- Loaded into a fresh, throwaway database before every validation run.
-- Values are chosen so that every sort in the lesson has no ties,
-- which keeps ORDER BY results deterministic.

CREATE TABLE students (
    id            integer PRIMARY KEY,
    first_name    text    NOT NULL,
    country       text    NOT NULL,
    course        text    NOT NULL,
    hours_studied integer NOT NULL,
    streak_days   integer NOT NULL,
    joined_on     date    NOT NULL
);

INSERT INTO students (id, first_name, country, course, hours_studied, streak_days, joined_on) VALUES
    (1,  'Aisha',  'Kazakhstan', 'SQL',            34, 12, '2026-03-02'),
    (2,  'Mateo',  'Spain',      'Python',         18,  4, '2026-01-15'),
    (3,  'Yuki',   'Japan',      'SQL',            22, 21, '2025-11-20'),
    (4,  'Liam',   'Ireland',    'Data Analytics', 41,  9, '2025-09-08'),
    (5,  'Amara',  'Nigeria',    'AI',             15,  3, '2026-05-11'),
    (6,  'Noah',   'Canada',     'Python',         27, 14, '2025-12-01'),
    (7,  'Sofia',  'Brazil',     'SQL',             9,  2, '2026-06-19'),
    (8,  'Arjun',  'India',      'Data Analytics', 30, 17, '2026-02-07'),
    (9,  'Elena',  'Germany',    'AI',             25,  6, '2025-10-25'),
    (10, 'Omar',   'Egypt',      'Python',         12,  8, '2026-04-03'),
    (11, 'Chloe',  'France',     'Data Analytics', 19, 10, '2026-07-14'),
    (12, 'Daniel', 'Mexico',     'SQL',            28,  5, '2026-08-30');


-- ----------------------------------------------------------------------
-- 1. Challenge 1 (easy)
-- Show the first name and country of every student taking the Python course.



-- ----------------------------------------------------------------------
-- 2. Challenge 2 (medium)
-- Find the two Data Analytics students with the longest study streaks. Show
-- first name and streak_days, longest first.



-- ----------------------------------------------------------------------
-- 3. Your turn (easy)
-- Show the first name and hours studied of the four students with the fewest
-- study hours, fewest first.



-- ----------------------------------------------------------------------
-- 4. Every column, one country (easy)
-- Show every column for the students from Kazakhstan.



-- ----------------------------------------------------------------------
-- 5. Just getting started (easy)
-- List the first name and course of every student with fewer than 15 study
-- hours.



-- ----------------------------------------------------------------------
-- 6. Top five (easy)
-- Show the first name, country and hours studied of the five students with
-- the most study hours, most first.



-- ----------------------------------------------------------------------
-- 7. AI students by streak (medium)
-- Show the first name and streak days of every AI student, longest streak
-- first.



-- ----------------------------------------------------------------------
-- 8. Who needs encouragement? (medium)
-- Find the one student with the shortest study streak. Show their first name
-- and streak days.



-- ----------------------------------------------------------------------
-- 9. Alphabetical class list (easy)
-- List every student's first name and course, sorted alphabetically by first
-- name.



-- ----------------------------------------------------------------------
-- 10. Fix it: the quotes (easy)
-- This query should list the students from Japan, but PostgreSQL rejects it.
-- Find the mistake and fix it.
-- Starting query (broken — fix it):
-- SELECT first_name
-- FROM students
-- WHERE country = "Japan";



-- ----------------------------------------------------------------------
-- 11. Fix it: clause order (medium)
-- This query should show the three students with the most study hours, but
-- it is a syntax error. Fix it without changing what it asks for.
-- Starting query (broken — fix it):
-- SELECT first_name, hours_studied
-- FROM students
-- LIMIT 3
-- ORDER BY hours_studied DESC;


