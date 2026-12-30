IF DB_ID('LibraryDB') IS NULL
    CREATE DATABASE LibraryDB;
GO

USE LibraryDB;
GO


/* ==================== 2. TABLE CREATION ==================== */

CREATE TABLE Authors (
    AuthorId INT IDENTITY(1,1) PRIMARY KEY,
    AuthorName VARCHAR(100) NOT NULL,
    Country VARCHAR(50) NOT NULL
);

CREATE TABLE Books (
    BookId INT IDENTITY(1,1) PRIMARY KEY,
    BookTitle VARCHAR(150) NOT NULL,
    AuthorId INT NOT NULL,
    Category VARCHAR(50) NOT NULL,
    Price DECIMAL(10,2) NOT NULL CHECK (Price > 0),
    AvailableCopies INT NOT NULL CHECK (AvailableCopies >= 0),
    FOREIGN KEY (AuthorId) REFERENCES Authors(AuthorId)
);

CREATE TABLE Members (
    MemberId INT IDENTITY(1,1) PRIMARY KEY,
    MemberName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    City VARCHAR(50) NOT NULL,
    JoiningDate DATE DEFAULT GETDATE(),
    IsActive BIT DEFAULT 1
);

CREATE TABLE Borrowings (
    BorrowId INT IDENTITY(1,1) PRIMARY KEY,
    MemberId INT NOT NULL,
    BookId INT NOT NULL,
    BorrowDate DATE NOT NULL,
    DueDate DATE NOT NULL,
    ReturnDate DATE NULL,
    FineAmount DECIMAL(10,2) DEFAULT 0 CHECK (FineAmount >= 0),
    FOREIGN KEY (MemberId) REFERENCES Members(MemberId),
    FOREIGN KEY (BookId) REFERENCES Books(BookId)
);


/* ==================== 3. INSERT SAMPLE DATA ==================== */

INSERT INTO Authors (AuthorName, Country)
VALUES
('James Clear', 'USA'),
('Robert Martin', 'USA'),
('A P J Abdul Kalam', 'India'),
('J K Rowling', 'UK'),
('Morgan Housel', 'USA'),
('Chetan Bhagat', 'India'),
('Paulo Coelho', 'Brazil'),
('George Orwell', 'UK');

INSERT INTO Books
(BookTitle, AuthorId, Category, Price, AvailableCopies)
VALUES
('Atomic Habits', 1, 'Self Help', 550, 10),
('Clean Code', 2, 'Programming', 850, 5),
('Clean Architecture', 2, 'Programming', 950, 3),
('Wings of Fire', 3, 'Biography', 350, 12),
('Ignited Minds', 3, 'Motivation', 300, 8),
('Harry Potter 1', 4, 'Fiction', 650, 6),
('Harry Potter 2', 4, 'Fiction', 700, 4),
('Psychology of Money', 5, 'Finance', 450, 15),
('Five Point Someone', 6, 'Fiction', 250, 7),
('Two States', 6, 'Fiction', 300, 0),
('The Alchemist', 7, 'Fiction', 400, 9),
('The Pilgrimage', 7, 'Fiction', 500, 2);

INSERT INTO Members
(MemberName, Email, City, JoiningDate)
VALUES
('Rahul', 'rahul@example.com', 'Hyderabad', '2025-01-10'),
('Ayesha', 'ayesha@example.com', 'Chennai', '2025-02-15'),
('Vikram', 'vikram@example.com', 'Mumbai', '2025-03-20'),
('Sneha', 'sneha@example.com', 'Hyderabad', '2025-04-12'),
('Arjun', 'arjun@example.com', 'Bangalore', '2025-05-18'),
('Fatima', 'fatima@example.com', 'Pune', '2025-06-25'),
('Kiran', 'kiran@example.com', 'Hyderabad', '2025-07-14'),
('Divya', 'divya@example.com', 'Chennai', '2025-08-30'),
('Imran', 'imran@example.com', 'Mumbai', '2025-09-11'),
('Neha', 'neha@example.com', 'Delhi', '2025-10-22');

