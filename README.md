# SQL Portfolio project - Alex Still

Portfolio project to showcase SQL for QA Engineering focussing on validating data quality, constraints, and business rules within a simple e-commerce database (simulated) using **SQLite and SQL**

This will link to my main portfolio project focussing on E2E UI testing using Playwright, so this will be lightweight in comparison.

## Stack
- SQLite / SQL
- VS Code
- GitHub

## What this project covers:
- Table design with constraints (Primary key and Not Null)
- Inserting realistic test data (Negative and Positive cases)
- Indentifying data quality issues using SQL
- Validation queries that would used in a real database

## Database context
This database will mock a simple e-commerce site containing: 
- Users
- Products 
- Orders

## QA Validation Tests

All SQL test queries are stored in `qa-tests.sql`.  
You can run this file in your database to detect data issues, including:

- Duplicate emails  
- Invalid email format  
- Weak or short passwords  
- Invalid roles  
- Missing critical fields  

**Usage:**  
1. Open your database tool (I am using DB Browser for sqlite for this).  
2. Run all queries from `qa-tests.sql`.  
3. Any returned rows indicate a data issue.

## Findings

1. Duplciate emails - 1 row returned (alice@email.com)
2. Invalid email - 1 row returned ('')
3. Short or weak passwords - 3 returned
4. Invalid roles - 0 rows returned
5. Missing critical fields - 0 rows returned



