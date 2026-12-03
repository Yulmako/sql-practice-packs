-- Practice Pack · SQL Level 1 · Lesson 2
-- SQL Foundations · Episode 2: SQL WHERE with AND, OR, IN, BETWEEN: Explained for Beginners (10 Minutes) | SQL Level 1 · Lesson 2
--
-- 1. Run this whole file once in PostgreSQL 14+ to create the practice table.
-- 2. Write your answer under each exercise and run it.
-- 3. Check solutions.md.

DROP TABLE IF EXISTS students;

-- Dataset for "SQL Level 1 · Lesson 2 — Combining Conditions".
-- Loaded into a fresh, throwaway database before every validation run.
-- Fourteen invented data jobs. Every column is filled in (missing values are Lesson 3),
-- and every salary is different, so ORDER BY results have no ties.
-- salary_k is the yearly salary in thousands.

CREATE TABLE jobs (
    id        integer PRIMARY KEY,
    job_title text    NOT NULL,
    company   text    NOT NULL,
    city      text    NOT NULL,
    work_mode text    NOT NULL,
    level     text    NOT NULL,
    salary_k  integer NOT NULL
);

INSERT INTO jobs (id, job_title, company, city, work_mode, level, salary_k) VALUES
    (1, 'Data Analyst', 'Brightlane', 'Berlin', 'Hybrid', 'Junior', 45),
    (2, 'BI Analyst', 'Kestrel Labs', 'London', 'Office', 'Mid', 63),
    (3, 'Reporting Analyst', 'Lumen Foods', 'Lisbon', 'Remote', 'Junior', 38),
    (4, 'Data Engineer', 'Orbitwise', 'Berlin', 'Remote', 'Senior', 82),
    (5, 'Data Analyst', 'Pinecrest Bank', 'Warsaw', 'Office', 'Junior', 41),
    (6, 'Analytics Engineer', 'Brightlane', 'Lisbon', 'Hybrid', 'Mid', 58),
    (7, 'Data Analyst', 'Harbor & Co', 'Dublin', 'Hybrid', 'Junior', 50),
    (8, 'BI Analyst', 'Orbitwise', 'Lisbon', 'Office', 'Senior', 71),
    (9, 'Data Analyst', 'Kestrel Labs', 'Berlin', 'Office', 'Mid', 55),
    (10, 'Reporting Analyst', 'Pinecrest Bank', 'Warsaw', 'Remote', 'Junior', 36),
    (11, 'Data Engineer', 'Lumen Foods', 'Dublin', 'Office', 'Mid', 66),
    (12, 'Data Analyst', 'Tidewater Health', 'Lisbon', 'Hybrid', 'Junior', 47),
    (13, 'BI Analyst', 'Harbor & Co', 'Berlin', 'Remote', 'Junior', 52),
    (14, 'Analytics Engineer', 'Tidewater Health', 'London', 'Remote', 'Senior', 78);


-- ----------------------------------------------------------------------
-- 1. Challenge 1 (medium)
-- Find the junior jobs in Berlin or Lisbon. Show job_title, city and level.



-- ----------------------------------------------------------------------
-- 2. Challenge 2 (medium)
-- Find remote or hybrid jobs paying 50 to 70 thousand. Show job_title,
-- company and salary_k, highest first.



-- ----------------------------------------------------------------------
-- 3. Your turn (medium)
-- Find the mid-level jobs outside London and Dublin. Show job_title, city
-- and salary_k, highest paid first.



-- ----------------------------------------------------------------------
-- 4. Two conditions (easy)
-- Show every column for senior jobs in London.



-- ----------------------------------------------------------------------
-- 5. Either city (easy)
-- List the job title and city of every job in Warsaw or Dublin.



-- ----------------------------------------------------------------------
-- 6. A list of titles (easy)
-- List the job title and company for every Data Analyst, BI Analyst or
-- Reporting Analyst job.



-- ----------------------------------------------------------------------
-- 7. Not remote (easy)
-- Show the job title and work mode of every job that is not remote.



-- ----------------------------------------------------------------------
-- 8. A salary range (easy)
-- Show the job title and salary_k of jobs paying 60 to 80 thousand, lowest
-- first.



-- ----------------------------------------------------------------------
-- 9. Brackets needed (medium)
-- Find junior jobs that are remote or hybrid. Show job_title, work_mode and
-- salary_k, highest paid first.



-- ----------------------------------------------------------------------
-- 10. Top two outside Berlin (medium)
-- Find the two best-paid jobs that are not in Berlin and not senior. Show
-- job_title, city and salary_k.



-- ----------------------------------------------------------------------
-- 11. Lisbon on a budget (hard)
-- Find jobs in Lisbon or Warsaw paying 35 to 50 thousand that are not in an
-- office. Show job_title, city, work_mode and salary_k, lowest salary first.


