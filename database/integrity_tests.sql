
USE bibliotech;

-- check the default member status

INSERT INTO members
    (first_name, last_name, email, registration_date)
VALUES
    ('Test', 'Default', 'default-test@example.test', '2026-12-20');

SELECT status
FROM members
WHERE email = 'default-test@example.test';

-- expected => active

DELETE FROM members
WHERE email = 'default-test@example.test';


--  try to insert an existing email 

INSERT INTO members
    (first_name, last_name, email, registration_date)
VALUES
    ('Test', 'Duplicate', 'mohamed.amrani@example.test', '2026-12-20');

-- expected ====> Duplicate entry error (1062)


-- try to insert an existing ISBN

INSERT INTO books (title, author, isbn)
VALUES ('Test Book', 'Test Author', '9780132350884');

-- expected ====> duplicate entry error (1062)


-- try to use an invalid member status

INSERT INTO members
    (first_name, last_name, email, registration_date, status)
VALUES
    ('Test', 'Invalid', 'invalid-status@example.test',
     '2026-12-20', 'inactive');

-- expected: CHECK constraint error ==> (3819)


-- try to use an invalid publication year

INSERT INTO books (title, author, isbn, publication_year)
VALUES ('Test Book', 'Test Author', '9999999999999', 0);

-- expected: CHECK constraint error ==> (3819)


-- try to insert invalid loan dates

INSERT INTO loans
    (loan_date, expected_return_date, member_id, book_id)
VALUES
    ('2026-12-20', '2026-12-15', 1, 1);

-- expected: CHECK constraint error ==> (3819)


-- try to use a <member> that does not exist

INSERT INTO loans
    (loan_date, expected_return_date, member_id, book_id)
VALUES
    ('2026-12-20', '2026-12-30', 999999, 1);

-- expected: Foreign key error => (1452)


-- try to use a book that does not exist 

INSERT INTO loans
    (loan_date, expected_return_date, member_id, book_id)
VALUES
    ('2026-12-20', '2026-12-30', 1, 999999);

-- expected: foreign key error ==> (1452) 


-- try to delete a member who has loan history

DELETE FROM members
WHERE id = 1;

-- expected ===> foreign key error ==> (1451)
