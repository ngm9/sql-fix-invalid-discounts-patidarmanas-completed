# Task Overview

In this task you are working with a simple PostgreSQL database for a product catalog used by a small online marketplace. The database is already created and populated in one pass, but some product records contain incorrect discount_percent values because of manual data entry mistakes. Your goal is to fix this data-quality issue using beginner-level SQL only, by writing a safe query that updates only the invalid discounts, then verifying that the corrected data looks as expected. The deployment and schema are already working; you only need to focus on the SQL logic to clean up the discounts.

## Database Access

- Host: `<DROPLET_IP>`
- Port: 5432
- Database name: `utkrusht_db`
- Username: `utkrusht_user`
- Password: `utkrusht_pass`

You can connect to the database using any PostgreSQL client you prefer, such as psql, pgAdmin, DBeaver, TablePlus, or DataGrip. Use the connection details above to run SELECT and UPDATE statements against the existing schema.

### Objectives
- Write a SELECT query that helps you inspect discount_percent values in the products table so you can understand which rows are valid or invalid.
- Write a safe UPDATE statement that changes only invalid discount_percent values to a safe default value.
- Ensure that products with already valid discounts remain unchanged after your UPDATE.
- Write a verification SELECT query that clearly shows the corrected discounts and confirms that there are no remaining invalid discount_percent values.
- Produce queries that are easy to read and use only beginner-level SQL features.

### How to Verify
- First, run a SELECT query on the products table to see the current discount_percent values for all products. Confirm that some rows have negative discounts, discounts greater than 100, or NULL discounts.
- After you run your UPDATE statement, run another SELECT query that filters for any remaining invalid discounts.
- Verification is successful if your follow-up SELECT returns zero rows that match the invalid conditions and shows that all discounts are now within a valid range and not NULL.
- Optionally, compare a few specific product rows before and after the UPDATE to ensure that previously valid discounts did not change.
- Make sure your queries execute without syntax errors and return logically correct results that match the business expectation of safe, non-negative, and reasonable discount percentages.

### Helpful Tips
- Consider which columns in the products table are relevant for this task, especially the discount_percent column and any identifiers that help you review specific rows.
- Think about how to use a WHERE clause to precisely target only the rows with invalid discount values instead of updating every row in the table.
- Explore the use of comparison operators.
- Review basic SELECT queries with ORDER BY so you can quickly scan which products have unusual or suspicious discount_percent values.
- Consider running a SELECT first to see which rows would be affected by your UPDATE before you actually run the UPDATE.
