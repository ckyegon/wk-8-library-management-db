Library Management System Database
Database Schema
The following database schema is designed for a Library Management System. It includes tables for books, members, loans, and fines.

The database schema includes the following tables:

1. *Books*: stores information about books in the library.
2. *Members*: stores information about library members.
3. *Loans*: stores information about book loans, including the book, member, loan date, due date, and return date.
4. *Fines*: stores information about fines imposed on members for late returns.
5. *BookCopies*: stores information about copies of books in the library.
6. *LoanHistory*: stores a history of all loans, including loans that have been returned.

The relationships between tables are as follows:

- A book can have multiple copies (One-to-Many: Books to BookCopies).
- A member can borrow multiple books (One-to-Many: Members to Loans).
- A book can be borrowed by multiple members (One-to-Many: Books to Loans).
- A loan is associated with one book and one member (Many-to-One: Loans to Books and Members).
- A fine is associated with one loan (Many-to-One: Fines to Loans).

This database schema captures the key information for a Library Management System and establishes relationships between tables to support various queries and operations.
