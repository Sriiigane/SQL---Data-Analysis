# SQL Data Analysis

## Project Overview

This project focuses on analyzing sales data using SQL in MySQL Workbench. The main objective is to explore the dataset, retrieve meaningful information, and identify useful business insights through SQL queries.

## Objectives

- Analyze customer purchasing behavior.
- Identify the top 10 customers based on total spending.
- Calculate the average order value.
- Analyze sales across different regions.
- Compare revenue across product categories.
- Identify high-value orders.
- Count the total number of orders.

## Dataset Description

The dataset contains 200 order records with the following columns:

| Column Name | Description |
|---|---|
| order_id | Unique order ID |
| customer_name | Name of the customer |
| order_date | Date of the order |
| category | Product category |
| sub_category | Product subcategory |
| product_name | Name of the product |
| quantity | Quantity purchased |
| unit_price | Price per unit |
| total_price | Total price of the order |
| region | Sales region |

## Tools Used

- MySQL Workbench
- SQL
- GitHub

## SQL Concepts Used

- SELECT
- WHERE
- GROUP BY
- ORDER BY
- SUM()
- AVG()
- COUNT()
- LIMIT

## Analysis and Results

### 1. Top 10 Customers by Total Spending

**SQL Query:**

```sql
SELECT
    customer_name,
    SUM(total_price) AS total_spending
FROM orders
GROUP BY customer_name
ORDER BY total_spending DESC
LIMIT 10;
```

**Result:**

| Customer Name | Total Spending |
|---|---:|
| Lynn Garrison | 47,940.00 |
| Debbie Turner | 44,990.00 |
| Megan Charles | 44,620.00 |
| Michelle Beltran | 42,471.00 |
| Rick Sanford | 41,211.00 |
| Patrick Watson | 37,680.00 |
| Christopher Meyer | 37,320.00 |
| Todd Barnes | 36,152.00 |
| Stephanie Martinez | 34,576.00 |
| Kimberly Alvarado | 31,752.00 |

**Finding:** Lynn Garrison is the highest-spending customer, with total spending of 47,940.00.

### 2. Average Order Value

**SQL Query:**

```sql
SELECT
    AVG(total_price) AS average_order_value
FROM orders;
```

**Result:**

| Average Order Value |
|---:|
| 12,100.535 |

**Finding:** The average order value is approximately 12,100.54.

### 3. Region-Wise Sales Analysis

**SQL Query:**

```sql
SELECT
    region,
    SUM(total_price) AS total_sales
FROM orders
GROUP BY region
ORDER BY total_sales DESC;
```

**Result:**

| Region | Total Sales |
|---|---:|
| South | 808,651.00 |
| East | 619,250.00 |
| West | 599,367.00 |
| North | 392,839.00 |

**Finding:** The South region generated the highest sales, while the North region generated the lowest sales.

### 4. Category-Wise Sales Analysis

**SQL Query:**

```sql
SELECT
    category,
    SUM(total_price) AS total_revenue
FROM orders
GROUP BY category
ORDER BY total_revenue DESC;
```

**Result:**

| Category | Total Revenue |
|---|---:|
| Furniture | 714,399.00 |
| Grocery | 672,147.00 |
| Electronics | 549,302.00 |
| Clothing | 484,259.00 |

**Finding:** Furniture generated the highest revenue, while Clothing generated the lowest revenue.

### 5. Orders Above 10,000

**SQL Query:**

```sql
SELECT *
FROM orders
WHERE total_price > 10000;
```

**Result:** 73 matching orders.

**Finding:** A total of 73 orders have a total price greater than 10,000.

### 6. Total Number of Orders

**SQL Query:**

```sql
SELECT
    COUNT(*) AS total_orders
FROM orders;
```

**Result:**

| Total Orders |
|---:|
| 200 |

**Finding:** The dataset contains 200 order records.

## Project Structure

```text
SQL-Data-Analysis/
│
├── README.md
├── analysis.sql
├── orders.csv
│
└── screenshots/
    ├── top_customers.png
    ├── average_order_value.png
    ├── region_wise_sales.png
    └── category_wise_sales.png
```

## Conclusion

Through this project, I analyzed a sales dataset containing 200 order records using SQL. I identified the top customers, calculated the average order value, analyzed regional and category-wise sales, filtered high-value orders, and counted the total number of orders.

This project helped me strengthen my practical SQL skills and understand how SQL can be used to extract meaningful business insights from datasets.

## Author

**Srinithi S**

MCA Final Year Student

