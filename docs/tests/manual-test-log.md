
# BiblioTech - Manual Test Log

## Test environment

- Database: MySQL 8.0
- Project: BiblioTech
- Test date: To be completed
- Tester: mndoumghar

## Integrity tests

| # | Test | Expected result | Status |
|---|---|---|---|
| 1 | Default member status | active | Not tested |
| 2 | Duplicate member email | Rejected (1062) | Not tested |
| 3 | Duplicate book ISBN | Rejected (1062) | Not tested |
| 4 | Invalid member status | Rejected (3819) | Not tested |
| 5 | Invalid publication year | Rejected (3819) | Not tested |
| 6 | Invalid loan dates | Rejected (3819) | Not tested |
| 7 | Non-existent member ID | Rejected (1452) | Not tested |
| 8 | Non-existent book ID | Rejected (1452) | Not tested |
| 9 | Delete member with loan history | Rejected (1451) | Not tested |

## Notes

- Each test must be executed separately.
- Expected errors must be checked against the actual MySQL output.
- No test should leave unwanted records in the database.
- A successful test means the database behaved as expected.

## Test conclusion

Pending execution and verification of all tests.