INSERT INTO Borrowings
(MemberId, BookId, BorrowDate, DueDate, ReturnDate, FineAmount)
VALUES
(1, 1, '2026-01-01', '2026-01-15', '2026-01-14', 0),
(2, 2, '2026-01-03', '2026-01-17', '2026-01-20', 30),
(3, 4, '2026-01-05', '2026-01-19', NULL, 0),
(4, 3, '2026-01-07', '2026-01-21', '2026-01-25', 40),
(1, 5, '2026-02-01', '2026-02-15', '2026-02-12', 0),
(5, 6, '2026-02-03', '2026-02-17', NULL, 0),
(6, 7, '2026-02-05', '2026-02-19', '2026-02-22', 30),
(7, 8, '2026-02-07', '2026-02-21', '2026-02-20', 0),
(2, 1, '2026-03-01', '2026-03-15', NULL, 0),
(3, 9, '2026-03-03', '2026-03-17', '2026-03-20', 30),
(4, 2, '2026-03-05', '2026-03-19', NULL, 0),
(8, 4, '2026-03-07', '2026-03-21', '2026-03-21', 0),
(1, 8, '2026-04-01', '2026-04-15', '2026-04-20', 50),
(5, 3, '2026-04-03', '2026-04-17', NULL, 0),
(6, 11, '2026-04-05', '2026-04-19', '2026-04-18', 0);


/* ==================== 4. DATA VALIDATION ==================== */

SELECT COUNT(*) AS TotalAuthors FROM Authors;

SELECT COUNT(*) AS TotalBooks FROM Books;

SELECT COUNT(*) AS TotalMembers FROM Members;

SELECT COUNT(*) AS TotalBorrowings FROM Borrowings;

SELECT COUNT(*) AS UnreturnedBooks
FROM Borrowings
WHERE ReturnDate IS NULL;

SELECT COUNT(*) AS MembersNeverBorrowed
FROM Members m
LEFT JOIN Borrowings b ON m.MemberId = b.MemberId
WHERE b.BorrowId IS NULL;

SELECT COUNT(*) AS BooksNeverBorrowed
FROM Books bk
LEFT JOIN Borrowings b ON bk.BookId = b.BookId
WHERE b.BorrowId IS NULL;

SELECT COUNT(*) AS AuthorsWithoutBooks
FROM Authors a
LEFT JOIN Books b ON a.AuthorId = b.AuthorId
WHERE b.BookId IS NULL;

/* Total fines */
SELECT SUM(FineAmount) AS TotalFines
FROM Borrowings;

/* Members CROSS JOIN Books */
SELECT COUNT(*) AS CrossJoinCount
FROM Members
CROSS JOIN Books;

/* Distinct categories */
SELECT COUNT(DISTINCT Category) AS TotalCategories
FROM Books;


/* ==================== 5. SELECT QUERIES ==================== */

/* 1. Retrieve all authors */
SELECT * FROM Authors;

/* 2. Book titles and prices */
SELECT BookTitle, Price FROM Books;

/* 3. Fiction books */
SELECT * FROM Books
WHERE Category = 'Fiction';

/* 4. Books priced above 500 */
SELECT * FROM Books
WHERE Price > 500;

/* 5. Books priced between 300 and 700 */
SELECT * FROM Books
WHERE Price BETWEEN 300 AND 700;

/* 6. Members from Hyderabad */
SELECT * FROM Members
WHERE City = 'Hyderabad';

/* 7. Members from Hyderabad or Chennai */
SELECT * FROM Members
WHERE City IN ('Hyderabad', 'Chennai');

/* 8. Members whose names start with A */
SELECT * FROM Members
WHERE MemberName LIKE 'A%';

/* 9. Books containing Clean */
SELECT * FROM Books
WHERE BookTitle LIKE '%Clean%';

/* 10. Books with fewer than five copies */
SELECT * FROM Books
WHERE AvailableCopies < 5;

/* 11. Out of stock books */
SELECT * FROM Books
WHERE AvailableCopies = 0;

/* 12. Five most expensive books */
SELECT TOP 5 * FROM Books
ORDER BY Price DESC;

/* 13. Distinct categories */
SELECT DISTINCT Category FROM Books;

/* 14. Books sorted by descending price */
SELECT * FROM Books
ORDER BY Price DESC;

/* 15. Members who joined after June 1, 2025 */
SELECT * FROM Members
WHERE JoiningDate > '2025-06-01';

/* 16. Unreturned borrowings */
SELECT * FROM Borrowings
WHERE ReturnDate IS NULL;

/* 17. Borrowings with fines */
SELECT * FROM Borrowings
WHERE FineAmount > 0;

