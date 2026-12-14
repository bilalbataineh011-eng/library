CREATE DATABASE library_db;
GO

USE library_db;
GO

-- ==========================================
-- 1. Categories Table
-- ==========================================

CREATE TABLE categories (
    category_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description VARCHAR(255)
);
GO

-- ==========================================
-- 2. Books Table
-- ==========================================

CREATE TABLE books (
    book_id INT PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    author VARCHAR(100) NOT NULL,
    genre VARCHAR(50) NOT NULL,
    publication_year INT NOT NULL,
    availability_status VARCHAR(20) NOT NULL,
    category_id INT NOT NULL,

    FOREIGN KEY (category_id)
        REFERENCES categories(category_id)
);
GO

-- ==========================================
-- 3. Members Table
-- ==========================================

CREATE TABLE members (
    member_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    contact VARCHAR(20) NOT NULL,
    membership_type VARCHAR(20) NOT NULL,
    registration_date DATE NOT NULL
);
GO

-- ==========================================
-- 4. Member Books Table
-- ==========================================

CREATE TABLE member_books (
    borrowing_id INT PRIMARY KEY,
    member_id INT NOT NULL,
    book_id INT NOT NULL,
    borrowing_date DATE NOT NULL,
    due_date DATE NOT NULL,
    return_date DATE NULL,

    FOREIGN KEY (member_id)
        REFERENCES members(member_id),

    FOREIGN KEY (book_id)
        REFERENCES books(book_id)
);
GO

-- ==========================================
-- 5. Library Staff Table
-- ==========================================

CREATE TABLE library_staff (
    staff_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    contact VARCHAR(20) NOT NULL,
    assigned_section VARCHAR(50) NOT NULL,
    employment_date DATE NOT NULL
);
GO

-- ==========================================
-- 6. Reservations Table
-- ==========================================

CREATE TABLE reservations (
    reservation_id INT PRIMARY KEY,
    member_id INT NOT NULL,
    book_id INT NOT NULL,
    reservation_date DATE NOT NULL,
    status VARCHAR(20) NOT NULL,

    FOREIGN KEY (member_id)
        REFERENCES members(member_id),

    FOREIGN KEY (book_id)
        REFERENCES books(book_id)
);
GO

-- ==========================================
-- 7. Financial Fines Table (Optional)
-- ==========================================

CREATE TABLE financial_fines (
    fine_id INT PRIMARY KEY,
    member_id INT NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    payment_status VARCHAR(20) NOT NULL,

    FOREIGN KEY (member_id)
        REFERENCES members(member_id)
);
GO



-- ==========================================
-- 1. Insert Categories
-- ==========================================

INSERT INTO categories VALUES
(1, 'Computer Science', 'Technology and programming'),
(2, 'Science Fiction', 'Fiction and futuristic stories'),
(3, 'History', 'Historical books'),
(4, 'Mathematics', 'Mathematical concepts'),
(5, 'Literature', 'Literary books');
GO

-- ==========================================
-- 2. Insert Books
-- ==========================================

INSERT INTO books VALUES
(1, 'Database Fundamentals', 'Elmasri',
 'Database', 2020, 'Available', 1),

(2, 'SQL for Beginners', 'John Smith',
 'Programming', 2022, 'Available', 1),

(3, 'C# Programming', 'Mark Price',
 'Programming', 2023, 'Available', 1),

(4, 'Dune', 'Frank Herbert',
 'Science Fiction', 1965, 'Borrowed', 2),

(5, 'World History', 'Peter Brown',
 'History', 2019, 'Available', 3),

(6, 'Calculus Basics', 'James Stewart',
 'Mathematics', 2021, 'Available', 4),

(7, 'The Great Gatsby', 'F. Scott Fitzgerald',
 'Literature', 1925, 'Available', 5);
GO

-- ==========================================
-- 3. Insert Members
-- ==========================================

INSERT INTO members VALUES
(1, 'Ahmad', '0790000001', 'Student', '20250101'),
(2, 'Sara', '0790000002', 'Student', '20231215'),
(3, 'Noor', '0790000003', 'Teacher', '20250101'),
(4, 'Lina', '0790000004', 'Visitor', '20231120'),
(5, 'Mohammad', '0790000005', 'Student', '20230901');
GO

-- ==========================================
-- 4. Insert Borrowing Records
-- ==========================================

INSERT INTO member_books VALUES
(1, 2, 2, '20240101', '20240105', '20240106'),

(2, 4, 3, '20240103', '20240110', '20240108'),

(3, 5, 2, '20240106', '20240110', '20240110'),

(4, 2, 2, '20240201', '20240210', '20240212'),

(5, 4, 2, '20240301', '20240310', '20240308'),

(6, 5, 4, '20261201', '20261220', NULL),

(7, 1, 1, '20250105', '20250115', '20250112'),

(8, 3, 3, '20250201', '20250210', '20250213');
GO

-- ==========================================
-- 5. Insert Library Staff
-- ==========================================

