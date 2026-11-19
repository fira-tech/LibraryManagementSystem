CREATE DATABASE LibraryManagementSystem;

USE LibraryManagementSystem;

CREATE TABLE PUBLISHER (
    publisher_id INT PRIMARY KEY,
    name VARCHAR(100),
    city VARCHAR(100)
);

CREATE TABLE BOOK (
    book_id INT PRIMARY KEY,
    title VARCHAR(200),
    isbn VARCHAR(20),
    year INT,
    copies_available INT,
    publisher_id INT,
    FOREIGN KEY (publisher_id)
        REFERENCES PUBLISHER(publisher_id)
);

CREATE TABLE AUTHOR (
    author_id INT PRIMARY KEY,
    full_name VARCHAR(100),
    country VARCHAR(100)
);

CREATE TABLE WRITTEN_BY (
    book_id INT,
    author_id INT,
    PRIMARY KEY (book_id, author_id),
    FOREIGN KEY (book_id) REFERENCES BOOK(book_id),
    FOREIGN KEY (author_id) REFERENCES AUTHOR(author_id)
);

CREATE TABLE MEMBER (
    member_id INT PRIMARY KEY,
    full_name VARCHAR(100),
    join_date DATE
);

CREATE TABLE MEMBER_PHONE (
    member_id INT,
    phone VARCHAR(20),
    PRIMARY KEY (member_id, phone),
    FOREIGN KEY (member_id) REFERENCES MEMBER(member_id)
);

CREATE TABLE LIBRARIAN (
    librarian_id INT PRIMARY KEY,
    full_name VARCHAR(100),
    shift VARCHAR(50)
);

CREATE TABLE BORROWING_RECORD (
    borrowing_record_id INT PRIMARY KEY,
    member_id INT,
    book_id INT,
    librarian_id INT,
    borrow_date DATE,
    due_date DATE,
    return_date DATE,
    FOREIGN KEY (member_id) REFERENCES MEMBER(member_id),
    FOREIGN KEY (book_id) REFERENCES BOOK(book_id),
    FOREIGN KEY (librarian_id) REFERENCES LIBRARIAN(librarian_id)
);

CREATE TABLE STUDENT_MEMBER (
    member_id INT PRIMARY KEY,
    department VARCHAR(100),
    FOREIGN KEY (member_id) REFERENCES MEMBER(member_id)
);

CREATE TABLE STAFF_MEMBER (
    member_id INT PRIMARY KEY,
    office VARCHAR(100),
    FOREIGN KEY (member_id) REFERENCES MEMBER(member_id)
);

ALTER TABLE BOOK
ALTER COLUMN title VARCHAR(200) NOT NULL;

ALTER TABLE BOOK
ADD CONSTRAINT UQ_BOOK_isbn UNIQUE (isbn);

ALTER TABLE BOOK
ADD CONSTRAINT CK_BOOK_copies
CHECK (copies_available >= 0);

ALTER TABLE BOOK
ADD CONSTRAINT DF_BOOK_copies
DEFAULT 0 FOR copies_available;

CREATE TABLE DDL_TEST (
    test_id INT PRIMARY KEY
);

DROP TABLE DDL_TEST;