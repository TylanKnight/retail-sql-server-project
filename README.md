# Retail SQL Server project

A CS660 coursework portfolio reconstruction by Tylan Knight, developed with AI assistance. Six related tables model customers, orders, order details, products, suppliers and categories.

**Verified November 30, 2026:** six tables with 20 rows each, nine executed reports, and 22 passing rule/report assertions from user-run SSMS sessions. The corrected installer also passed a clean installation and an existing-database rejection check in a separate validation database. Published portfolio reconstruction; see the verification record for scope and limitations.

## Run in SSMS

1. Connect to a local SQL Server instance. Verified environment: SQL Server Express 17.0 and SSMS 22.
2. Execute all of `sql/00_setup_ssms.sql` once. It creates CS660_Portfolio_20261130, refuses an existing database, and loads sample data. It does not modify RetailStoreDB. SQLCMD mode is not required.
3. Run `sql/08_verify_setup.sql`: expect six tables with 20 rows each and zero missing line prices.
4. Run `sql/03_reports.sql` and `sql/07_reconcile.sql`.
5. Run `sql/05_test_rules.sql` and `sql/06_test_reports.sql` separately: expect 17 and 5 passing assertions and zero open transactions. Temporary updates roll back.

Stop on unexpected errors. Do not rerun the seed against an existing database. The separate 01_schema and 02_seed files are components for inspection; do not execute them after the combined installer. If executed separately using sqlcmd, use -b and stop at the first error. Optional 04_dml_examples is unverified and can advance identity counters despite rollback.

## Reports

Monthly revenue by customer and product; category product counts; a customer/year sales pivot covering 12 months; low-stock inventory; product quantities sold; customer order history; supplier product listings; and average product price by category.

## Known data discrepancy

Order 1000 stores 119.98 but its one line totals 79.99. Stored order totals sum to 1026.71; line totals sum to 986.72. The **39.99 difference** is preserved and exposed by the reconciliation query. The evidence does not establish which value should change. Customer revenue uses order totals; product revenue uses line totals.

## Attribution

Original coursework supplied the DML, nine reporting queries and six-entity ERD. Current RetailStoreDB metadata verified five empty tables; the historical DDL file and live OrderDetail table were not recovered. AI assistance reconstructed the runnable schema, added checks and UnitPrice, revised reports, and prepared tests and documentation. Tylan executed the supplied scripts in SSMS and provided results for review.

UnitPrice uses sample catalog prices as an explicit seed assumption, not recovered historical prices. This verifies the current assisted reconstruction, not historical execution of every coursework artifact. It is an academic sample, not a production deployment or benchmark.

See [verification](docs/VERIFICATION.md).