INSERT INTO library_staff VALUES
(1, 'Khaled', '0780000001', 'Computer Science', '20200101'),
(2, 'Huda', '0780000002', 'History', '20210215'),
(3, 'Ali', '0780000003', 'Mathematics', '20220310'),
(4, 'Rana', '0780000004', 'Literature', '20230401'),
(5, 'Sami', '0780000005', 'Science Fiction', '20240515');
GO

-- ==========================================
-- 6. Insert Reservations
-- ==========================================

INSERT INTO reservations VALUES
(1, 1, 4, '20261210', 'Pending'),
(2, 2, 2, '20240125', 'Completed'),
(3, 3, 3, '20250125', 'Completed'),
(4, 4, 5, '20261208', 'Cancelled'),
(5, 1, 6, '20261211', 'Pending');
GO

-- ==========================================
-- 7. Insert Financial Fines (Optional)
-- ==========================================

INSERT INTO financial_fines VALUES
(1, 2, 2.00, 'Paid'),
(2, 2, 4.00, 'Unpaid'),
(3, 3, 2.00, 'Paid'),
(4, 3, 1.00, 'Unpaid'),
(5, 2, 1.00, 'Unpaid');
GO



SELECT * FROM categories;
SELECT * FROM books;
SELECT * FROM members;
SELECT * FROM member_books;
SELECT * FROM library_staff;
SELECT * FROM reservations;
SELECT * FROM financial_fines;
GO







USE library_db;
GO

-- ==========================================
-- Q1: Retrieve members who registered
-- on 01-01-2025
-- ==========================================

SELECT *
FROM members
WHERE registration_date = '20250101';
GO


-- ==========================================
-- Q2: Retrieve all details of the book
-- titled "Database Fundamentals"
-- ==========================================

SELECT *
FROM books
WHERE title = 'Database Fundamentals';
GO


-- ==========================================
-- Q3: Add a new column called Email
-- to the Members table
-- ==========================================

ALTER TABLE members
ADD email VARCHAR(100) NULL;
GO


-- ==========================================
-- Q4: Insert a new member
-- ==========================================

INSERT INTO members
    (member_id, name, contact,
     membership_type, registration_date, email)
VALUES
    (6, 'Omar', '9876543210',
     'Student', '20240605', 'Omar@gmail.com');
GO


-- ==========================================
-- Q5: Retrieve all members who have
-- made reservations
-- ==========================================

SELECT DISTINCT m.member_id, m.name
FROM members AS m
INNER JOIN reservations AS r
ON m.member_id = r.member_id;
GO


-- ==========================================
-- Q6: Retrieve members who borrowed
-- "SQL for Beginners"
-- ==========================================

SELECT DISTINCT m.member_id, m.name
FROM members AS m
INNER JOIN member_books AS mb
ON m.member_id = mb.member_id
INNER JOIN books AS b
ON mb.book_id = b.book_id
WHERE b.title = 'SQL for Beginners';
GO


-- ==========================================
-- Q7: Retrieve members who borrowed
-- and returned "C# Programming"
-- ==========================================

SELECT DISTINCT m.member_id, m.name
FROM members AS m
INNER JOIN member_books AS mb
ON m.member_id = mb.member_id
INNER JOIN books AS b
ON mb.book_id = b.book_id
WHERE b.title = 'C# Programming'
AND mb.return_date IS NOT NULL;
GO


-- ==========================================
-- Q8: Find members who returned books
-- after their due date
-- ==========================================

SELECT DISTINCT m.member_id, m.name
FROM members AS m
INNER JOIN member_books AS mb
ON m.member_id = mb.member_id
WHERE mb.return_date > mb.due_date;
GO


-- ==========================================
-- Q9: Identify books that were borrowed
-- more than 3 times
-- ==========================================

SELECT b.book_id, b.title,
       COUNT(mb.borrowing_id) AS total_borrowings
FROM books AS b
INNER JOIN member_books AS mb
ON b.book_id = mb.book_id
GROUP BY b.book_id, b.title
HAVING COUNT(mb.borrowing_id) > 3;
GO


-- ==========================================
-- Q10: Find members who borrowed books
-- between 01-01-2024 and 10-01-2024
-- ==========================================

SELECT DISTINCT m.member_id, m.name
FROM members AS m
INNER JOIN member_books AS mb
ON m.member_id = mb.member_id
WHERE mb.borrowing_date
BETWEEN '20240101' AND '20240110';
GO


-- ==========================================
-- Q11: Count the total number of books
-- ==========================================

SELECT COUNT(*) AS total_books
FROM books;
GO


-- ==========================================
-- Q12 (Optional): Find members who borrowed
-- books but have not returned them yet
-- ==========================================

SELECT DISTINCT m.member_id, m.name
FROM members AS m
INNER JOIN member_books AS mb
ON m.member_id = mb.member_id
WHERE mb.return_date IS NULL;
GO


-- ==========================================
-- Q13 (Optional): Find members who borrowed
-- books from the Science Fiction category
-- ==========================================

SELECT DISTINCT m.member_id, m.name
FROM members AS m
INNER JOIN member_books AS mb
ON m.member_id = mb.member_id
INNER JOIN books AS b
ON mb.book_id = b.book_id
INNER JOIN categories AS c
ON b.category_id = c.category_id
WHERE c.name = 'Science Fiction';
GO
