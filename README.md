# PostgreSQL Amazon Analysis

End-to-end PostgreSQL analytics and stored procedures project using realistic a E-Commerce (Amazon) dataset.

## Overview


This project analyzes an e-commerce platform to uncover insights about:

- Product and category sales performance  
- Customer purchasing behavior and lifetime value  
- Regional demand patterns  
- Revenue trends and year-over-year changes  
- Seller performance and operational metrics  
- Inventory management and order lifecycle handling 

The project is implemented entirely using **PostgreSQL**, combining **analytical SQL queries** with **transactional stored procedures** to simulate real-world backend behavior.

---

## Database Schema

The database is designed using a normalized relational schema that models a real-world e-commerce system.

### Core Entities
- customers  
- sellers  
- products  
- categories  

### Transactional & Operational Tables
- orders  
- order_items  
- payments  
- shipping  
- inventory  

### Entity Relationship Diagram (ERD)

![ERD](erd/amazon_erd.png)

> The schema cleanly separates master data, transactional data, and operational data,
> enabling scalable analytics and backend logic.

---

## SQL Analysis & Business Questions

This project contains multiple analytical SQL queries and stored procedures written
in PostgreSQL to answer realistic business questions related to sales, customers,
inventory, and operations.

Below are selected analyses and outputs that best demonstrate the depth of the project.

---

## Sample Query Outputs

### 1. Q4 – Monthly Sales Trend (Month-over-Month Comparison)
![Monthly Sales Trend](outputs/q4_sales_trend.png)

Analyzes monthly revenue for 2023 and 2024 using window functions (LAG) to compare
current month sales with the previous month and identify trends or seasonality.

---

### 2. Q6 – Best-Selling Product Category by State
![Best Category by State](outputs/q6_best_selling_category.png)

Identifies the top-performing product category in each state using aggregations
and DENSE_RANK, highlighting regional demand patterns.

---

### 3. Q7 – Customer Lifetime Value (CLV) Ranking
![Customer Lifetime Value](outputs/q7_customer_lifetime_value.png)

Calculates total revenue contributed by each customer over time and ranks them
to identify high-value customers.

---

### 4. Q18 – Products with Highest Revenue Decline (YoY)
![Revenue Decline](outputs/q18_revenue_decline.png)

Compares product-level revenue between 2022 and 2023 to identify underperforming
products based on year-over-year percentage decline.

---

### 5. Q20 – Order Cancellation & Inventory Reconciliation (Stored Procedure)
![Stored Procedure Execution](outputs/q20_stored_procedure.png)

Demonstrates transactional backend logic using PL/pgSQL:
- Validates order state  
- Cancels orders safely  
- Restores inventory per product using a FOR loop  
- Prevents duplicate cancellations via exception handling  

Screenshots show before/after inventory changes, procedure execution,
and error handling.

---

> These screenshots represent selected outputs and executions.  
> The complete set of SQL queries and stored procedures is available in the repository.

---

## Project Structure

```text
postgres-amazon-analysis/
│
├── schema/        # Database schema (DDL)
├── queries/       # Analytical SQL queries
├── procedures/    # Stored procedures (PL/pgSQL)
├── outputs/       # Selected query & procedure screenshots
├── erd/           # Entity Relationship Diagram
├── notes/         # Design decisions and assumptions
└── README.md
## How to Run This Project

1. Create a PostgreSQL database  
2. Run the schema file:

    \i schema/01_schema.sql

3. Load the CSV files into their respective tables  
4. Run the analytical queries:

    \i queries/02_queries.sql

---

## Tech Stack

- PostgreSQL
- SQL
- CSV
- GitHub

---

## SQL Concepts Used

- Joins (INNER, LEFT)
- Aggregations (SUM, COUNT, AVG)
- Window functions (LAG, DENSE_RANK)
- Common Table Expressions (CTEs)
- Date and time analysis
- Conditional logic (CASE WHEN)
- Stored procedures (PL/pgSQL)
- Control flow (IF conditions, FOR loops)
- Exception handling (RAISE NOTICE, RAISE EXCEPTION)
- Transactional logic and data integrity


## Author

Vaibhav  
PostgreSQL · SQL Analytics · Data Analysis
