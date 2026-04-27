# Student Management System - SQL Project

Clean SQL files without comments for easy execution.

## Files

- `01_create_schema.sql` - Database schema (3 tables)
- `02_insert_data.sql` - Sample data (5 students, 5 courses, 14 enrollments)
- `03_basic_queries.sql` - Basic CRUD operations
- `04_joins_aggregates.sql` - JOINs and aggregate functions
- `05_practical_queries.sql` - Practical business queries

## Quick Start

```bash
sqlite3 student_db.db
.read 01_create_schema.sql
.read 02_insert_data.sql
.read 03_basic_queries.sql
.read 04_joins_aggregates.sql
.read 05_practical_queries.sql
```

## Schema

- **Students** - Student information with GPA
- **Courses** - Course catalog with departments
- **Enrollments** - Student-course relationships with grades

## Features

- SELECT, INSERT, UPDATE, DELETE operations
- INNER JOIN and LEFT JOIN
- GROUP BY, HAVING, ORDER BY
- Aggregate functions (COUNT, SUM, AVG, MIN, MAX)
- Subqueries
- Views
- Date functions
- String concatenation
