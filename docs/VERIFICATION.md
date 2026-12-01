# Verification record

Evidence: user-supplied SSMS screenshots and text, November 30, 2026. Private originals remain outside this repository; desktop screenshots are excluded from publication.

- Six tables: 20 rows each; no missing line prices.
- Nine report result sets: eight with 20 rows, low-stock with zero; no SQL errors shown.
- 17 passing rule tests: unique email; five foreign-key updates; negative amounts and stock; zero quantity; null line price; below/equal/above inventory threshold; stable line revenue after catalog price change.
- Five passing report tests: July, December, duplicate names, separate years, empty category.
- Both suites returned zero open transactions.
- Reconciliation flagged only Order 1000: 119.98 versus 79.99; total difference 39.99.

The reporting suite emitted a NULL-elimination warning. An empty-category LEFT JOIN supplies a missing product value excluded by COUNT(ProductID); the expected zero count passed. Warning retained, not suppressed.

The first installer committed schema and seed before its final display failed on an unquoted RowCount alias. The alias was fixed; a separate read-only check verified the committed data. At 15:43 PST, user-supplied results confirmed clean execution of the corrected installer in CS660_Portfolio_Validation: SETUP COMPLETED, 20 rows in each of six tables, CollisionTest PASS, CountsAfterCollision PASS, and zero open transactions. The validation database remains available locally. Only the database name was changed for this installer test. Optional DML examples and deletion behavior remain untested. The 22 assertions are scoped checks, not exhaustive coverage.

The report test contains copies of the actual pivot and category-count queries. Keep those copies synchronized with future report edits.

## Source boundaries

Original files: Tylan_Knight_DML.sql, Tylan_Knight_REPORT.sql, and CS660 Unit 2 IP ERD.drawio.pdf. Live metadata supplied November 30 verified Category, Customer, Orders, Product and Supplier; identities starting at 1 except Orders at 1000; unique customer email; three trusted/enabled foreign keys; Address varchar(150); no check constraints; zero approximate rows.

OrderDetail reconstruction, nonnegative/positive checks, seeded UnitPrice, revised revenue/pivot queries and tests are assisted portfolio work. Historical DDL and the original execution environment remain unresolved.

