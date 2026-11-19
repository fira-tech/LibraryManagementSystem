USE LibraryManagementSystem;

INSERT INTO PUBLISHER (publisher_id, name, city)
VALUES
(1, 'Shama Books', 'Addis Ababa'),
(2, 'Addis Ababa University Press', 'Addis Ababa'),
(3, 'St. Mary''s University Press', 'Addis Ababa'),
(4, 'Oxford University Press', 'Oxford'),
(5, 'Cambridge University Press', 'Cambridge');


INSERT INTO BOOK
(book_id, title, isbn, year, copies_available, publisher_id)
VALUES
(1, 'Ethiopia: Off the Beaten Trail',
 '9781931253116', 2001, 8, 1),

(2, 'Minutes of an Ethiopian Century',
 '9789994400454', 2010, 10, 1),

(3, 'Tower in the Sky',
 '9789994452484', 2012, 7, 2),

(4, 'The Bitter Honey',
 '9789994452026', 2007, 6, 2),

(5, 'Agony in the Grand Palace 1974-1982',
 '1931253145', 2005, 5, 1),

(6, 'The Oxford Handbook of the Ethiopian Economy',
 '9780198814986', 2019, 12, 4),

(7, 'Made in Africa: Industrial Policy in Ethiopia',
 '9780198739890', 2015, 9, 4),

(8, 'Essentials of Programming in Mathematica',
 '9781107116665', 2015, 6, 5),

(9, 'Ethiopia''s Developmental State: Political Order and Distributive Crisis',
 '9781009428293', 2024, 4, 5);

 INSERT INTO AUTHOR (author_id, full_name, country)
VALUES
(1, 'John Graham', 'United Kingdom'),
(2, 'Taffara Deguefe', 'Ethiopia'),
(3, 'Hiwot Teffera', 'Ethiopia'),
(4, 'Alemseged Abbay', 'Ethiopia'),
(5, 'Abebe Kifleyesus', 'Ethiopia'),
(6, 'Fantu Cheru', 'Ethiopia'),
(7, 'Arkebe Oqubay', 'Ethiopia'),
(8, 'Paul Wellin', 'United States'),
(9, 'Christopher Cramer', 'United Kingdom'),
(10, 'Aberra Jembere', 'Ethiopia'),
(11, 'Tom Lavers', 'United Kingdom'),
(12, 'Mulugeta Eteffa', 'Ethiopia');

INSERT INTO WRITTEN_BY (book_id, author_id)
VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 12),
(5, 10),
(6, 6),
(6, 9),
(6, 7),
(7, 7),
(8, 8),
(9, 11);


INSERT INTO MEMBER (member_id, full_name, join_date)
VALUES
(1, 'Abebe Kebede', '2026-01-10'),
(2, 'Hana Bekele', '2026-01-15'),
(3, 'Dawit Tesfaye', '2026-02-01'),
(4, 'Meron Alemu', '2026-02-05'),
(5, 'Samuel Girma', '2026-02-12'),
(6, 'Rahel Worku', '2026-03-01'),
(7, 'Daniel Tadesse', '2026-03-08'),
(8, 'Selamawit Getachew', '2026-03-15'),
(9, 'Yonas Assefa', '2026-04-01'),
(10, 'Mekdes Haile', '2026-04-10');

INSERT INTO MEMBER_PHONE (member_id, phone)
VALUES
(1, '0911111111'),
(2, '0922222222'),
(3, '0933333333'),
(4, '0944444444'),
(5, '0955555555'),
(6, '0966666666'),
(7, '0977777777'),
(8, '0988888888');

INSERT INTO LIBRARIAN (librarian_id, full_name, shift)
VALUES
(1, 'Kebede Tadesse', 'Morning'),
(2, 'Almaz Bekele', 'Evening'),
(3, 'Tesfaye Alemu', 'Morning'),
(4, 'Hana Worku', 'Evening'),
(5, 'Dawit Girma', 'Morning'),
(6, 'Meron Abebe', 'Evening'),
(7, 'Samuel Kebede', 'Morning'),
(8, 'Rahel Tesfaye', 'Evening');

INSERT INTO STUDENT_MEMBER (member_id, department)
VALUES
(1, 'Computer Science'),
(2, 'Information Technology'),
(3, 'Statistics'),
(4, 'Accounting'),
(5, 'Management');

INSERT INTO STAFF_MEMBER (member_id, office)
VALUES
(6, 'Finance Office'),
(7, 'Human Resources'),
(8, 'IT Office'),
(9, 'Administration'),
(10, 'Academic Affairs');

INSERT INTO BORROWING_RECORD
(borrowing_record_id, member_id, book_id, librarian_id,
 borrow_date, due_date, return_date)
VALUES
(1, 1, 1, 1, '2026-01-10', '2026-01-24', '2026-01-20'),
(2, 2, 2, 2, '2026-01-15', '2026-01-29', '2026-01-27'),
(3, 3, 3, 3, '2026-02-01', '2026-02-15', NULL),
(4, 4, 4, 4, '2026-02-05', '2026-02-19', '2026-02-17'),
(5, 5, 5, 5, '2026-02-12', '2026-02-26', NULL),
(6, 6, 6, 6, '2026-03-01', '2026-03-15', '2026-03-12'),
(7, 7, 7, 7, '2026-03-08', '2026-03-22', NULL),
(8, 8, 8, 8, '2026-03-15', '2026-03-29', '2026-03-25'),
(9, 9, 9, 1, '2026-04-01', '2026-04-15', NULL),
(10, 10, 1, 2, '2026-04-10', '2026-04-24', '2026-04-20');

UPDATE BORROWING_RECORD
SET return_date = '2026-02-12'
WHERE borrowing_record_id = 3;

UPDATE BORROWING_RECORD
SET return_date = '2026-02-24'
WHERE borrowing_record_id = 5;

UPDATE BORROWING_RECORD
SET return_date = '2026-03-20'
WHERE borrowing_record_id = 7;

INSERT INTO MEMBER (member_id, full_name, join_date)
VALUES
(11, 'Test Member One', '2026-05-01'),
(12, 'Test Member Two', '2026-05-02');

DELETE FROM MEMBER
WHERE member_id = 11;

DELETE FROM MEMBER
WHERE member_id = 12;


