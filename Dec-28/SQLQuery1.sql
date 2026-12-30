
CREATE DATABASE EmployeeDB;
GO

USE EmployeeDB;
GO

CREATE TABLE Employees (
    EmployeeId INT IDENTITY(1,1) PRIMARY KEY,
    EmployeeName VARCHAR(100) NOT NULL,
    Department VARCHAR(50) NOT NULL,
    Salary DECIMAL(10,2) CHECK (Salary > 0),
    City VARCHAR(50),
    JoiningDate DATE,
    IsActive BIT DEFAULT 1
);
GO

INSERT INTO Employees
(EmployeeName, Department, Salary, City, JoiningDate)
VALUES
('Rahul', 'IT', 55000, 'Hyderabad', '2023-01-15'),
('Priya', 'HR', 45000, 'Bangalore', '2022-06-10'),
('Ahmed', 'IT', 75000, 'Chennai', '2021-03-20'),
('Sneha', 'Finance', 65000, 'Hyderabad', '2023-08-12'),
('Arjun', 'Sales', 35000, 'Mumbai', '2024-02-18'),
('Ayesha', 'HR', 50000, 'Chennai', '2022-11-25'),
('Kiran', 'IT', 90000, 'Bangalore', '2020-05-14'),
('Divya', 'Finance', 70000, 'Mumbai', '2021-09-30'),
('Rohit', 'Sales', 40000, 'Hyderabad', '2024-01-10'),
('Neha', 'IT', 60000, 'Pune', '2023-07-22');
GO

SELECT * FROM Employees;

SELECT EmployeeName, Salary
FROM Employees;

SELECT *
FROM Employees
WHERE Department = 'IT';

SELECT *
FROM Employees
WHERE Salary > 50000;

SELECT *
FROM Employees
WHERE City = 'Hyderabad';

SELECT *
FROM Employees
WHERE Salary BETWEEN 40000 AND 70000;

SELECT *
FROM Employees
WHERE EmployeeName LIKE 'A%';

SELECT * FROM Employees WHERE Department IN ('IT', 'HR');

SELECT * FROM Employees WHERE JoiningDate > '2023-01-01';

SELECT * FROM Employees ORDER BY Salary DESC;

SELECT TOP 3 * FROM Employees ORDER BY Salary DESC;

SELECT DISTINCT Department FROM Employees;

SELECT * FROM Employees
WHERE Department = 'IT' AND Salary > 60000;

SELECT * FROM Employees WHERE Department <> 'Sales';

SELECT * FROM Employees WHERE EmployeeName LIKE '%a';

UPDATE Employees
SET Salary = 65000
WHERE EmployeeName = 'Rahul';

UPDATE Employees
SET Salary = Salary * 1.10
WHERE Department = 'IT';

UPDATE Employees
SET City = 'Hyderabad'
WHERE EmployeeName = 'Priya';

UPDATE Employees
SET Department = 'Marketing'
WHERE EmployeeName = 'Arjun';

UPDATE Employees
SET IsActive = 0
WHERE EmployeeName = 'Rohit';

UPDATE Employees
SET Salary = Salary + 5000
WHERE Salary < 50000;

UPDATE Employees
SET City = 'Bengaluru'
WHERE City = 'Bangalore';

SELECT * FROM Employees;

DELETE FROM Employees
WHERE EmployeeName = 'Neha';

DELETE FROM Employees
WHERE IsActive = 0;

DELETE FROM Employees
WHERE Salary < 45000;

DELETE FROM Employees
WHERE Department = 'Finance';

SELECT COUNT(*) AS TotalEmployees
FROM Employees;

SELECT
    MAX(Salary) AS HighestSalary,
    MIN(Salary) AS LowestSalary
FROM Employees;

SELECT AVG(Salary) AS AverageSalary
FROM Employees;

SELECT SUM(Salary) AS TotalMonthlySalary
FROM Employees;

SELECT Department, COUNT(*) AS EmployeeCount
FROM Employees
GROUP BY Department;

SELECT Department, AVG(Salary) AS AverageSalary
FROM Employees
GROUP BY Department;

SELECT Department, COUNT(*) AS EmployeeCount
FROM Employees
GROUP BY Department
HAVING COUNT(*) > 2;

SELECT MAX(Salary) AS SecondHighestSalary
FROM Employees
WHERE Salary < (SELECT MAX(Salary) FROM Employees);


