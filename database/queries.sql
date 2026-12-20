
USE bibliotech;


-- get loans that are overdue and haven't been returned yet

SELECT
    l.id AS loan_id,
    CONCAT(m.first_name, ' ', m.last_name) AS member_name,
    b.title AS book_title,
    l.loan_date,
    l.expected_return_date,
    DATEDIFF(CURRENT_DATE, l.expected_return_date) AS days_late
FROM loans l
INNER JOIN members m ON l.member_id = m.id
INNER JOIN books b ON l.book_id = b.id
WHERE l.actual_return_date IS NULL
  AND l.expected_return_date < CURRENT_DATE
ORDER BY days_late DESC;


-- show all books that are still borrowed

SELECT
    l.id AS loan_id,
    b.title AS book_title,
    CONCAT(m.first_name, ' ', m.last_name) AS member_name,
    l.loan_date,
    l.expected_return_date,
    CASE
        WHEN l.expected_return_date < CURRENT_DATE
            THEN 'Overdue'
        ELSE 'On time'
    END AS loan_status
FROM loans l
INNER JOIN members m ON l.member_id = m.id
INNER JOIN books b ON l.book_id = b.id
WHERE l.actual_return_date IS NULL
ORDER BY l.expected_return_date ASC;

-- get the borrowing history of a member


SELECT
    m.id AS member_id,
    CONCAT(m.first_name, ' ', m.last_name) AS member_name,
    b.title AS book_title,
    l.loan_date,
    l.expected_return_date,
    l.actual_return_date
FROM members m
INNER JOIN loans l ON m.id = l.member_id
INNER JOIN books b ON l.book_id = b.id
WHERE m.id = 3
ORDER BY l.loan_date DESC;


-- find books that nobody has borrowed
SELECT
    b.id,
    b.title,
    b.author,
    b.isbn,
    b.number_of_copies
FROM books b
LEFT JOIN loans l ON b.id = l.book_id
WHERE l.id IS NULL
ORDER BY b.title ASC;


-- show the five most borrowed books

SELECT
    b.id,
    b.title,
    b.author,
    COUNT(l.id) AS total_loans
FROM books b
INNER JOIN loans l ON b.id = l.book_id
GROUP BY b.id, b.title, b.author
ORDER BY total_loans DESC
LIMIT 5;


-- find the members who borrow the most books
SELECT
    m.id,
    CONCAT(m.first_name, ' ', m.last_name) AS member_name,
    m.email,
    COUNT(l.id) AS total_loans
FROM members m
INNER JOIN loans l ON m.id = l.member_id
GROUP BY m.id, m.first_name, m.last_name, m.email
ORDER BY total_loans DESC
LIMIT 5;


-- count books and copies in each category
SELECT
    c.id,
    c.label AS category,
    COUNT(bc.book_id) AS total_books,
    COALESCE(SUM(b.number_of_copies), 0) AS total_copies
FROM categories c
LEFT JOIN book_categories bc ON c.id = bc.category_id
LEFT JOIN books b ON bc.book_id = b.id
GROUP BY c.id, c.label
ORDER BY total_copies DESC;


-- calculate the average time taken to return a book

SELECT
    COUNT(*) AS returned_loans,
    ROUND(AVG(DATEDIFF(actual_return_date, loan_date)), 2)
        AS average_loan_duration_days
FROM loans
WHERE actual_return_date IS NOT NULL;



-- show categories with at least two loans

SELECT
    c.id,
    c.label,
    COUNT(l.id) AS total_loans
FROM categories c
INNER JOIN book_categories bc ON c.id = bc.category_id
INNER JOIN loans l ON bc.book_id = l.book_id
GROUP BY c.id, c.label
HAVING COUNT(l.id) >= 2
ORDER BY total_loans DESC;




SELECT
    loan_status,
    COUNT(*) AS total_loans
FROM (
    SELECT
        CASE
            WHEN actual_return_date IS NOT NULL
                THEN 'Returned'
            WHEN expected_return_date < CURRENT_DATE
                THEN 'Overdue'
            ELSE 'Open'
        END AS loan_status
    FROM loans
) AS loan_summary
GROUP BY loan_status
ORDER BY total_loans DESC;