/* 18. Books borrowed during February 2026 */
SELECT bk.BookTitle, b.BorrowDate
FROM Books bk
INNER JOIN Borrowings b ON bk.BookId = b.BookId
WHERE b.BorrowDate >= '2026-02-01'
AND b.BorrowDate < '2026-03-01';


/* ==================== 6. INNER JOIN ==================== */

/* 1. Book title and author name */
SELECT b.BookTitle, a.AuthorName
FROM Books b
INNER JOIN Authors a ON b.AuthorId = a.AuthorId;

/* 2. Book, author and country */
SELECT b.BookTitle, a.AuthorName, a.Country
FROM Books b
INNER JOIN Authors a ON b.AuthorId = a.AuthorId;

/* 3. Members and borrowed book titles */
SELECT m.MemberName, b.BookTitle
FROM Members m
INNER JOIN Borrowings br ON m.MemberId = br.MemberId
INNER JOIN Books b ON br.BookId = b.BookId;

/* 4. Members, books and borrowing dates */
SELECT m.MemberName, b.BookTitle, br.BorrowDate
FROM Members m
INNER JOIN Borrowings br ON m.MemberId = br.MemberId
INNER JOIN Books b ON br.BookId = b.BookId;

/* 5. Members who incurred fines */
SELECT m.MemberName, b.BookTitle, br.FineAmount
FROM Members m
INNER JOIN Borrowings br ON m.MemberId = br.MemberId
INNER JOIN Books b ON br.BookId = b.BookId
WHERE br.FineAmount > 0;

/* 6. Books borrowed by Hyderabad members */
SELECT DISTINCT b.BookTitle, m.MemberName
FROM Books b
INNER JOIN Borrowings br ON b.BookId = br.BookId
INNER JOIN Members m ON br.MemberId = m.MemberId
WHERE m.City = 'Hyderabad';

/* 7. Programming books and borrowers */
SELECT b.BookTitle, m.MemberName
FROM Books b
INNER JOIN Borrowings br ON b.BookId = br.BookId
INNER JOIN Members m ON br.MemberId = m.MemberId
WHERE b.Category = 'Programming';

/* 8. Join all four tables */
SELECT m.MemberName, b.BookTitle, a.AuthorName, br.BorrowDate
FROM Members m
INNER JOIN Borrowings br ON m.MemberId = br.MemberId
INNER JOIN Books b ON br.BookId = b.BookId
INNER JOIN Authors a ON b.AuthorId = a.AuthorId;


/* ==================== 7. LEFT JOIN ==================== */

/* 9. All members with borrowing details */
SELECT m.MemberName, br.BorrowId, br.BorrowDate, br.ReturnDate
FROM Members m
LEFT JOIN Borrowings br ON m.MemberId = br.MemberId;

/* 10. Members who never borrowed */
SELECT m.*
FROM Members m
LEFT JOIN Borrowings br ON m.MemberId = br.MemberId
WHERE br.BorrowId IS NULL;

/* 11. All books with borrowing details */
SELECT b.BookTitle, br.BorrowId, br.BorrowDate
FROM Books b
LEFT JOIN Borrowings br ON b.BookId = br.BookId;

/* 12. Books never borrowed */
SELECT b.*
FROM Books b
LEFT JOIN Borrowings br ON b.BookId = br.BookId
WHERE br.BorrowId IS NULL;

/* 13. Authors without books */
SELECT a.*
FROM Authors a
LEFT JOIN Books b ON a.AuthorId = b.AuthorId
WHERE b.BookId IS NULL;


/* ==================== 8. RIGHT JOIN ==================== */

/* 14. All authors and their books */
SELECT a.AuthorName, b.BookTitle
FROM Books b
RIGHT JOIN Authors a ON b.AuthorId = a.AuthorId;

/* 15. All members and borrowing records */
SELECT m.MemberName, br.BorrowId, br.BorrowDate
FROM Borrowings br
RIGHT JOIN Members m ON br.MemberId = m.MemberId;


/* ==================== 9. FULL OUTER JOIN ==================== */

/* 16. Authors and books including unmatched records */
SELECT a.AuthorName, b.BookTitle
FROM Authors a
FULL OUTER JOIN Books b
ON a.AuthorId = b.AuthorId;

