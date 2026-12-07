
-- FINAL PROJECT --


CREATE DATABASE UniversityDB;
USE UniversityDB;



CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(100)
);

CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    BirthDate DATE,
    EnrollmentDate DATE
);

CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(100),
    DepartmentID INT,
    Credits INT,
    FOREIGN KEY (DepartmentID)
    REFERENCES Departments(DepartmentID)
);

CREATE TABLE Instructors (
    InstructorID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    DepartmentID INT,
    Salary DECIMAL(10,2),
    FOREIGN KEY (DepartmentID)
    REFERENCES Departments(DepartmentID)
);

CREATE TABLE Enrollments (
    EnrollmentID INT PRIMARY KEY,
    StudentID INT,
    CourseID INT,
    EnrollmentDate DATE,
    FOREIGN KEY (StudentID)
    REFERENCES Students(StudentID),
    FOREIGN KEY (CourseID)
    REFERENCES Courses(CourseID)
);



INSERT INTO Departments VALUES
(1,'Computer Science'),
(2,'Mathematics'),
(3,'Physics');

INSERT INTO Students VALUES
(1,'John','Doe','john@gmail.com','2002-05-10','2022-08-01'),
(2,'Jane','Smith','jane@gmail.com','2001-04-12','2021-08-01'),
(3,'Alex','Brown','alex@gmail.com','2003-01-15','2023-08-01'),
(4,'Emma','Wilson','emma@gmail.com','2002-09-10','2020-08-01'),
(5,'Liam','Taylor','liam@gmail.com','2004-11-11','2024-08-01');

INSERT INTO Courses VALUES
(101,'Introduction to SQL',1,3),
(102,'Data Structures',1,4),
(103,'Calculus',2,4),
(104,'Statistics',2,3),
(105,'Physics Fundamentals',3,4);

INSERT INTO Instructors VALUES
(1,'Alice','Johnson','alice@gmail.com',1,50000),
(2,'Bob','Lee','bob@gmail.com',2,60000),
(3,'David','Clark','david@gmail.com',1,70000);

INSERT INTO Enrollments VALUES
(1,1,101,'2022-08-01'),
(2,1,102,'2022-08-01'),
(3,2,101,'2021-08-01'),
(4,2,102,'2021-08-01'),
(5,3,103,'2023-08-01'),
(6,4,104,'2020-08-01'),
(7,5,105,'2024-08-01');



-- CREATE
INSERT INTO Students
VALUES (6,'Sara','Ali','sara@gmail.com',
'2003-02-20','2024-08-01');

-- READ
SELECT * FROM Students;

-- UPDATE
UPDATE Students
SET Email='john123@gmail.com'
WHERE StudentID=1;

-- DELETE
DELETE FROM Students
WHERE StudentID=6;




-- 1. Students enrolled after 2022

SELECT *
FROM Students
WHERE EnrollmentDate > '2022-12-31';

-- 2. Courses offered by Mathematics department (limit 5)

SELECT c.*
FROM Courses c
JOIN Departments d
ON c.DepartmentID=d.DepartmentID
WHERE d.DepartmentName='Mathematics'
LIMIT 5;

-- 3. Count students enrolled in each course (>5)

SELECT CourseID,
COUNT(StudentID) AS TotalStudents
FROM Enrollments
GROUP BY CourseID
HAVING COUNT(StudentID)>5;

-- 4. Students enrolled in BOTH SQL and Data Structures

SELECT s.StudentID,
s.FirstName,
s.LastName
FROM Students s
JOIN Enrollments e
ON s.StudentID=e.StudentID
JOIN Courses c
ON e.CourseID=c.CourseID
WHERE c.CourseName IN
('Introduction to SQL','Data Structures')
GROUP BY s.StudentID,s.FirstName,s.LastName
HAVING COUNT(DISTINCT c.CourseName)=2;

-- 5. Students enrolled in SQL OR Data Structures

SELECT DISTINCT s.*
FROM Students s
JOIN Enrollments e
ON s.StudentID=e.StudentID
JOIN Courses c
ON e.CourseID=c.CourseID
WHERE c.CourseName IN
('Introduction to SQL','Data Structures');

-- 6. Average credits of all courses

