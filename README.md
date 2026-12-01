# Retail Sales Analysis System

A MySQL-based project that analyses retail sales, customer purchasing behaviour, product performance, and revenue trends.

## Project Overview

The Retail Sales Analysis System is a relational database project built using MySQL. It uses sample retail data to explore sales performance and generate useful business insights.

The database contains four related tables: `customers`, `products`, `orders`, and `order_items`.

## Project Objectives

- Design a relational database for a retail business.
- Analyse total and monthly sales revenue.
- Identify best-selling and highest-revenue products.
- Understand customer spending behaviour.
- Compare product category performance.
- Identify repeat customers and top-spending customers.

## Database Schema

| Table | Purpose |
|---|---|
| `customers` | Stores customer details |
| `products` | Stores product information and prices |
| `orders` | Stores customer order details |
| `order_items` | Stores products, quantities, and prices for each order |

### Relationships

- One customer can place multiple orders.
- One order can contain multiple order items.
- Each order item refers to a product.

## SQL Concepts Demonstrated

- SELECT, WHERE, ORDER BY, and LIMIT
- INNER JOIN and LEFT JOIN
- Aggregate functions: SUM, AVG, and COUNT
- GROUP BY and HAVING
- Common Table Expressions (CTEs)
- Window functions: RANK() and SUM() OVER()
- Running revenue totals
- Date functions: YEAR() and MONTHNAME()

## Key Business Insights

Based on the sample dataset:

| Metric | Result |
|---|---:|
| Overall recorded revenue | ₹1,02,200 |
| Highest-revenue product | Laptop — ₹55,000 |
| Highest-spending customer | Aman Sharma — ₹66,500 |
| Best-performing category | Electronics — ₹80,000 |
| Average order value | ₹20,440 |

*Revenue calculations use order items recorded in the database. Orders without order items are not included.*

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

## Tools Used

- MySQL
- MySQL Workbench
- Git
- GitHub

## How to Run the Project

1. Clone or download this repository.
2. Open MySQL Workbench.
3. Execute `database/create_tables.sql` to create the database and tables.
4. Execute `database/insert_data.sql` to insert the sample data.
5. Open and execute the SQL files inside the `queries/` folder.

Run the setup scripts in a fresh database to avoid duplicate records.

## Conclusion

This project demonstrates practical SQL skills, relational database design, data analysis, and the ability to turn sample retail data into meaningful business insights.

## Author

**Pritam Das**

[GitHub Profile](https://github.com/Pritam-5603)