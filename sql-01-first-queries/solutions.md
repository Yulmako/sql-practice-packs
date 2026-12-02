# Solutions · Practice Pack · SQL for Beginners #1

Every solution below was run on PostgreSQL before publishing.

## 1. Challenge 1

```sql
SELECT first_name, country
FROM students
WHERE course = 'Python';
```

**Result**

| first_name | country |
|---|---|
| Mateo | Spain |
| Noah | Canada |
| Omar | Egypt |

*3 rows*

## 2. Challenge 2

```sql
SELECT first_name, streak_days
FROM students
WHERE course = 'Data Analytics'
ORDER BY streak_days DESC
LIMIT 2;
```

**Result**

| first_name | streak_days |
|---|---|
| Arjun | 17 |
| Chloe | 10 |

*2 rows, in this order*

## 3. Your turn

```sql
SELECT first_name, hours_studied
FROM students
ORDER BY hours_studied ASC
LIMIT 4;
```

**Result**

| first_name | hours_studied |
|---|---|
| Sofia | 9 |
| Omar | 12 |
| Amara | 15 |
| Mateo | 18 |

*4 rows, in this order*

## 4. Every column, one country

```sql
SELECT *
FROM students
WHERE country = 'Kazakhstan';
```

**Result**

| id | first_name | country | course | hours_studied | streak_days | joined_on |
|---|---|---|---|---|---|---|
| 1 | Aisha | Kazakhstan | SQL | 34 | 12 | 2026-03-02 |

*1 row*

## 5. Just getting started

```sql
SELECT first_name, course
FROM students
WHERE hours_studied < 15;
```

**Result**

| first_name | course |
|---|---|
| Sofia | SQL |
| Omar | Python |

*2 rows*

## 6. Top five

```sql
SELECT first_name, country, hours_studied
FROM students
ORDER BY hours_studied DESC
LIMIT 5;
```

**Result**

| first_name | country | hours_studied |
|---|---|---|
| Liam | Ireland | 41 |
| Aisha | Kazakhstan | 34 |
| Arjun | India | 30 |
| Daniel | Mexico | 28 |
| Noah | Canada | 27 |

*5 rows, in this order*

## 7. AI students by streak

```sql
SELECT first_name, streak_days
FROM students
WHERE course = 'AI'
ORDER BY streak_days DESC;
```

**Result**

| first_name | streak_days |
|---|---|
| Elena | 6 |
| Amara | 3 |

*2 rows, in this order*

## 8. Who needs encouragement?

```sql
SELECT first_name, streak_days
FROM students
ORDER BY streak_days ASC
LIMIT 1;
```

**Result**

| first_name | streak_days |
|---|---|
| Sofia | 2 |

*1 row, in this order*

## 9. Alphabetical class list

```sql
SELECT first_name, course
FROM students
ORDER BY first_name;
```

**Result**

| first_name | course |
|---|---|
| Aisha | SQL |
| Amara | AI |
| Arjun | Data Analytics |
| Chloe | Data Analytics |
| Daniel | SQL |
| Elena | AI |
| Liam | Data Analytics |
| Mateo | Python |
| Noah | Python |
| Omar | Python |
| Sofia | SQL |
| Yuki | SQL |

*12 rows, in this order*

## 10. Fix it: the quotes

```sql
SELECT first_name
FROM students
WHERE country = 'Japan';
```

The starting query fails with error `42703`: column "Japan" does not exist.

**Result**

| first_name |
|---|
| Yuki |

*1 row*

## 11. Fix it: clause order

```sql
SELECT first_name, hours_studied
FROM students
ORDER BY hours_studied DESC
LIMIT 3;
```

The starting query fails with error `42601`: syntax error at or near "ORDER".

**Result**

| first_name | hours_studied |
|---|---|
| Liam | 41 |
| Aisha | 34 |
| Arjun | 30 |

*3 rows, in this order*
