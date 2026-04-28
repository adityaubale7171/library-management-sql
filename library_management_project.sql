create database my_database;
use my_databases;
CREATE DATABASE library_management;
USE library_management;


-- 1. Authors Table
CREATE TABLE Authors (
    author_id INT PRIMARY KEY AUTO_INCREMENT,
    author_name VARCHAR(100),
    country VARCHAR(50)
);

INSERT INTO Authors (author_name, country) VALUES
('J.K. Rowling', 'UK'),
('George R.R. Martin', 'USA'),
('Agatha Christie', 'UK'),
('Chetan Bhagat', 'India'),
('Dan Brown', 'USA');

-- 2. Books Table
CREATE TABLE Books (
    book_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(100),
    author_id INT,
    genre VARCHAR(50),
    price DECIMAL(6,2),
    FOREIGN KEY (author_id) REFERENCES Authors(author_id)
);

INSERT INTO Books (title, author_id, genre, price) VALUES
('Harry Potter', 1, 'Fantasy', 499.00),
('Game of Thrones', 2, 'Fantasy', 599.00),
('Murder on the Orient Express', 3, 'Mystery', 350.00),
('2 States', 4, 'Romance', 250.00),
('Inferno', 5, 'Thriller', 450.00),
('The Casual Vacancy', 1, 'Drama', 400.00),
('Angels and Demons', 5, 'Thriller', 475.00),
('Half Girlfriend', 4, 'Romance', 275.00);

-- 3. Members Table
CREATE TABLE Members (
    member_id INT PRIMARY KEY AUTO_INCREMENT,
    member_name VARCHAR(100),
    join_date DATE,
    city VARCHAR(50)
);

INSERT INTO Members (member_name, join_date, city) VALUES
('Ravi Kumar', '2024-01-12', 'Delhi'),
('Sneha Patil', '2024-03-22', 'Pune'),
('Amit Sharma', '2024-04-10', 'Mumbai'),
('Neha Singh', '2024-06-01', 'Bangalore'),
('Vikram Rao', '2024-07-15', 'Hyderabad');

-- 4. BorrowRecords Table
CREATE TABLE BorrowRecords (
    borrow_id INT PRIMARY KEY AUTO_INCREMENT,
    member_id INT,
    book_id INT,
    borrow_date DATE,
    return_date DATE,
    FOREIGN KEY (member_id) REFERENCES Members(member_id),
    FOREIGN KEY (book_id) REFERENCES Books(book_id)
);

INSERT INTO BorrowRecords (member_id, book_id, borrow_date, return_date) VALUES
(1, 1, '2024-02-01', '2024-02-20'),
(2, 2, '2024-03-25', '2024-04-05'),
(3, 3, '2024-04-15', '2024-04-30'),
(4, 5, '2024-06-05', '2024-06-20'),
(5, 7, '2024-07-18', '2024-08-02'),
(1, 4, '2024-02-25', '2024-03-10'),
(2, 6, '2024-04-10', '2024-04-25'),
(3, 8, '2024-05-05', '2024-05-20');

-- 15 SQL Questions and Answers
-- 1. List all authors
SELECT * FROM Authors;

-- 2. Show all books with their author names
SELECT b.title, a.author_name
FROM Books b
JOIN Authors a ON b.author_id = a.author_id;

-- 3. Show all books that cost more than 400
SELECT title, price FROM Books WHERE price > 400;

-- 4. Count total members in the library
SELECT COUNT(*) AS total_members FROM Members;

-- 5. Show all members from Mumbai
SELECT * FROM Members WHERE city = 'Mumbai';

-- 6. Show all borrowed books with member names
SELECT br.borrow_id, m.member_name, b.title, br.borrow_date
FROM BorrowRecords br
JOIN Members m ON br.member_id = m.member_id
JOIN Books b ON br.book_id = b.book_id;

-- 7. Count how many books each author has written
SELECT a.author_name, COUNT(b.book_id) AS total_books
FROM Authors a
LEFT JOIN Books b ON a.author_id = b.author_id
GROUP BY a.author_name;

-- 8. Find the most expensive book
SELECT title, price FROM Books ORDER BY price DESC LIMIT 1;

-- 9. Show total borrowed books
SELECT COUNT(*) AS total_borrowed_books FROM BorrowRecords;

-- 10. Find members who borrowed books after May 2024
SELECT DISTINCT m.member_name
FROM BorrowRecords br
JOIN Members m ON br.member_id = m.member_id
WHERE br.borrow_date > '2024-05-01';

-- 11. Show each genre and number of books in that genre
SELECT genre, COUNT(*) AS total_books
FROM Books
GROUP BY genre;

-- 12. Find books borrowed by 'Sneha Patil'
SELECT b.title
FROM BorrowRecords br
JOIN Members m ON br.member_id = m.member_id
JOIN Books b ON br.book_id = b.book_id
WHERE m.member_name = 'Sneha Patil';

-- 13. Show books not borrowed yet
SELECT b.title
FROM Books b
LEFT JOIN BorrowRecords br ON b.book_id = br.book_id
WHERE br.book_id IS NULL;

-- 14. Find total books borrowed by each member
SELECT m.member_name, COUNT(br.borrow_id) AS total_borrowed
FROM Members m
LEFT JOIN BorrowRecords br ON m.member_id = br.member_id
GROUP BY m.member_name;

-- 15. Show all members and the authors of books they borrowed
SELECT DISTINCT m.member_name, a.author_name
FROM BorrowRecords br
JOIN Members m ON br.member_id = m.member_id
JOIN Books b ON br.book_id = b.book_id
JOIN Authors a ON b.author_id = a.author_id;
