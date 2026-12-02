# Practice Pack · SQL for Beginners #1

*SQL Foundations · Episode 1 — SQL for Beginners: Start Learning SQL in 10 Minutes*

Practise on the same students table from the video: the two challenges, the exercise left for you, and eight new ones. Load practice.sql into any PostgreSQL 14+ database (or a free online PostgreSQL playground), then write each query yourself before checking solutions.md. Every exercise uses only what Episode 1 teaches.

## Setup

1. Open any PostgreSQL 14+ database (local, or a free online PostgreSQL playground).
2. Run `practice.sql`. It creates the `students` table used in the video.
3. Write each query yourself, run it, then compare with `solutions.md`.

## Review the video

### 1. Challenge 1  ·  *easy*

Show the first name and country of every student taking the Python course.

_Solved in the video._

**Requirements**

- Columns: first_name, country
- Only Python students

<details><summary>Hints</summary>

- You need SELECT, FROM and WHERE
- Python is text, so it goes in single quotes

</details>

### 2. Challenge 2  ·  *medium*

Find the two Data Analytics students with the longest study streaks. Show first name and streak_days, longest first.

_Solved in the video._

**Requirements**

- Only Data Analytics students
- Longest streak first
- Two rows

<details><summary>Hints</summary>

- Filter with WHERE, then sort with ORDER BY … DESC
- Finish with LIMIT 2

</details>

## Your turn (from the video)

### 3. Your turn  ·  *easy*

Show the first name and hours studied of the four students with the fewest study hours, fewest first.

_Not solved in the video._

**Requirements**

- Columns: first_name, hours_studied
- Fewest hours first
- Four rows

<details><summary>Hints</summary>

- Smallest first is ascending order: ASC

</details>

## Extra practice

### 4. Every column, one country  ·  *easy*

Show every column for the students from Kazakhstan.

**Requirements**

- All columns
- Only students whose country is Kazakhstan

<details><summary>Hints</summary>

- * selects every column
- Text values go in single quotes

</details>

### 5. Just getting started  ·  *easy*

List the first name and course of every student with fewer than 15 study hours.

**Requirements**

- Columns: first_name, course
- hours_studied below 15 (not including 15)

<details><summary>Hints</summary>

- 'Fewer than' is the < operator

</details>

### 6. Top five  ·  *easy*

Show the first name, country and hours studied of the five students with the most study hours, most first.

**Requirements**

- Columns: first_name, country, hours_studied
- Most hours first
- Five rows

<details><summary>Hints</summary>

- Sort first, then limit

</details>

### 7. AI students by streak  ·  *medium*

Show the first name and streak days of every AI student, longest streak first.

**Requirements**

- Only the AI course
- Longest streak first

<details><summary>Hints</summary>

- Filter with WHERE before you sort

</details>

### 8. Who needs encouragement?  ·  *medium*

Find the one student with the shortest study streak. Show their first name and streak days.

**Requirements**

- Exactly one row

<details><summary>Hints</summary>

- Shortest first means ascending order
- LIMIT 1 keeps only the first row

</details>

### 9. Alphabetical class list  ·  *easy*

List every student's first name and course, sorted alphabetically by first name.

**Requirements**

- Columns: first_name, course
- A to Z by first name

<details><summary>Hints</summary>

- ORDER BY works on text too; ascending text order is A to Z

</details>

### 10. Fix it: the quotes  ·  *easy*

This query should list the students from Japan, but PostgreSQL rejects it. Find the mistake and fix it.

_Fix the bug._

Starting query:

```sql
SELECT first_name
FROM students
WHERE country = "Japan";
```

<details><summary>Hints</summary>

- Read the error message: what does PostgreSQL think "Japan" is?

</details>

### 11. Fix it: clause order  ·  *medium*

This query should show the three students with the most study hours, but it is a syntax error. Fix it without changing what it asks for.

_Fix the bug._

Starting query:

```sql
SELECT first_name, hours_studied
FROM students
LIMIT 3
ORDER BY hours_studied DESC;
```

<details><summary>Hints</summary>

- Written order: SELECT, FROM, WHERE, ORDER BY, LIMIT

</details>
