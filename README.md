# Retail Sales Analysis System (SQL)

## Project Overview

The Retail Sales Analysis System is a SQL-based database project designed to analyse retail sales data, customer purchasing behaviour, product performance, and revenue trends.

The project uses MySQL to store and analyse data across multiple related tables.

## Objectives

- Design a relational database for a retail store.
- Analyse overall sales and revenue.
- Identify top-selling and highest-revenue products.
- Understand customer purchasing behaviour.
- Analyse monthly revenue and product category performance.
- Generate useful business insights using SQL.

## Database Structure

The database contains four tables:

| Table       | Description                                      |
| ----------- | ------------------------------------------------ |
| customers   | Stores customer information                      |
| products    | Stores product details                           |
| orders      | Stores customer order information                |
| order_items | Stores products and quantities within each order |

## SQL Concepts Used

- SELECT, WHERE, ORDER BY, LIMIT
- Aggregate Functions (SUM, AVG, COUNT, MIN, MAX)
- GROUP BY and HAVING
- INNER JOIN, LEFT JOIN and other JOIN operations
- Subqueries and Correlated Subqueries
- Common Table Expressions (CTEs)
- CASE Statements
- Window Functions (RANK, ROW_NUMBER, DENSE_RANK, LAG, LEAD)
- Running Totals
- Indexes and EXPLAIN
- Transactions and ACID properties
- Database Normalization

## Key Business Insights

- Highest-revenue product: Laptop — ₹55,000
- Highest-spending customer: Aman Sharma — ₹66,500
- Best-performing category: Electronics — ₹80,000
- Overall recorded revenue: ₹1,02,200
- Average order value: ₹20,440

## Tools Used

- MySQL
- MySQL Workbench
- Git and GitHub

## Project Structure

```text
retail-sales-analysis-sql/
│
├── database/
│   ├── create_tables.sql
│   └── insert_data.sql
│
├── queries/
│   ├── sales_analysis.sql
│   ├── customer_analysis.sql
│   └── product_analysis.sql
│
├── documentation/
│   └── business_insights.txt
│
└── README.md
```

## Conclusion

This project demonstrates practical SQL skills, relational database design, data analysis, and the ability to convert raw sales data into meaningful business insights.

---

\*\*Author: Pritam Das
