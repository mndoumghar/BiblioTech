
USE bibliotech;

START TRANSACTION;

INSERT INTO members
(id, first_name, last_name, email, phone, registration_date, status)
VALUES
(1, 'Mohamed', 'Amrani', 'mohamed.amrani@example.test', '0600000001', '2026-09-01', 'active'),
(2, 'Sara', 'Bennani', 'sara.bennani@example.test', '0600000002', '2026-09-05', 'active'),
(3, 'Youssef', 'Alaoui', 'youssef.alaoui@example.test', '0600000003', '2026-09-10', 'active'),
(4, 'Imane', 'Tazi', 'imane.tazi@example.test', '0600000004', '2026-09-15', 'active'),
(5, 'Adam', 'Idrissi', 'adam.idrissi@example.test', '0600000005', '2026-09-20', 'active'),
(6, 'Salma', 'Fassi', 'salma.fassi@example.test', '0600000006', '2026-10-01', 'active'),
(7, 'Hamza', 'Karimi', 'hamza.karimi@example.test', '0600000007', '2026-10-05', 'active'),
(8, 'Nour', 'El Mansouri', 'nour.mansouri@example.test', '0600000008', '2026-10-10', 'active'),
(9, 'Omar', 'Bouzid', 'omar.bouzid@example.test', '0600000009', '2026-10-15', 'suspended'),
(10, 'Lina', 'Chraibi', 'lina.chraibi@example.test', '0600000010', '2026-11-01', 'active');



INSERT INTO categories (id, label, description)
VALUES
(1, 'Programming', 'Books about programming languages and coding.'),
(2, 'Software Engineering', 'Software architecture and engineering practices.'),
(3, 'Database', 'Database design and data management.'),
(4, 'Web Development', 'Frontend and backend web technologies.'),
(5, 'Business', 'Business, management and entrepreneurship.'),
(6, 'Design', 'User experience and interface design.'),
(7, 'Fiction', 'Literary and fictional works.');


INSERT INTO books
(id, title, author, isbn, publication_year, number_of_copies)
VALUES
(1, 'Clean Code', 'Robert C. Martin', '9780132350884', 2008, 5),
(2, 'The Pragmatic Programmer', 'David Thomas', '9780135957059', 2019, 4),
(3, 'JavaScript: The Good Parts', 'Douglas Crockford', '9780596517748', 2008, 3),
(4, 'Database System Concepts', 'Abraham Silberschatz', '9780078022159', 2019, 4),
(5, 'Design Patterns', 'Erich Gamma', '9780201633610', 1994, 3),
(6, 'Refactoring', 'Martin Fowler', '9780134757599', 2018, 4),
(7, 'The Mythical Man-Month', 'Frederick Brooks', '9780201835953', 1995, 2),
(8, 'You Dont Know JS Yet', 'Kyle Simpson', '9781098124045', 2020, 5),
(9, 'Learning SQL', 'Alan Beaulieu', '9781492057611', 2020, 3),
(10, 'Eloquent JavaScript', 'Marijn Haverbeke', '9781593279509', 2018, 4),
(11, 'Introduction to Algorithms', 'Thomas H. Cormen', '9780262046305', 2022, 2),
(12, 'The Lean Startup', 'Eric Ries', '9780307887894', 2011, 3),
(13, 'Dont Make Me Think', 'Steve Krug', '9780321965516', 2014, 2),
(14, 'Domain-Driven Design', 'Eric Evans', '9780321125217', 2003, 3),
(15, 'Cracking the Coding Interview', 'Gayle McDowell', '9780984782857', 2015, 4),
(16, 'Head First Design Patterns', 'Eric Freeman', '9780596007126', 2004, 3),
(17, 'The Clean Coder', 'Robert C. Martin', '9780137081073', 2011, 2),
(18, 'Building Microservices', 'Sam Newman', '9781492034025', 2021, 3),
(19, 'The Alchemist', 'Paulo Coelho', '9780061122415', 1988, 5),
(20, '1984', 'George Orwell', '9780451524935', 1949, 4);



INSERT INTO book_categories (book_id, category_id)
VALUES
(1, 1), (1, 2),
(2, 1), (2, 2),
(3, 1), (3, 4),
(4, 3),
(5, 1), (5, 2),
(6, 2),
(7, 2), (7, 5),
(8, 1), (8, 4),
(9, 3),
(10, 1), (10, 4),
(11, 1),
(12, 5),
(13, 6),
(14, 2),
(15, 1),
(16, 2),
(17, 2),
(18, 2), (18, 4),
(19, 7),
(20, 7);


INSERT INTO loans
(id, loan_date, expected_return_date, actual_return_date, member_id, book_id)
VALUES

(1, '2026-11-01', '2026-11-15', '2026-11-14', 1, 1),
(11, '2026-10-01', '2026-10-15', '2026-10-14', 2, 11),
(13, '2026-11-10', '2026-11-24', '2026-11-23', 3, 13),
(16, '2026-10-12', '2026-10-26', '2026-10-26', 7, 16),

(2, '2026-11-03', '2026-11-17', '2026-11-20', 2, 2),
(12, '2026-10-05', '2026-10-19', '2026-10-25', 3, 12),
(14, '2026-11-12', '2026-11-26', '2026-11-28', 4, 14),

(3, '2026-11-20', '2026-12-04', NULL, 3, 3),
(4, '2026-11-25', '2026-12-09', NULL, 4, 4),
(5, '2026-12-01', '2026-12-15', NULL, 5, 5),
(6, '2026-12-03', '2026-12-17', NULL, 6, 6),
(7, '2026-12-05', '2026-12-19', NULL, 7, 7),
(17, '2026-11-17', '2026-12-01', NULL, 8, 17),

(8, '2026-12-08', '2026-12-22', NULL, 8, 8),
(9, '2026-12-10', '2026-12-24', NULL, 10, 9),
(10, '2026-12-12', '2026-12-26', NULL, 1, 10),
(15, '2026-12-15', '2026-12-29', NULL, 5, 15),
(18, '2026-12-18', '2027-01-01', NULL, 10, 18);

COMMIT;
