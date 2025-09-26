-- Create database
CREATE DATABASE LibraryManagement;

-- Use database
USE LibraryManagement;

-- Create table for books
CREATE TABLE Books (
    BookID INT AUTO_INCREMENT,
    Title VARCHAR(255) NOT NULL,
    Author VARCHAR(100) NOT NULL,
    Publisher VARCHAR(100) NOT NULL,
    PublicationDate DATE NOT NULL,
    ISBN VARCHAR(20) UNIQUE NOT NULL,
    PRIMARY KEY (BookID)
);

-- Create table for members
CREATE TABLE Members (
    MemberID INT AUTO_INCREMENT,
    Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    Phone VARCHAR(20) NOT NULL,
    Address VARCHAR(255) NOT NULL,
    PRIMARY KEY (MemberID)
);

-- Create table for loans
CREATE TABLE Loans (
    LoanID INT AUTO_INCREMENT,
    BookID INT NOT NULL,
    MemberID INT NOT NULL,
    LoanDate DATE NOT NULL,
    DueDate DATE NOT NULL,
    ReturnDate DATE,
    PRIMARY KEY (LoanID),
    FOREIGN KEY (BookID) REFERENCES Books(BookID),
    FOREIGN KEY (MemberID) REFERENCES Members(MemberID)
);

-- Create table for fines
CREATE TABLE Fines (
    FineID INT AUTO_INCREMENT,
    LoanID INT NOT NULL,
    FineAmount DECIMAL(10, 2) NOT NULL,
    PaymentStatus VARCHAR(20) NOT NULL DEFAULT 'Unpaid',
    PRIMARY KEY (FineID),
    FOREIGN KEY (LoanID) REFERENCES Loans(LoanID)
);

-- Create table for book copies
CREATE TABLE BookCopies (
    CopyID INT AUTO_INCREMENT,
    BookID INT NOT NULL,
    CopyNumber INT NOT NULL,
    PRIMARY KEY (CopyID),
    FOREIGN KEY (BookID) REFERENCES Books(BookID)
);

-- Create table for loan history
CREATE TABLE LoanHistory (
    LoanHistoryID INT AUTO_INCREMENT,
    LoanID INT NOT NULL,
    BookID INT NOT NULL,
    MemberID INT NOT NULL,
    LoanDate DATE NOT NULL,
    ReturnDate DATE,
    PRIMARY KEY (LoanHistoryID),
    FOREIGN KEY (LoanID) REFERENCES Loans(LoanID),
    FOREIGN KEY (BookID) REFERENCES Books(BookID),
    FOREIGN KEY (MemberID) REFERENCES Members(MemberID)
);
-- =================================================================
-- inserting sample data
-- =================================================================
-- Insert data into Books table
INSERT INTO Books (Title, Author, Publisher, PublicationDate, ISBN)
VALUES
('To Kill a Mockingbird', 'Harper Lee', 'J.B. Lippincott & Co.', '1960-07-11', '9780061120084'),
('1984', 'George Orwell', 'Secker & Warburg', '1949-06-08', '9780451524935'),
('The Great Gatsby', 'F. Scott Fitzgerald', 'Charles Scribner''s Sons', '1925-04-10', '9780743273565'),
('Pride and Prejudice', 'Jane Austen', 'T. Egerton', '1813-01-28', '9781853260509'),
('The Catcher in the Rye', 'J.D. Salinger', 'Little, Brown and Company', '1951-07-16', '9780316769174');

-- Insert data into Members table
INSERT INTO Members (Name, Email, Phone, Address)
VALUES
('Cole Kidman', 'cole.kidman@example.com', '079-456-7890', '0100 Kileleshwa'),
('Jane Mutiri', 'jane.mutiri@example.com', '072-654-3210', '0910 Kikuyu'),
('Alex Onyango', 'alex.onyango@example.com', '010-123-4567', '0512 Rongai'),
('Hildah Cherotich', 'hildah.cherotich@example.com', '072-234-5678', '0100 Nyayo'),
('Hassan Yusuf', 'Hasan.Yusuf@example.com', '072-922-3333', '901 Rungiri');

-- Insert data into BookCopies table
INSERT INTO BookCopies (BookID, CopyNumber)
VALUES
(1, 1),
(1, 2),
(2, 1),
(3, 1),
(3, 2),
(3, 3),
(4, 1),
(5, 1),
(5, 2);

-- Insert data into Loans table
INSERT INTO Loans (BookID, MemberID, LoanDate, DueDate, ReturnDate)
VALUES
(1, 1, '2023-01-01', '2023-01-15', '2023-01-10'),
(2, 2, '2023-01-05', '2023-01-19', NULL),
(3, 3, '2023-01-10', '2023-01-24', '2023-01-20'),
(4, 4, '2023-01-12', '2023-01-26', NULL),
(5, 5, '2023-01-15', '2023-01-29', '2023-01-25');

-- Insert data into Fines table
INSERT INTO Fines (LoanID, FineAmount, PaymentStatus)
VALUES
(2, 5.00, 'Unpaid'),
(4, 10.00, 'Unpaid');

-- Insert data into LoanHistory table
INSERT INTO LoanHistory (LoanID, BookID, MemberID, LoanDate, ReturnDate)
VALUES
(1, 1, 1, '2023-01-01', '2023-01-10'),
(2, 2, 2, '2023-01-05', NULL),
(3, 3, 3, '2023-01-10', '2023-01-20'),
(4, 4, 4, '2023-01-12', NULL),
(5, 5, 5, '2023-01-15', '2023-01-25');
