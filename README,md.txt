# Retail Sales Analysis | MySQL

**SQL Portfolio Project | Data Analytics**

## Project Overview

This project involves analyzing retail transaction data using MySQL to identify sales trends, evaluate customer purchasing behavior, and derive meaningful business insights.

The analysis focuses on solving real-world business questions through SQL queries, covering data exploration, data quality checks, aggregations, date-based analysis, and advanced SQL techniques.

The objective is to demonstrate practical SQL proficiency and the ability to translate business requirements into analytical queries.

---

## Technical Stack

- **Database:** MySQL
- **SQL Environment:** MySQL Workbench
- **Query Language:** Structured Query Language (SQL)
- **Version Control:** Git & GitHub

---

## Dataset Information

The dataset contains retail transaction records with customer demographics, product categories, transaction dates, purchase quantities, and sales information.

**Columns used in the analysis:**

| Column | Description |
|---|---|
| transactions_id | Unique transaction ID |
| sale_date | Date of sale |
| sale_time | Time of sale |
| customer_id | Customer ID |
| gender | Customer gender |
| age | Customer age |
| category | Product category |
| quantity | Quantity purchased |
| price_per_unit | Price per unit |
| cogs | Cost of goods sold |
| total_sale | Total sales amount |

---

## SQL Analysis Performed

### 1. Database Management & Data Quality

- Created and selected the project database.
- Inspected the retail sales table.
- Modified column names using `ALTER TABLE`.
- Checked missing values using `IS NULL`.
- Examined the dataset structure and records.

### 2. Data Exploration

Performed initial analysis to understand the dataset:

- Total number of customers.
- Number of unique customers.
- Total number of distinct transactions.
- Total number of sales records.
- Identification of unique product categories.

### 3. Business Problem Solving

Solved 10 business-oriented SQL problems:

| No. | Business Question | SQL Techniques |
|---|---|---|
| 01 | Retrieve sales made on a specific date. | WHERE |
| 02 | Identify clothing transactions with quantity greater than 10 during November 2022. | WHERE, AND, DATE_FORMAT() |
| 03 | Calculate total sales and orders for each category. | SUM(), COUNT(), GROUP BY |
| 04 | Find the average age of customers purchasing beauty products. | AVG(), ROUND(), WHERE |
| 05 | Retrieve transactions with sales exceeding 1,000. | WHERE, Comparison Operators |
| 06 | Calculate transactions by gender within each category. | COUNT(), GROUP BY |
| 07 | Identify the best-selling month in each year based on average sales. | EXTRACT(), AVG(), RANK(), PARTITION BY |
| 08 | Identify the top five customers based on total sales. | SUM(), GROUP BY, ORDER BY, LIMIT |
| 09 | Calculate unique customers purchasing from each category. | COUNT(DISTINCT), GROUP BY |
| 10 | Categorize transactions into morning, afternoon, and evening shifts. | CTE, CASE WHEN, EXTRACT(), GROUP BY |

---

## SQL Concepts Demonstrated

**Basic SQL**
- SELECT, DISTINCT
- WHERE, AND
- ORDER BY, LIMIT
- IS NULL

**Aggregate Functions**
- COUNT()
- SUM()
- AVG()
- ROUND()

**Grouping & Filtering**
- GROUP BY
- HAVING
- Conditional filtering

**Date & Time Functions**
- DATE_FORMAT()
- EXTRACT()

**Advanced SQL**
- Common Table Expressions (CTEs)
- CASE WHEN statements
- Window Functions
- RANK()
- PARTITION BY

**Database Operations**
- CREATE DATABASE
- USE
- SHOW TABLES
- ALTER TABLE

---

## Key Analytical Applications

This project demonstrates how SQL can be applied to:

- Evaluate category-wise sales performance.
- Understand customer purchasing patterns.
- Analyze sales performance across different months.
- Identify high-value customers.
- Compare customer transactions across genders.
- Understand transaction distribution by time of day.

---

## Repository Structure

```text
Retail-Sales-Analysis/
│
├── Retail_Sales_Analysis.sql
│
└── README.md
```

---

## How to Execute

1. Clone or download this repository.
2. Open MySQL Workbench.
3. Import the retail sales dataset into MySQL.
4. Open `Retail_Sales_Analysis.sql`.
5. Execute the SQL statements in sequence.
6. Review the query outputs to understand the analysis.

---

## Skills Demonstrated

- SQL Query Development
- Relational Database Management
- Data Exploration
- Data Quality Checks
- Business-Oriented Problem Solving
- Customer & Sales Analysis
- Date and Time-Based Analysis
- Advanced SQL Query Techniques

---

## Project Summary

Through this project, I applied SQL concepts to explore retail transaction data and solve business-related analytical problems.

The project strengthened my practical understanding of MySQL, particularly in writing structured queries, performing aggregations, analyzing trends, and using advanced SQL features such as CTEs and window functions.

**Project Category:** Data Analytics

**Domain:** Retail & Sales

**Database:** MySQL

**Author:** Padmini