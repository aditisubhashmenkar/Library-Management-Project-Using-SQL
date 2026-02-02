

-- 1. Create Database
CREATE DATABASE library_db;
USE library_db;

-- 2. Create Tables

-- Books Table
CREATE TABLE books (
    book_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(100),
    author VARCHAR(100),
    category VARCHAR(50),
    total_copies INT,
    available_copies INT,
    CHECK (available_copies >= 0)
);

-- Members Table
CREATE TABLE members (
    member_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    join_date DATE,
    status ENUM('active','inactive')
);

-- Book Issues Table
CREATE TABLE book_issues (
    issue_id INT PRIMARY KEY AUTO_INCREMENT,
    book_id INT,
    member_id INT,
    issue_date DATE,
    due_date DATE,
    return_date DATE DEFAULT NULL,
    FOREIGN KEY (book_id) REFERENCES books(book_id),
    FOREIGN KEY (member_id) REFERENCES members(member_id)
);

-- 3. Insert Sample Data

-- Insert Books
INSERT INTO books (title, author, category, total_copies, available_copies)
VALUES
('Python Basics', 'Guido van Rossum', 'Programming', 5, 5),
('DBMS', 'Navathe', 'Database', 4, 4),
('Java Programming', 'James Gosling', 'Programming', 6, 6),
('Operating Systems', 'Galvin', 'CS', 3, 3);
SELECT * FROM books;

-- Insert Members
INSERT INTO members (name, email, join_date, status)
VALUES
('Aditi Menkar', 'aditi@gmail.com', '2024-07-01', 'active'),
('Vishvajeet Patil', 'vish@gmail.com', '2024-07-10', 'active'),
('Rahul Deshmukh', 'rahul@gmail.com', '2024-08-01', 'active');

-- 4. Issue Book

-- Issue book_id = 1 to member_id = 1
INSERT INTO book_issues (book_id, member_id, issue_date, due_date)
VALUES (1, 1, CURDATE(), DATE_ADD(CURDATE(), INTERVAL 7 DAY));

-- Reduce available copies
UPDATE books
SET available_copies = available_copies - 1
WHERE book_id = 1;

-- 5. Return Book

-- Return the book
UPDATE book_issues
SET return_date = CURDATE()
WHERE issue_id = 1;

-- Increase available copies
UPDATE books
SET available_copies = available_copies + 1
WHERE book_id = 1;



-- Add New Book
INSERT INTO books (title, author, category, total_copies, available_copies)
VALUES ('C Programming', 'Dennis Ritchie', 'Programming', 5, 5);

-- Update Book Copies
UPDATE books
SET total_copies = 7, available_copies = 7
WHERE book_id = 2;

-- Delete Member (no active issues)
DELETE FROM members
WHERE member_id = 3;


-- 7. REPORT QUERIES


-- Total Available Books
SELECT SUM(available_copies) AS total_available_books
FROM books;

-- Which member borrowed which book
SELECT m.name AS member_name, b.title AS book_title, bi.issue_date
FROM book_issues bi
JOIN members m ON bi.member_id = m.member_id
JOIN books b ON bi.book_id = b.book_id;

-- Overdue Books
SELECT m.name, b.title, bi.due_date
FROM book_issues bi
JOIN members m ON bi.member_id = m.member_id
JOIN books b ON bi.book_id = b.book_id
WHERE bi.return_date IS NULL
AND bi.due_date < CURDATE();

-- Top 5 Most Borrowed Books
SELECT b.title, COUNT(bi.book_id) AS times_borrowed
FROM book_issues bi
JOIN books b ON bi.book_id = b.book_id
GROUP BY b.title
ORDER BY times_borrowed DESC
LIMIT 5;