/* 17. Only unmatched records */
SELECT a.AuthorName, b.BookTitle
FROM Authors a
FULL OUTER JOIN Books b
ON a.AuthorId = b.AuthorId
WHERE a.AuthorId IS NULL OR b.BookId IS NULL;


/* ==================== 10. SELF JOIN ==================== */

/* 18. Members living in the same city */
SELECT m1.MemberName AS Member1,
       m2.MemberName AS Member2,
       m1.City
FROM Members m1
INNER JOIN Members m2
ON m1.City = m2.City
AND m1.MemberId < m2.MemberId;

/* 19. Books written by the same author */
SELECT b1.BookTitle AS Book1,
       b2.BookTitle AS Book2,
       b1.AuthorId
FROM Books b1
INNER JOIN Books b2
ON b1.AuthorId = b2.AuthorId
AND b1.BookId < b2.BookId;


/* ==================== 11. CROSS JOIN ==================== */

/* 20. Every possible member-book combination */
SELECT m.MemberName, b.BookTitle
FROM Members m
CROSS JOIN Books b;


/* ==================== 12. AGGREGATE FUNCTIONS ==================== */

/* 1. Count books */
SELECT COUNT(*) AS TotalBooks
FROM Books;

/* 2. Total available copies */
SELECT SUM(AvailableCopies) AS TotalAvailableCopies
FROM Books;

/* 3. Highest price */
SELECT MAX(Price) AS HighestPrice
FROM Books;

/* 4. Lowest price */
SELECT MIN(Price) AS LowestPrice
FROM Books;

/* 5. Average book price */
SELECT AVG(Price) AS AveragePrice
FROM Books;

/* 6. Total fines */
SELECT SUM(FineAmount) AS TotalFines
FROM Borrowings;

/* 7. Members in each city */
SELECT City, COUNT(*) AS TotalMembers
FROM Members
GROUP BY City;

/* 8. Books in each category */
SELECT Category, COUNT(*) AS TotalBooks
FROM Books
GROUP BY Category;

/* 9. Average price in each category */
SELECT Category, AVG(Price) AS AveragePrice
FROM Books
GROUP BY Category;

/* 10. Books written by each author including zero */
SELECT a.AuthorName, COUNT(b.BookId) AS TotalBooks
FROM Authors a
LEFT JOIN Books b ON a.AuthorId = b.AuthorId
GROUP BY a.AuthorId, a.AuthorName;

/* 11. Borrowings for each member including zero */
SELECT m.MemberName, COUNT(br.BorrowId) AS TotalBorrowings
FROM Members m
LEFT JOIN Borrowings br ON m.MemberId = br.MemberId
GROUP BY m.MemberId, m.MemberName;

/* 12. Members with more than one borrowing */
SELECT m.MemberName, COUNT(br.BorrowId) AS TotalBorrowings
FROM Members m
INNER JOIN Borrowings br ON m.MemberId = br.MemberId
GROUP BY m.MemberId, m.MemberName
HAVING COUNT(br.BorrowId) > 1;

/* 13. Categories with more than two books */
SELECT Category, COUNT(*) AS TotalBooks
FROM Books
GROUP BY Category
HAVING COUNT(*) > 2;

/* 14. Total fine for each member */
SELECT m.MemberName, SUM(br.FineAmount) AS TotalFine
FROM Members m
LEFT JOIN Borrowings br ON m.MemberId = br.MemberId
GROUP BY m.MemberId, m.MemberName;

/* 15. Most frequently borrowed books including ties */
SELECT b.BookTitle, COUNT(br.BorrowId) AS BorrowCount
FROM Books b
INNER JOIN Borrowings br ON b.BookId = br.BookId
GROUP BY b.BookId, b.BookTitle
HAVING COUNT(br.BorrowId) = (
    SELECT MAX(BorrowCount)
    FROM (
        SELECT COUNT(*) AS BorrowCount
        FROM Borrowings
        GROUP BY BookId
    ) AS T
);

/* 16. Total inventory value */
SELECT SUM(Price * AvailableCopies) AS TotalInventoryValue
FROM Books;


/* ==================== 13. CHALLENGE QUESTIONS ==================== */

/* 1. Second-highest distinct book price */
SELECT MAX(Price) AS SecondHighestPrice
FROM Books
WHERE Price < (SELECT MAX(Price) FROM Books);

