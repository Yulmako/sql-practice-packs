# Solutions · Practice Pack · SQL Level 1 · Lesson 2

Every solution below was run on PostgreSQL before publishing.

## 1. Challenge 1

```sql
SELECT job_title, city, level
FROM jobs
WHERE level = 'Junior'
  AND (city = 'Berlin' OR city = 'Lisbon');
```

**Result**

| job_title | city | level |
|---|---|---|
| Data Analyst | Berlin | Junior |
| Reporting Analyst | Lisbon | Junior |
| Data Analyst | Lisbon | Junior |
| BI Analyst | Berlin | Junior |

*4 rows*

## 2. Challenge 2

```sql
SELECT job_title, company, salary_k
FROM jobs
WHERE work_mode IN ('Remote', 'Hybrid')
  AND salary_k BETWEEN 50 AND 70
ORDER BY salary_k DESC;
```

**Result**

| job_title | company | salary_k |
|---|---|---|
| Analytics Engineer | Brightlane | 58 |
| BI Analyst | Harbor & Co | 52 |
| Data Analyst | Harbor & Co | 50 |

*3 rows, in this order*

## 3. Your turn

```sql
SELECT job_title, city, salary_k
FROM jobs
WHERE level = 'Mid'
  AND city NOT IN ('London', 'Dublin')
ORDER BY salary_k DESC;
```

**Result**

| job_title | city | salary_k |
|---|---|---|
| Analytics Engineer | Lisbon | 58 |
| Data Analyst | Berlin | 55 |

*2 rows, in this order*

## 4. Two conditions

```sql
SELECT *
FROM jobs
WHERE level = 'Senior'
  AND city = 'London';
```

**Result**

| id | job_title | company | city | work_mode | level | salary_k |
|---|---|---|---|---|---|---|
| 14 | Analytics Engineer | Tidewater Health | London | Remote | Senior | 78 |

*1 row*

## 5. Either city

```sql
SELECT job_title, city
FROM jobs
WHERE city = 'Warsaw'
  OR city = 'Dublin';
```

**Result**

| job_title | city |
|---|---|
| Data Analyst | Warsaw |
| Data Analyst | Dublin |
| Reporting Analyst | Warsaw |
| Data Engineer | Dublin |

*4 rows*

## 6. A list of titles

```sql
SELECT job_title, company
FROM jobs
WHERE job_title IN (
  'Data Analyst',
  'BI Analyst',
  'Reporting Analyst'
);
```

**Result**

| job_title | company |
|---|---|
| Data Analyst | Brightlane |
| BI Analyst | Kestrel Labs |
| Reporting Analyst | Lumen Foods |
| Data Analyst | Pinecrest Bank |
| Data Analyst | Harbor & Co |
| BI Analyst | Orbitwise |
| Data Analyst | Kestrel Labs |
| Reporting Analyst | Pinecrest Bank |
| Data Analyst | Tidewater Health |
| BI Analyst | Harbor & Co |

*10 rows*

## 7. Not remote

```sql
SELECT job_title, work_mode
FROM jobs
WHERE NOT work_mode = 'Remote';
```

**Result**

| job_title | work_mode |
|---|---|
| Data Analyst | Hybrid |
| BI Analyst | Office |
| Data Analyst | Office |
| Analytics Engineer | Hybrid |
| Data Analyst | Hybrid |
| BI Analyst | Office |
| Data Analyst | Office |
| Data Engineer | Office |
| Data Analyst | Hybrid |

*9 rows*

## 8. A salary range

```sql
SELECT job_title, salary_k
FROM jobs
WHERE salary_k BETWEEN 60 AND 80
ORDER BY salary_k ASC;
```

**Result**

| job_title | salary_k |
|---|---|
| BI Analyst | 63 |
| Data Engineer | 66 |
| BI Analyst | 71 |
| Analytics Engineer | 78 |

*4 rows, in this order*

## 9. Brackets needed

```sql
SELECT job_title, work_mode, salary_k
FROM jobs
WHERE level = 'Junior'
  AND (work_mode = 'Remote'
       OR work_mode = 'Hybrid')
ORDER BY salary_k DESC;
```

**Result**

| job_title | work_mode | salary_k |
|---|---|---|
| BI Analyst | Remote | 52 |
| Data Analyst | Hybrid | 50 |
| Data Analyst | Hybrid | 47 |
| Data Analyst | Hybrid | 45 |
| Reporting Analyst | Remote | 38 |
| Reporting Analyst | Remote | 36 |

*6 rows, in this order*

## 10. Top two outside Berlin

```sql
SELECT job_title, city, salary_k
FROM jobs
WHERE NOT city = 'Berlin'
  AND NOT level = 'Senior'
ORDER BY salary_k DESC
LIMIT 2;
```

**Result**

| job_title | city | salary_k |
|---|---|---|
| Data Engineer | Dublin | 66 |
| BI Analyst | London | 63 |

*2 rows, in this order*

## 11. Lisbon on a budget

```sql
SELECT job_title, city, work_mode, salary_k
FROM jobs
WHERE city IN ('Lisbon', 'Warsaw')
  AND salary_k BETWEEN 35 AND 50
  AND NOT work_mode = 'Office'
ORDER BY salary_k ASC;
```

**Result**

| job_title | city | work_mode | salary_k |
|---|---|---|---|
| Reporting Analyst | Warsaw | Remote | 36 |
| Reporting Analyst | Lisbon | Remote | 38 |
| Data Analyst | Lisbon | Hybrid | 47 |

*3 rows, in this order*