SELECT AVG(Credits) AS AverageCredits
FROM Courses;

-- 7. Maximum salary of instructors

SELECT MAX(Salary) AS HighestSalary
FROM Instructors;

-- 8. Number of instructors in Computer Science

SELECT COUNT(*) AS TotalInstructors
FROM Instructors i
JOIN Departments d
ON i.DepartmentID=d.DepartmentID
WHERE d.DepartmentName='Computer Science';

-- 9. Count students enrolled in each department

SELECT d.DepartmentName,
COUNT(e.StudentID) AS TotalStudents
FROM Departments d
JOIN Courses c
ON d.DepartmentID=c.DepartmentID
JOIN Enrollments e
ON c.CourseID=e.CourseID
GROUP BY d.DepartmentName;

-- 10. INNER JOIN

SELECT s.StudentID,
s.FirstName,
c.CourseName
FROM Students s
INNER JOIN Enrollments e
ON s.StudentID=e.StudentID
INNER JOIN Courses c
ON e.CourseID=c.CourseID;

-- 11. LEFT JOIN

SELECT s.StudentID,
s.FirstName,
c.CourseName
FROM Students s
LEFT JOIN Enrollments e
ON s.StudentID=e.StudentID
LEFT JOIN Courses c
ON e.CourseID=c.CourseID;

-- 12. SUBQUERY

SELECT *
FROM Students
WHERE StudentID IN (
      SELECT StudentID
      FROM Enrollments
      GROUP BY StudentID
      HAVING COUNT(*) > 1
);

-- 13. Extract year from enrollment date

SELECT StudentID,
YEAR(EnrollmentDate) AS EnrollYear
FROM Students;

-- 14. Concatenate instructor full name

SELECT CONCAT(FirstName,' ',LastName) AS FullName
FROM Instructors;

-- 15. Running total using WINDOW FUNCTION

SELECT StudentID,
COUNT(*) AS TotalCourses,
SUM(COUNT(*))
OVER(ORDER BY StudentID) AS RunningTotal
FROM Enrollments
GROUP BY StudentID;

-- 16. CASE Expression (Senior / Junior)

SELECT StudentID,
FirstName,
CASE
    WHEN TIMESTAMPDIFF
    (YEAR,EnrollmentDate,CURDATE()) > 4
    THEN 'Senior'
    ELSE 'Junior'
END AS StudentLevel
FROM Students;



-- ORDER BY

SELECT *
FROM Students
ORDER BY LastName ASC;

-- WHERE

SELECT *
FROM Students
WHERE FirstName='John';

-- STRING FUNCTIONS

SELECT UPPER(FirstName) AS UpperName,
LOWER(LastName) AS LowerName
FROM Students;

-- DATE FUNCTIONS

SELECT CURDATE() AS TodayDate;

SELECT StudentID,
DATEDIFF(CURDATE(),EnrollmentDate) AS DaysEnrolled
FROM Students;

-- AGGREGATE FUNCTIONS

SELECT COUNT(*) AS TotalStudents FROM Students;

SELECT MIN(Credits) AS MinCredits FROM Courses;

SELECT MAX(Credits) AS MaxCredits FROM Courses;

SELECT AVG(Credits) AS AvgCredits FROM Courses;

SELECT SUM(Credits) AS TotalCredits FROM Courses;

-- GROUP BY

SELECT DepartmentID,
COUNT(*) AS TotalCourses
FROM Courses
GROUP BY DepartmentID;

-- HAVING

SELECT DepartmentID,
COUNT(*) AS TotalCourses
FROM Courses
GROUP BY DepartmentID
HAVING COUNT(*) >= 1;

-- RIGHT JOIN

SELECT c.CourseName,
e.StudentID
FROM Enrollments e
RIGHT JOIN Courses c
ON e.CourseID=c.CourseID;

-- DISTINCT

SELECT DISTINCT DepartmentID
FROM Courses;

-- LIKE

SELECT *
FROM Students
WHERE FirstName LIKE 'J%';

-- BETWEEN

SELECT *
FROM Courses
WHERE Credits BETWEEN 3 AND 4;

-- IN

SELECT *
FROM Courses
WHERE DepartmentID IN (1,2);


-- END OF PROJECT

