#Retail Sales Analysis Using SQL

## Project Overview

This project analyzes retail sales data using PostgreSQL and SQL.

The objective of this project is to analyze sales performance, customer behavior, product performance, regional sales, payment modes, and business KPIs using SQL queries.

---

## Business Objective

The main objectives of this project are:

- Analyze total sales and revenue performance
- Identify top-performing products and customers
- Analyze sales by region, city, category, and customer segment
- Evaluate payment mode performance
- Analyze customer and product performance using JOINs
- Use advanced SQL techniques for business analysis
- Generate meaningful business insights from sales data

---

## Database Tables

### 1. Sales Table

The sales table contains transactional sales data.

Important columns:

- Order ID
- Order Date
- Region
- City
- Category
- Product
- Unit Price
- Quantity
- Discount Product
- Channel
- Payment Mode
- Customer Segment
- Sales Representative
- Rating
- Gross Sale
- Discount Amount
- Net Sale
- Customer ID
- Product ID

---

### 2. Customers Table

The customers table contains customer master data.

Columns:

- Customer ID
- Customer Name
- City
- Customer Segment

---

### 3. Products Table

The products table contains product master data.

Columns:

- Product ID
- Product
- Category
- Unit Price

---

## SQL Concepts Used

This project includes 100 SQL queries covering:

### Basic SQL
- SELECT
- WHERE
- DISTINCT
- ORDER BY
- LIMIT

### Aggregate Functions
- SUM()
- COUNT()
- AVG()
- MIN()
- MAX()

### Grouping
- GROUP BY
- HAVING

### Filtering
- BETWEEN
- IN
- LIKE

### Joins
- INNER JOIN
- Customer and Sales Analysis
- Product and Sales Analysis

### Subqueries
- Average Sales Analysis
- Above Average Sales
- Percentage Contribution

### CTEs
- WITH Clause
- Customer Sales Analysis
- Product Ranking

### Window Functions
- RANK()
- LAG()
- SUM() OVER()

### Advanced Business Analysis
- Running Total of Monthly Sales
- Month-over-Month Sales Comparison
- Product Ranking
- Customer Performance Analysis
- Category Sales Contribution
- Complete Business Performance Summary

---

## Key Business Analysis

The project analyzes:

- Total Sales
- Total Orders
- Total Quantity Sold
- Average Customer Rating
- Sales by Region
- Sales by City
- Sales by Category
- Top Customers
- Top Products
- Sales by Payment Mode
- Customer Segment Performance
- Product Category Performance
- Sales Representative Performance
- Monthly Sales Trends
- Running Sales Total
- Month-over-Month Sales Comparison

---

## Database Relationships

The database contains the following relationships:

- sales.customer_id → customers.customer_id
- sales.product_id → products.product_id

Primary keys and foreign keys were used to maintain data relationships and improve data integrity.

---

## Tools Used

- PostgreSQL
- pgAdmin
- SQL

---

## Project Outcome

This project demonstrates practical SQL skills including data analysis, relational database design, JOIN operations, CTEs, window functions, ranking, and business performance analysis.

The analysis provides insights into customer behavior, product performance, sales trends, and overall business performance.

---

## Author

Rupali Roman