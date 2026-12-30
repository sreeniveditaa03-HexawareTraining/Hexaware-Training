-- Run this file once in SSMS. It keeps existing tables and data intact.
IF DB_ID(N'StudentMarksLab') IS NULL
    EXEC(N'CREATE DATABASE StudentMarksLab');
GO
USE StudentMarksLab;
GO
IF DB_NAME() <> N'StudentMarksLab'
    THROW 50000, 'Select StudentMarksLab before continuing.', 1;

IF OBJECT_ID(N'dbo.Students') IS NOT NULL OR OBJECT_ID(N'dbo.Courses') IS NOT NULL
    THROW 50001, 'Tables already exist. No data was changed.', 1;

SET XACT_ABORT ON;
BEGIN TRANSACTION;

CREATE TABLE dbo.Courses (
    CourseId INT PRIMARY KEY,
    CourseName VARCHAR(30) NOT NULL
);

-- Leave StudentId unindexed for the final exercise.
CREATE TABLE dbo.Students (
    StudentId INT NOT NULL,
    StudentName VARCHAR(30) NOT NULL,
    CourseId INT NOT NULL REFERENCES dbo.Courses(CourseId),
    Marks INT NOT NULL CHECK (Marks BETWEEN 0 AND 100)
);

INSERT INTO dbo.Courses (CourseId, CourseName)
VALUES (1, 'SQL'), (2, 'Python'), (3, 'Java'), (4, 'Angular');

INSERT INTO dbo.Students (StudentId, StudentName, CourseId, Marks)
VALUES
(1, 'Asha',  1, 95),
(2, 'Bilal', 1, 90),
(3, 'Diya',  1, 90),
(4, 'Kabir', 1, 80),
(5, 'Meera', 1, 80),
(6, 'Ravi',  1, 75),
(7, 'Sara',  2, 95),
(8, 'Arun',  2, 85),
(9, 'Zoya',  2, 85),
(10,'John',  2, 65),
(11,'Isha',  3, 88),
(12,'Omar',  3, 68);

COMMIT TRANSACTION;

SELECT * FROM dbo.Courses ORDER BY CourseId;
SELECT * FROM dbo.Students ORDER BY StudentId;



/* =====================================================
   STUDENT MARKS - COMPLETE SQL SERVER SOLUTION
   ===================================================== */

USE StudentMarksLab;
GO


/* ==================== 1. LOAD AND DISPLAY DATA ==================== */

/* 1. Display all students, highest marks first */
SELECT *
FROM dbo.Students
ORDER BY Marks DESC;

/* 2. Students who scored at least 85 */
SELECT StudentName, Marks
FROM dbo.Students
WHERE Marks >= 85;


/* ==================== 2. JOINS ==================== */

/* 1. Display student name, course name and marks */
SELECT S.StudentName, C.CourseName, S.Marks
FROM dbo.Students AS S
INNER JOIN dbo.Courses AS C
ON S.CourseId = C.CourseId;

/* 2. Students enrolled in Python */
SELECT S.StudentName, C.CourseName, S.Marks
FROM dbo.Students AS S
INNER JOIN dbo.Courses AS C
ON S.CourseId = C.CourseId
WHERE C.CourseName = 'Python';

/* 3. Students scoring 90 or higher with course names */
SELECT S.StudentName, S.Marks, C.CourseName
FROM dbo.Students AS S
INNER JOIN dbo.Courses AS C
ON S.CourseId = C.CourseId
WHERE S.Marks >= 90;

/* 4. All courses including courses without students */
SELECT C.CourseName, S.StudentName, S.Marks
FROM dbo.Courses AS C
LEFT JOIN dbo.Students AS S
ON C.CourseId = S.CourseId;

/* 5. Find courses with no students */
SELECT C.CourseName
FROM dbo.Courses AS C
LEFT JOIN dbo.Students AS S
ON C.CourseId = S.CourseId
WHERE S.StudentId IS NULL;

