# SQL Database for FinTech Trading Platform

This project is a complete, from-scratch database for a simulated FinTech trading platform, built using MySQL.

The primary goal of this project is to demonstrate strong, practical skills in advanced SQL, relational database design, and writing secure, transaction-based business logic—all critical for a high-volume FinTech environment.

## Key Features & Skills Demonstrated

* **Advanced Stored Procedures:** The `sp_ExecuteTrade` procedure handles all "buy" and "sell" logic.
* **ACID-Compliant Transactions:** The stored procedure uses `START TRANSACTION`, `COMMIT`, and `ROLLBACK` to ensure every trade either fully completes or fails safely, guaranteeing 100% data integrity with no partial updates.
* **Relational Database Design:** A normalized, 5-table schema (Users, Stocks, Portfolios, etc.) designed to be efficient and scalable.
* **Complex Joins & Views:** The `UserPortfolioValue_View` uses multiple joins to create a simple, optimized report for real-time portfolio valuation.
* **Business Logic in SQL:** Error handling and business rules (e.g., checking for "Insufficient funds" or "Insufficient stock") are built directly into the database logic.

## How to Run
1.  Use a MySQL client like MySQL Workbench.
2.  Run `1_schema.sql` to create the database and tables.
3.  Run `2_stored_procedures.sql` to create the main trading logic.
4.  Run `3_views.sql` to create the reporting view.
5.  (Optional) Run `4_test_queries.sql` to simulate trades and see the system in action.

## Technologies
* **MySQL** (SQL, Stored Procedures, Views, Transactions)