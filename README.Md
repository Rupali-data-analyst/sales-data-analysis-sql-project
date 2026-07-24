# Sales Data Analysis – SQL Project

## Project Overview

This project focuses on analyzing retail sales data using PostgreSQL and SQL.

The objective of this project is to identify sales trends, revenue drivers, customer performance, product performance, and business insights using SQL queries.

---

## Business Problem

The business wants to understand:

- Which products and categories generate the highest revenue?
- Which customers contribute the most to total sales?
- Which regions and cities perform best?
- Which payment modes and channels are most effective?
- How do different customer segments perform?
- What are the monthly sales trends?
- Which products are the top performers within each category?

---

## Dataset

The sales dataset contains 1,200+ sales transactions with information about:

- Order details
- Order date
- Region and city
- Product and category
- Unit price
- Quantity
- Discount
- Sales channel
- Payment mode
- Customer segment
- Sales representative
- Rating
- Gross sale
- Discount amount
- Net sale

---

## Database Structure

The project contains three main tables:

### 1. Sales
Contains transaction-level sales information.

### 2. Customers
Contains customer details such as:

- Customer ID
- Customer Name
- City
- Customer Segment

### 3. Products
Contains product details such as:

- Product ID
- Product
- Category
- Unit Price

---

## Database Schema

![Database Schema](database_schema.png)

---

##  Dashboard Preview

### Excel Dashboard
![Excel Dashboard](excel_dashboard.png)

### Power BI Dashboard - Page 1
![Power BI Dashboard Page 1](powerbi_page1.png)

### Power BI Dashboard - Page 2
![Power BI Dashboard Page 2](powerbi_page2.png)

## SQL Concepts Used

This project includes 100 SQL queries covering:

- SELECT
- WHERE
- GROUP BY
- HAVING
- ORDER BY
- LIMIT
- Aggregate Functions
- CASE Statements
- Subqueries
- JOINs
- Common Table Expressions (CTEs)
- Window Functions
- RANK
- LAG
- Running Totals
- Month-over-Month Analysis
- Percentage Contribution Analysis
- Foreign Keys
- Business Performance Analysis

---

## Key Analysis Performed

### Sales Analysis
- Total sales
- Total orders
- Total quantity sold
- Average customer rating
- Sales by region
- Sales by city
- Sales by category

### Customer Analysis
- Customer-wise total sales
- Top 5 customers
- Customer segment performance
- Top customer in each city
- Customer sales compared with average customer sales

### Product Analysis
- Product-wise total sales
- Top 5 products
- Product ranking
- Product ranking within each category
- Top product from each category

### Advanced Analysis
- Monthly running sales total
- Month-over-month sales comparison
- Category sales contribution percentage
- Complete business performance summary

---

## Tools Used

- PostgreSQL
- pgAdmin 4
- SQL
- GitHub

---

## Project Structure

```text
sales-data-analysis-sql-project/
│
├── README.md
├── sales_project_queries.sql
├── database_schema.png
└── sales_data.csv


