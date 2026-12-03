# Practice Pack · SQL Level 1 · Lesson 2

*SQL Foundations · Episode 2 — SQL WHERE with AND, OR, IN, BETWEEN: Explained for Beginners (10 Minutes) | SQL Level 1 · Lesson 2*

Practise on the same jobs table from the video: the two challenges, the exercise left for you, and eight new ones. Load practice.sql into any PostgreSQL 14+ database (or a free online PostgreSQL playground), then write each query yourself before checking solutions.md. Every exercise uses only what Lessons 1 and 2 teach.

## Setup

1. Open any PostgreSQL 14+ database (local, or a free online PostgreSQL playground).
2. Run `practice.sql`. It creates the `students` table used in the video.
3. Write each query yourself, run it, then compare with `solutions.md`.

## Review the video

### 1. Challenge 1  ·  *medium*

Find the junior jobs in Berlin or Lisbon. Show job_title, city and level.

_Solved in the video._

**Requirements**

- Columns: job_title, city, level
- Only junior jobs
- City is Berlin or Lisbon

<details><summary>Hints</summary>

- You need both AND and OR
- Check every row in your result: is it junior?

</details>

### 2. Challenge 2  ·  *medium*

Find remote or hybrid jobs paying 50 to 70 thousand. Show job_title, company and salary_k, highest first.

_Solved in the video._

**Requirements**

- Work mode Remote or Hybrid
- salary_k from 50 to 70
- Highest salary first

<details><summary>Hints</summary>

- IN for the work modes, BETWEEN for the salary
- Finish with ORDER BY … DESC

</details>

## Your turn (from the video)

### 3. Your turn  ·  *medium*

Find the mid-level jobs outside London and Dublin. Show job_title, city and salary_k, highest paid first.

_Not solved in the video._

**Requirements**

- Only Mid level
- Not in London or Dublin
- Highest salary first

<details><summary>Hints</summary>

- NOT IN excludes a list of cities

</details>

## Extra practice

### 4. Two conditions  ·  *easy*

Show every column for senior jobs in London.

**Requirements**

- All columns
- Senior level
- City is London

<details><summary>Hints</summary>

- Both conditions must be true: AND

</details>

### 5. Either city  ·  *easy*

List the job title and city of every job in Warsaw or Dublin.

**Requirements**

- Columns: job_title, city
- Warsaw or Dublin

<details><summary>Hints</summary>

- Repeat the column name on both sides of OR

</details>

### 6. A list of titles  ·  *easy*

List the job title and company for every Data Analyst, BI Analyst or Reporting Analyst job.

**Requirements**

- Columns: job_title, company
- Use IN

<details><summary>Hints</summary>

- IN takes a list in brackets, with commas

</details>

### 7. Not remote  ·  *easy*

Show the job title and work mode of every job that is not remote.

**Requirements**

- Columns: job_title, work_mode
- Use NOT

<details><summary>Hints</summary>

- NOT goes in front of the condition it flips

</details>

### 8. A salary range  ·  *easy*

Show the job title and salary_k of jobs paying 60 to 80 thousand, lowest first.

**Requirements**

- Columns: job_title, salary_k
- 60 and 80 included
- Lowest salary first

<details><summary>Hints</summary>

- BETWEEN includes both ends

</details>

### 9. Brackets needed  ·  *medium*

Find junior jobs that are remote or hybrid. Show job_title, work_mode and salary_k, highest paid first.

**Requirements**

- Junior only
- Remote or Hybrid
- Highest salary first

<details><summary>Hints</summary>

- Mixing AND and OR? Add brackets
- Or use IN

</details>

### 10. Top two outside Berlin  ·  *medium*

Find the two best-paid jobs that are not in Berlin and not senior. Show job_title, city and salary_k.

**Requirements**

- Not in Berlin
- Not Senior
- Two rows, highest salary first

<details><summary>Hints</summary>

- Two NOT conditions joined with AND
- Finish with ORDER BY … DESC and LIMIT

</details>

### 11. Lisbon on a budget  ·  *hard*

Find jobs in Lisbon or Warsaw paying 35 to 50 thousand that are not in an office. Show job_title, city, work_mode and salary_k, lowest salary first.

**Requirements**

- City Lisbon or Warsaw
- salary_k from 35 to 50
- Not Office
- Lowest salary first

<details><summary>Hints</summary>

- IN for the cities, BETWEEN for the salary, NOT for the office

</details>
