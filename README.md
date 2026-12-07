# final_sql

# 🎓 University Database Management System (MySQL)

## 📌 Project Overview

The **University Database Management System** is a SQL-based project designed to manage university-related information efficiently.

This project uses MySQL to store and manage data about students, departments, courses, instructors, and student enrollments.

It demonstrates practical applications of SQL queries, database relationships, joins, aggregate functions, subqueries, and window functions.

## 🎯 Project Objectives

- Create and manage a university database.
- Store student and instructor information.
- Manage departments and courses.
- Track student course enrollments.
- Perform CRUD operations.
- Retrieve meaningful information using SQL queries.
- Understand relationships between multiple tables.

## 🗄️ Database Structure

**Database Name:** `UniversityDB`

The project contains five main tables:

| Table Name | Description |
|---|---|
| Departments | Stores department information |
| Students | Stores student details |
| Courses | Stores course information |
| Instructors | Stores instructor details |
| Enrollments | Manages student course enrollments |

## 🔑 Database Relationships

- Departments → Courses (One-to-Many)
- Departments → Instructors (One-to-Many)
- Students → Enrollments (One-to-Many)
- Courses → Enrollments (One-to-Many)

**Primary Keys:** Used to uniquely identify records.

**Foreign Keys:** Used to establish relationships between tables.

## ⚙️ SQL Concepts Covered

This project covers the following SQL concepts:

### 1. Database & Table Management
- CREATE DATABASE
- USE
- CREATE TABLE
- PRIMARY KEY
- FOREIGN KEY

### 2. CRUD Operations
- INSERT
- SELECT
- UPDATE
- DELETE

### 3. Filtering & Sorting
- WHERE
- ORDER BY
- DISTINCT
- LIKE
- BETWEEN
- IN
- LIMIT

### 4. Aggregate Functions
- COUNT()
- SUM()
- AVG()
- MIN()
- MAX()

### 5. Grouping Operations
- GROUP BY
- HAVING

### 6. Joins
- INNER JOIN
- LEFT JOIN
- RIGHT JOIN

### 7. Advanced SQL Concepts
- Subqueries
- CASE Expression
- Window Functions
- Running Total
- CONCAT()
- UPPER()
- LOWER()
- YEAR()
- DATEDIFF()
- TIMESTAMPDIFF()

## 📊 Project Queries & Analysis

The project includes 16 major SQL queries covering:

1. Students enrolled after 2022.
2. Courses offered by the Mathematics department.
3. Count of students enrolled in each course.
4. Students enrolled in both SQL and Data Structures.
5. Students enrolled in SQL or Data Structures.
6. Average credits of all courses.
7. Maximum instructor salary.
8. Number of instructors in Computer Science.
9. Students enrolled in each department.
10. INNER JOIN between students and courses.
11. LEFT JOIN to display student enrollment details.
12. Subquery to find students enrolled in multiple courses.
13. Extract year from enrollment date.
14. Concatenate instructor full names.
15. Running total using window functions.
16. CASE expression to classify students as Senior or Junior.

Additional queries demonstrate filtering, sorting, date functions, string functions, and aggregate operations.

## 🛠️ Technologies Used

- **Database:** MySQL
- **Language:** SQL
- **Tool:** MySQL Workbench

## ▶️ How to Run the Project

1. Install MySQL Server on your computer.
2. Open MySQL Workbench.
3. Create a new SQL query tab.
4. Copy the project SQL code.
5. Execute the complete script.
6. Use the following command to access the database:

```sql
USE UniversityDB;
```

7. Run SELECT queries to explore the database.

## 📚 Learning Outcomes

Through this project, I gained practical knowledge of:

- Database creation and management.
- Designing relational databases.
- Understanding primary and foreign keys.
- Performing CRUD operations.
- Writing SQL queries using different clauses.
- Working with multiple tables using joins.
- Applying aggregate and string functions.
- Using subqueries and window functions.
- Analyzing university-related data.

## 👨‍💻 Author

**Hitesh**

Student | Aspiring Data Analyst

## ⭐ Conclusion

This project helped me strengthen my understanding of MySQL and relational database management.

It demonstrates how SQL can be used to organize, manage, retrieve, and analyze data in a real-world university management scenario.

---

⭐ If you find this project useful, feel free to explore the SQL queries and learn from them!
