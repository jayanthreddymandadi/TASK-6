# Task 6 - Sales Trend Analysis (Data Analyst Internship)

## 📌 Objective
Analyze **monthly revenue** and **order volume** from the `online_sales.orders` dataset using PostgreSQL.

---

## 🛠 Tools
- PostgreSQL
- SQL (Aggregation, Grouping, Sorting)

---

## 📂 Steps Done
1. Created a PostgreSQL database `sales_db`.
2. Created a schema `online_sales` and table `orders`.
3. Inserted sample sales dataset (Jan–Apr 2023).
4. Wrote SQL queries to:
   - Calculate monthly revenue & order volume.
   - Identify top 3 months by sales revenue.

---

## 📊 SQL Queries

### Monthly Revenue & Order Volume
```sql
SELECT 
    EXTRACT(YEAR FROM order_date) AS order_year,
    EXTRACT(MONTH FROM order_date) AS order_month,
    SUM(amount) AS total_revenue,
    COUNT(DISTINCT order_id) AS total_orders
FROM online_sales.orders
GROUP BY order_year, order_month
ORDER BY order_year, order_month;

### Top 3 Months By Revenue
```sql
SELECT 
    EXTRACT(YEAR FROM order_date) AS order_year,
    EXTRACT(MONTH FROM order_date) AS order_month,
    SUM(amount) AS total_revenue,
    COUNT(DISTINCT order_id) AS total_orders
FROM online_sales.orders
GROUP BY order_year, order_month
ORDER BY total_revenue DESC
LIMIT 3;