/* 6. Count students in each course including zero */
SELECT C.CourseName, COUNT(S.StudentId) AS TotalStudents
FROM dbo.Courses AS C
LEFT JOIN dbo.Students AS S
ON C.CourseId = S.CourseId
GROUP BY C.CourseId, C.CourseName;


/* ==================== 3. SUBQUERIES ==================== */

/* 1. Students who share the highest marks */
SELECT StudentName, Marks
FROM dbo.Students
WHERE Marks = (
    SELECT MAX(Marks)
    FROM dbo.Students
);

/* 2. Students with the lowest marks */
SELECT StudentName, Marks
FROM dbo.Students
WHERE Marks = (
    SELECT MIN(Marks)
    FROM dbo.Students
);

/* 3. Students scoring above class average */
SELECT StudentName, Marks
FROM dbo.Students
WHERE Marks > (
    SELECT AVG(Marks)
    FROM dbo.Students
);

/* 4. Students enrolled in Java using subquery */
SELECT StudentName, Marks
FROM dbo.Students
WHERE CourseId = (
    SELECT CourseId
    FROM dbo.Courses
    WHERE CourseName = 'Java'
);

/* 5. Second-highest distinct score */
SELECT MAX(Marks) AS SecondHighestMarks
FROM dbo.Students
WHERE Marks < (
    SELECT MAX(Marks)
    FROM dbo.Students
);


/* ==================== 4. RANKING FUNCTIONS ==================== */

/* 1, 2 and 3. ROW_NUMBER, RANK and DENSE_RANK for SQL students */

SELECT
    StudentName,
    Marks,
    ROW_NUMBER() OVER (
        ORDER BY Marks DESC, StudentId
    ) AS RowNum,

    RANK() OVER (
        ORDER BY Marks DESC
    ) AS RankNum,

    DENSE_RANK() OVER (
        ORDER BY Marks DESC
    ) AS DenseRankNum

FROM dbo.Students
WHERE CourseId = 1
ORDER BY Marks DESC, StudentId;


/* 4. Compare Kabir's rank and dense rank */

SELECT
    StudentName,
    Marks,
    RANK() OVER (ORDER BY Marks DESC) AS RankNum,
    DENSE_RANK() OVER (ORDER BY Marks DESC) AS DenseRankNum
FROM dbo.Students
WHERE CourseId = 1
AND StudentName = 'Kabir';


/* 5. Find Python students with the same rank */

SELECT
    StudentName,
    Marks,
    RANK() OVER (ORDER BY Marks DESC) AS RankNum,
    DENSE_RANK() OVER (ORDER BY Marks DESC) AS DenseRankNum
FROM dbo.Students
WHERE CourseId = 2
ORDER BY Marks DESC;


/* ==================== 5. INDEXING ==================== */

/* Create unique clustered index on StudentId */

IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IX_StudentId'
      AND object_id = OBJECT_ID('dbo.Students')
)
BEGIN
    CREATE UNIQUE CLUSTERED INDEX IX_StudentId
    ON dbo.Students(StudentId);
END;
GO


/* FORCESCAN - Forces table/index scan */

SELECT *
FROM dbo.Students WITH (FORCESCAN)
WHERE StudentId = 4;


/* FORCESEEK - Forces index seek */

SELECT *
FROM dbo.Students WITH (FORCESEEK)
WHERE StudentId = 4;


/* ==================== 6. ADDITIONAL VERIFICATION ==================== */

/* Display all students */
SELECT * FROM dbo.Students;

/* Display all courses */
SELECT * FROM dbo.Courses;

/* Count students in each course */
SELECT
    C.CourseName,
    COUNT(S.StudentId) AS StudentCount
FROM dbo.Courses C
LEFT JOIN dbo.Students S
ON C.CourseId = S.CourseId
GROUP BY C.CourseId, C.CourseName;

GO

/* ==================== END OF EXERCISE ==================== */
