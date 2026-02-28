🎓 SQL Mini Project – Student Course Management System

This project demonstrates a relational database system using MySQL.

It models a real-world scenario where students enroll in different courses.  
The goal of this project is to practice relational database concepts required for backend validation and database testing as a QA Engineer.

---

🛠 Tools Used

- MySQL
- DBGate
- Git
- GitHub

---

🗂 Database Name

PROJECT01

---

📊 Database Design

The project consists of 3 tables:

1️⃣ Student Table

Stores student details.

| Column       | Type     | Description |
|--------------|----------|-------------|
| RollNumber   | BIGINT   | Primary Key |
| Name         | VARCHAR  | Student Name |
| Age          | INT      | Student Age |
| Phone        | BIGINT   | Contact Number |

---

2️⃣ Course Table

Stores available courses.

| Column | Type    | Description |
|--------|---------|-------------|
| ID     | BIGINT  | Primary Key |
| Name   | VARCHAR | Course Name |
| Price  | INT     | Course Fee |

---

3️⃣ StudentCourse Table

Mapping table to implement a many-to-many relationship between Student and Course.

| Column     | Type   | Description |
|------------|--------|-------------|
| StudentID  | BIGINT | Foreign Key → Student.RollNumber |
| CourseID   | BIGINT | Foreign Key → Course.ID |

---

🔗 Relationships

- One Student can enroll in multiple Courses.
- One Course can have multiple Students.
- Implemented using a junction table (StudentCourse).
- Foreign keys enforce referential integrity.

---

📚 SQL Concepts Covered

- CREATE DATABASE
- CREATE TABLE
- PRIMARY KEY
- FOREIGN KEY
- INSERT
- SELECT
- INNER JOIN
- GROUP BY
- COUNT()
- Table Relationships
- Many-to-Many Mapping

---

🔍 Sample Queries

### Get All Students with Their Courses

```sql
SELECT S.Name AS StudentName, C.Name AS CourseName
FROM Student S
JOIN StudentCourse SC ON S.RollNumber = SC.StudentID
JOIN Course C ON SC.CourseID = C.ID;
