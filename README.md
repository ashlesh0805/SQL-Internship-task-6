## SQL Developer Internship - Task 6

# Task: Subqueries and Nested Queries

# Objective
Learn how to write and use subqueries in SQL to filter, compare, or generate derived results from existing tables.

# Tools
- DB Browser for SQLite  
- Visual Studio Code  
-  SQL*Plus  

# Deliverables
- SQL queries demonstrating different types of subqueries:  
  - **Scalar Subqueries** (return single values)  
  - **Correlated Subqueries** (depend on outer query)  
  - **Multiple-row Subqueries** using **IN** or **EXISTS**  
  - **Derived Tables** in the **FROM** clause  

# Database Schema
- Customers : Stores customer details  
- Products : Stores product details  
- Orders : Stores purchase records (linked to Customers & Products)  

# Outcome
Improved ability to solve complex SQL problems using nested queries and understand advanced query structures.

## Key Concepts
-- Subqueries inside `SELECT`, `WHERE`, and `FROM` clauses  
-- Scalar and correlated subqueries  
-- Multiple-row subqueries with `IN` and `EXISTS`  
-- Derived tables  

```sql
# How to Run
1. Open your SQL environment (DB Browser for SQLite, Visual Studio Code, or MySQL).  
2. Create the **Customers**, **Products**, and **Orders** tables.  
3. Insert the sample records provided in the `task6.sql` script.  
4. Run each query to test scalar, correlated, multiple-row, and derived table subqueries.  
5. Verify the results in the output panel.  