/* 2. Books priced above average */
SELECT *
FROM Books
WHERE Price > (SELECT AVG(Price) FROM Books);

/* 3. Most expensive book in each category */
SELECT b.*
FROM Books b
WHERE Price = (
    SELECT MAX(b2.Price)
    FROM Books b2
    WHERE b2.Category = b.Category
);

/* 4. Members who borrowed books from more than one category */
SELECT m.MemberName, COUNT(DISTINCT b.Category) AS TotalCategories
FROM Members m
INNER JOIN Borrowings br ON m.MemberId = br.MemberId
INNER JOIN Books b ON br.BookId = b.BookId
GROUP BY m.MemberId, m.MemberName
HAVING COUNT(DISTINCT b.Category) > 1;

/* 5. Members who borrowed but never incurred a fine */
SELECT m.MemberName
FROM Members m
WHERE EXISTS (
    SELECT 1
    FROM Borrowings br
    WHERE br.MemberId = m.MemberId
)
AND NOT EXISTS (
    SELECT 1
    FROM Borrowings br
    WHERE br.MemberId = m.MemberId
    AND br.FineAmount > 0
);

/* 6. Books still overdue on 29 December 2026 */
SELECT b.BookTitle, br.BorrowDate, br.DueDate
FROM Books b
INNER JOIN Borrowings br ON b.BookId = br.BookId
WHERE br.ReturnDate IS NULL
AND br.DueDate < '2026-12-29';

/* 7. Pending fines at Rs.10 per overdue day */
SELECT b.BookTitle,
       br.BorrowId,
       br.DueDate,
       DATEDIFF(DAY, br.DueDate, '2026-12-29') AS OverdueDays,
       DATEDIFF(DAY, br.DueDate, '2026-12-29') * 10 AS PendingFine
FROM Books b
INNER JOIN Borrowings br ON b.BookId = br.BookId
WHERE br.ReturnDate IS NULL
AND br.DueDate < '2026-12-29';

/* 8. Author whose books were borrowed most often including ties */
WITH AuthorBorrowCounts AS (
    SELECT a.AuthorId,
           a.AuthorName,
           COUNT(br.BorrowId) AS TotalBorrowings
    FROM Authors a
    LEFT JOIN Books b ON a.AuthorId = b.AuthorId
    LEFT JOIN Borrowings br ON b.BookId = br.BookId
    GROUP BY a.AuthorId, a.AuthorName
)
SELECT AuthorName, TotalBorrowings
FROM AuthorBorrowCounts
WHERE TotalBorrowings = (
    SELECT MAX(TotalBorrowings)
    FROM AuthorBorrowCounts
);

/* 9. Top three members by borrowing count */
SELECT TOP 3
       m.MemberId,
       m.MemberName,
       COUNT(br.BorrowId) AS BorrowingCount
FROM Members m
LEFT JOIN Borrowings br ON m.MemberId = br.MemberId
GROUP BY m.MemberId, m.MemberName
ORDER BY BorrowingCount DESC, m.MemberId ASC;

/* 10. Complete borrowing report */
SELECT
    m.MemberName,
    m.City,
    b.BookTitle,
    a.AuthorName,
    br.BorrowDate,
    br.DueDate,
    br.ReturnDate,
    br.FineAmount,
    CASE
        WHEN br.ReturnDate IS NOT NULL
             AND br.ReturnDate <= br.DueDate
            THEN 'Returned on Time'

        WHEN br.ReturnDate IS NOT NULL
             AND br.ReturnDate > br.DueDate
            THEN 'Returned Late'

        WHEN br.ReturnDate IS NULL
             AND br.DueDate < '2026-12-29'
            THEN 'Overdue'

        ELSE 'Currently Borrowed'
    END AS BorrowStatus
FROM Borrowings br
INNER JOIN Members m ON br.MemberId = m.MemberId
INNER JOIN Books b ON br.BookId = b.BookId
INNER JOIN Authors a ON b.AuthorId = a.AuthorId;


/* ==================== 14. INSERT OPERATIONS ==================== */

/* Insert Robin Sharma */
INSERT INTO Authors (AuthorName, Country)
VALUES ('Robin Sharma', 'Canada');

/* Retrieve generated AuthorId */
DECLARE @RobinId INT;

SELECT @RobinId = AuthorId
FROM Authors
WHERE AuthorName = 'Robin Sharma'
AND Country = 'Canada';

