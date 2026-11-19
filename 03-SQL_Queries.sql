USE LibraryManagementSystem;

-- Query 1: Books published after 2015
SELECT *
FROM BOOK
WHERE year > 2015
ORDER BY title ASC;

-- Query 2: Books whose titles contain 'ethiopia'
SELECT *
FROM BOOK
WHERE title LIKE '%ethiopia%';

-- Query 3: Count books per author
SELECT
    AUTHOR.full_name,
    COUNT(WRITTEN_BY.book_id) AS total_books
FROM AUTHOR
LEFT JOIN WRITTEN_BY
    ON AUTHOR.author_id = WRITTEN_BY.author_id
GROUP BY AUTHOR.author_id, AUTHOR.full_name
ORDER BY total_books DESC;

-- Query 4: Members who have not returned their books
SELECT
    MEMBER.member_id,
    MEMBER.full_name,
    BORROWING_RECORD.book_id,
    BORROWING_RECORD.borrow_date,
    BORROWING_RECORD.due_date
FROM MEMBER
JOIN BORROWING_RECORD
    ON MEMBER.member_id = BORROWING_RECORD.member_id
WHERE BORROWING_RECORD.return_date IS NULL;

-- Query 5: Book title, member name, and borrow date
SELECT
    BOOK.title,
    MEMBER.full_name,
    BORROWING_RECORD.borrow_date
FROM BORROWING_RECORD
JOIN BOOK
    ON BORROWING_RECORD.book_id = BOOK.book_id
JOIN MEMBER
    ON BORROWING_RECORD.member_id = MEMBER.member_id
ORDER BY BORROWING_RECORD.borrow_date;

-- Query 6: Member who borrowed the most books
SELECT TOP 1
    MEMBER.member_id,
    MEMBER.full_name,
    COUNT(BORROWING_RECORD.book_id) AS total_books_borrowed
FROM MEMBER
JOIN BORROWING_RECORD
    ON MEMBER.member_id = BORROWING_RECORD.member_id
GROUP BY MEMBER.member_id, MEMBER.full_name
ORDER BY total_books_borrowed DESC;

-- Query 7: Display distinct author countries
SELECT DISTINCT country
FROM AUTHOR
ORDER BY country ASC;

-- Query 8: Books published between 2010 and 2020
SELECT title, year
FROM BOOK
WHERE year BETWEEN 2010 AND 2020
ORDER BY year ASC;

-- Query 9: Book inventory statistics per publisher
SELECT
    PUBLISHER.name,
    COUNT(BOOK.book_id) AS total_books,
    SUM(BOOK.copies_available) AS total_copies,
    AVG(BOOK.copies_available) AS average_copies,
    MIN(BOOK.copies_available) AS minimum_copies,
    MAX(BOOK.copies_available) AS maximum_copies
FROM PUBLISHER
JOIN BOOK
    ON PUBLISHER.publisher_id = BOOK.publisher_id
GROUP BY PUBLISHER.publisher_id, PUBLISHER.name
ORDER BY total_books DESC;

-- Query 10: Count borrowing records handled by each librarian
SELECT
    LIBRARIAN.full_name,
    COUNT(BORROWING_RECORD.borrowing_record_id) AS total_borrowings
FROM LIBRARIAN
LEFT JOIN BORROWING_RECORD
    ON LIBRARIAN.librarian_id = BORROWING_RECORD.librarian_id
GROUP BY LIBRARIAN.librarian_id, LIBRARIAN.full_name
ORDER BY total_borrowings DESC;