# BiblioTech

A relational database project designed to manage a library's books, members, categories, and borrowing operations. The database is implemented with **MySQL 8.0** and follows relational database design principles, including primary keys, foreign keys, constraints, and many-to-many relationships.

## Project Overview

BiblioTech provides a structured database for managing the main operations of a library:

- Registering and managing library members.
- Storing books and their bibliographic information.
- Organizing books into categories.
- Recording book loans and returns.
- Identifying overdue loans and tracking borrowing activity.
- Enforcing data integrity through database constraints.

## Database Design

The database contains five main tables:

| Table | Responsibility |
|---|---|
| `members` | Stores member information and account status. |
| `books` | Stores book details, ISBN, publication year, and copy count. |
| `categories` | Defines the available book categories. |
| `book_categories` | Connects books and categories through a many-to-many relationship. |
| `loans` | Records borrowing dates, expected returns, actual returns, members, and books. |

### Entity Relationships

- One member can have multiple loan records.
- One book can appear in multiple loan records.
- Books and categories have a many-to-many relationship through `book_categories`.

### Integrity Rules

The schema applies:

- Primary keys to uniquely identify records.
- Foreign keys to maintain relationships between tables.
- Unique constraints on member emails, book ISBNs, and category labels.
- Check constraints for member status and valid dates.
- `ON DELETE CASCADE` for book-category relationships.
- `ON DELETE RESTRICT` to prevent deleting members or books with loan history.

## Entity Relationship Diagram

The ERD illustrates the database entities, attributes, and relationships.

[View the Entity Relationship Diagram (PDF)](docs/ERD.pdf)

## Technologies

- **Database:** MySQL 8.0
- **Query Language:** SQL
- **Database Design:** Relational Model and ERD
- **Development Environment:** MySQL Workbench / Docker Desktop

## Project Structure

```text
BiblioTech/
├── database/
│   ├── schema.sql
│   ├── seed.sql
│   ├── queries.sql
│   └── integrity_tests.sql
│
├── docs/
│   ├── erd.pdf
│   └── tests/
│       └── manual-test-log.md
│
├── .gitignore
└── README.md
```

## Getting Started

### Prerequisites

- MySQL Server 8.0 or later.
- MySQL Workbench or the MySQL command-line client.
- A running MySQL instance. Docker can be used to run the database locally.

### 1. Create the Database

Clone the repository:

```bash
git clone https://github.com/mndoumghar/BiblioTech.git
cd BiblioTech
```

Execute the schema script:

```bash
mysql -h 127.0.0.1 -P 3306 -u root -p < database/schema.sql
```

This creates the `bibliotech` database and its tables.

### 2. Insert Sample Data

Execute the seed script:

```bash
mysql -h 127.0.0.1 -P 3306 -u root -p < database/seed.sql
```

The script inserts the sample members, books, categories, relationships, and loan records.

**Important:** Run the seed script once on a clean database. It uses predefined IDs and is not designed to be executed repeatedly on populated tables.

### 3. Execute SQL Queries

Run the analytical and reporting queries:

```bash
mysql -h 127.0.0.1 -P 3306 -u root -p bibliotech < database/queries.sql
```

The query collection demonstrates:

- Filtering, sorting, and limiting results.
- `INNER JOIN` and `LEFT JOIN`.
- Aggregations using `COUNT`, `SUM`, and `AVG`.
- Grouping with `GROUP BY` and filtering with `HAVING`.
- Identifying overdue loans and books that have never been borrowed.

### 4. Verify the Sample Data

After importing the data, execute:

```sql
USE bibliotech;

SELECT
    (SELECT COUNT(*) FROM members) AS total_members,
    (SELECT COUNT(*) FROM books) AS total_books,
    (SELECT COUNT(*) FROM categories) AS total_categories,
    (SELECT COUNT(*) FROM book_categories) AS total_book_categories,
    (SELECT COUNT(*) FROM loans) AS total_loans;
```

Expected sample dataset:

| Table | Expected records |
|---|---:|
| Members | 10 |
| Books | 20 |
| Categories | 7 |
| Book-category relationships | 28 |
| Loans | 18 |

### 5. Run Integrity Tests

The integrity test script is located at:

```text
database/integrity_tests.sql
```

It contains tests for default values, duplicate emails, duplicate ISBNs, invalid member statuses, invalid publication years, invalid loan dates, foreign key violations, and deletion restrictions.

Execute each test separately and compare the result with its expected outcome.

Record the actual results in:

```text
docs/tests/manual-test-log.md
```

## Sample Data Scenarios

The sample dataset includes:

- Members with active and suspended statuses.
- Books associated with one or more categories.
- Loans that were returned on time.
- Loans returned after their expected return date.
- Loans that are still open.
- Overdue loans.
- Books that have never been borrowed.

## Database Reset

To recreate the database from scratch, first remove the existing database:

```bash
mysql -h 127.0.0.1 -P 3306 -u root -p -e "DROP DATABASE IF EXISTS bibliotech;"
```

Then execute the schema and seed scripts again, in that order.

**Warning:** Dropping the database permanently deletes its existing data.

## Author

**Mohamed Ndoumghar**

GitHub: [@mndoumghar](https://github.com/mndoumghar)

---

BiblioTech — Library Database Management Project