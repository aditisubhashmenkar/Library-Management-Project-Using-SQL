# Library Management System Using SQL

#  Project Overview

This project implements a Library Management System using SQL to store, manage, and retrieve library-related information efficiently. It is designed to help a local library handle book inventory, member records, and book issue/return transactions through a structured relational database.

#  Project Goal

To build a fully functional SQL-based backend system that supports daily library operations such as managing books, members, and transactions, while generating useful reports for the librarian.


#  System Features

The system keeps track of:

 Books available in the library
   Library members
   Book issue and return records

It also provides analytical queries to answer questions like:

* Who has borrowed which book?
* Which books are most popular?
* Which members have overdue books?


#  Technologies Used

* SQL (MySQL / PostgreSQL compatible)
* Relational Database Design
  

#  Database Design

# 1️ Table: `books`

| Column Name      | Data Type                | Description                |
| ---------------- | ------------------------ | -------------------------- |
| book_id          | INT (PK, AUTO_INCREMENT) | Unique ID for each book    |
| title            | VARCHAR(100)             | Book title                 |
| author           | VARCHAR(100)             | Author name                |
| category         | VARCHAR(50)              | Genre/category             |
| total_copies     | INT                      | Total copies in library    |
| available_copies | INT                      | Currently available copies |


# 2️ Table: `members`

| Column Name | Data Type                 | Description           |
| ----------- | ------------------------- | --------------------- |
| member_id   | INT (PK, AUTO_INCREMENT)  | Unique member ID      |
| name        | VARCHAR(100)              | Member full name      |
| email       | VARCHAR(100) UNIQUE       | Email address         |
| join_date   | DATE                      | Membership start date |
| status      | ENUM('active','inactive') | Membership status     |


# 3️ Table: `book_issues`

| Column Name | Data Type                | Description                     |
| ----------- | ------------------------ | ------------------------------- |
| issue_id    | INT (PK, AUTO_INCREMENT) | Unique issue ID                 |
| book_id     | INT (FK)                 | References `books(book_id)`     |
| member_id   | INT (FK)                 | References `members(member_id)` |
| issue_date  | DATE                     | Date of issue                   |
| due_date    | DATE                     | Due return date                 |
| return_date | DATE (NULL)              | Actual return date              |


# Constraints

* `book_id` in `book_issues` references `books(book_id)`
* `member_id` in `book_issues` references `members(member_id)`
* Optional validation to ensure `available_copies > 0` before issuing a book

#  CRUD Operations Implemented

* Add, update, and delete books
* Register and manage library members
* Issue and return books with availability checks

# Sample SQL Queries

* Total books available in the library
* Member-wise book borrowing history
* Overdue books and members
* Top 5 most borrowed books
  
 # Learning Outcomes

By completing this project, you will learn:

* Database normalization
* Use of primary keys, foreign keys, and constraints
* Writing SQL joins and subqueries
* Applying `WHERE`, `GROUP BY`, `ORDER BY`, and date functions
* Solving real-world problems using SQL logic

---

#  Conclusion

This project demonstrates how SQL can be used to design a real-world database system that efficiently manages library operations and generates meaningful insights through structured queries.