/* Insert Robin Sharma's books */
INSERT INTO Books
(BookTitle, AuthorId, Category, Price, AvailableCopies)
VALUES
('The 5 AM Club', @RobinId, 'Self Help', 600, 10),
('The Monk Who Sold His Ferrari', @RobinId, 'Self Help', 450, 8);


/* Insert members using default JoiningDate and IsActive */
INSERT INTO Members (MemberName, Email, City)
VALUES
('Zaid', 'zaid@example.com', 'Hyderabad'),
('Kavya', 'kavya@example.com', 'Bangalore');


/* Record borrowing for Zaid */
INSERT INTO Borrowings
(MemberId, BookId, BorrowDate, DueDate, ReturnDate)
SELECT
    m.MemberId,
    b.BookId,
    '2026-12-20',
    '2027-01-03',
    NULL
FROM Members m
CROSS JOIN Books b
WHERE m.Email = 'zaid@example.com'
AND b.BookTitle = 'The 5 AM Club';


/* ==================== 15. UPDATE OPERATIONS ==================== */

/* 1. Update Atomic Habits price */
UPDATE Books
SET Price = 650
WHERE BookTitle = 'Atomic Habits';

/* 2. Increase Programming books by 10% */
UPDATE Books
SET Price = Price * 1.10
WHERE Category = 'Programming';

/* 3. Reduce Fiction books by 5% */
UPDATE Books
SET Price = Price * 0.95
WHERE Category = 'Fiction';

/* 4. Change Rahul's city */
UPDATE Members
SET City = 'Bangalore'
WHERE MemberName = 'Rahul';

/* 5. Mark Neha inactive */
UPDATE Members
SET IsActive = 0
WHERE MemberName = 'Neha';

/* 6. Increase Clean Code copies by five */
UPDATE Books
SET AvailableCopies = AvailableCopies + 5
WHERE BookTitle = 'Clean Code';

/* 7. Set Two States copies to ten */
UPDATE Books
SET AvailableCopies = 10
WHERE BookTitle = 'Two States';

/* 8. Reduce The 5 AM Club copies by one */
UPDATE Books
SET AvailableCopies = AvailableCopies - 1
WHERE BookTitle = 'The 5 AM Club';

/* 9. Update BorrowId 3 ReturnDate */
UPDATE Borrowings
SET ReturnDate = '2026-01-25'
WHERE BorrowId = 3;

/* 10. Calculate fine at Rs.10 per overdue day */
UPDATE Borrowings
SET FineAmount =
    CASE
        WHEN ReturnDate > DueDate
        THEN DATEDIFF(DAY, DueDate, ReturnDate) * 10
        ELSE 0
    END
WHERE BorrowId = 3;


/* ==================== 16. DELETE OPERATIONS ==================== */

/* 1. Delete Kavya's member record */
DELETE FROM Members
WHERE MemberName = 'Kavya';

/* 2. Delete inactive members with no borrowing history */
DELETE FROM Members
WHERE IsActive = 0
AND NOT EXISTS (
    SELECT 1
    FROM Borrowings
    WHERE Borrowings.MemberId = Members.MemberId
);

/* 3. Delete The Pilgrimage */
DELETE FROM Books
WHERE BookTitle = 'The Pilgrimage'
AND NOT EXISTS (
    SELECT 1
    FROM Borrowings
    WHERE Borrowings.BookId = Books.BookId
);

/* 4. Delete authors without books */
DELETE FROM Authors
WHERE NOT EXISTS (
    SELECT 1
    FROM Books
    WHERE Books.AuthorId = Authors.AuthorId
);

/* 5. Delete borrowings returned before February 1, 2026 */
DELETE FROM Borrowings
WHERE ReturnDate < '2026-02-01';

/* 6. Attempt to delete an author who still has books.
      This intentionally demonstrates the foreign key error. */

BEGIN TRY
    DELETE FROM Authors
    WHERE AuthorId = 1;
END TRY
BEGIN CATCH
    SELECT
        ERROR_NUMBER() AS ErrorNumber,
        ERROR_MESSAGE() AS ErrorMessage;
END CATCH;


/* ==================== 17. FINAL VERIFICATION ==================== */

SELECT * FROM Authors;
SELECT * FROM Books;
SELECT * FROM Members;
SELECT * FROM Borrowings;

