# Retail Sales Data Analysis using SQL

## 📌 Project Overview
This project focuses on analyzing retail sales data using SQL to extract meaningful business insights. The dataset was collected in CSV format and imported into a MySQL database. The project includes data cleaning, exploratory data analysis (EDA), and advanced SQL queries to identify sales trends, customer behavior, and category performance.

---

## 🎯 Project Objectives
- Import and manage CSV retail datasets in SQL
- Perform data cleaning and validation
- Conduct exploratory data analysis (EDA)
- Analyze sales trends and customer behavior
- Generate business insights using SQL queries

---

## 🛠 Tools & Technologies
- MySQL
- SQL (Structured Query Language)
- Microsoft Excel
- CSV Dataset
- GitHub

---

## 📂 Dataset Information
The dataset contains transactional retail sales data including:

- Transaction ID
- Sale Date
- Sale Time
- Customer ID
- Gender
- Age
- Product Category
- Quantity
- Price per Unit
- Cost of Goods Sold (COGS)
- Total Sale Amount

The dataset was initially provided in **CSV format** and imported into the SQL database for analysis.

---

# 🗄 Database Setup

## Create Database
```sql
CREATE DATABASE Retail_Sales_Analysis;
USE Retail_Sales_Analysis;
```

## Create Table
```sql
DROP TABLE IF EXISTS retail_sales;

CREATE TABLE retail_sales(
    transactions_id INT PRIMARY KEY,
    sale_date DATE,
    sale_time TIME,
    customer_id INT,
    gender VARCHAR(10),
    age INT,
    category VARCHAR(15),
    quantiy INT,
    price_per_unit FLOAT,
    cogs FLOAT,
    total_sale FLOAT
);
```

---

# 📊 Data Preparation

## Verify Imported Records
```sql
SELECT COUNT(*) FROM retail_sales;
```

## Identify Null Values
```sql
SELECT *
FROM retail_sales
WHERE transactions_id IS NULL
OR sale_date IS NULL
OR sale_time IS NULL
OR category IS NULL
OR quantiy IS NULL
OR price_per_unit IS NULL
OR cogs IS NULL
OR total_sale IS NULL;
```

## Remove Incomplete Records
```sql
DELETE FROM retail_sales
WHERE category IS NULL
OR quantiy IS NULL
OR price_per_unit IS NULL
OR cogs IS NULL
OR total_sale IS NULL;
```

---

# 📈 Exploratory Data Analysis (EDA)

## Total Number of Sales
```sql
SELECT COUNT(*) AS "Total Sales"
FROM retail_sales;
```

## Total Active Customers
```sql
SELECT COUNT(DISTINCT customer_id) AS "Total Active Customers"
FROM retail_sales;
```

## Total Product Categories
```sql
SELECT COUNT(DISTINCT category) AS "Total Number of Categories"
FROM retail_sales;
```

## Unique Categories
```sql
SELECT DISTINCT category AS "Unique Product Categories"
FROM retail_sales;
```

---

# 📊 Business Analysis Queries

## 1️⃣ Sales Analysis by Day of the Week
```sql
SELECT 
    DAYNAME(sale_date) AS Day,
    ROUND(AVG(total_sale),2) AS Average_Sale,
    SUM(total_sale) AS Total_Sale,
    CONCAT(ROUND((SUM(total_sale) * 100 / SUM(SUM(total_sale)) OVER()),2),'%') AS Sales_Percentage
FROM retail_sales
GROUP BY DAYNAME(sale_date), DAYOFWEEK(sale_date)
ORDER BY DAYOFWEEK(sale_date);
```

---

## 2️⃣ Sales by Product Category
```sql
SELECT
    category,
    ROUND(AVG(total_sale),2) AS Average_Sale,
    SUM(total_sale) AS Total_Sale,
    CONCAT(ROUND((SUM(total_sale) * 100 / SUM(SUM(total_sale)) OVER()),2),'%') AS Sales_Percentage
FROM retail_sales
GROUP BY category;
```

---

## 3️⃣ Sales Distribution by Gender
```sql
SELECT
    gender,
    ROUND(AVG(total_sale),2) AS Average_Sale,
    SUM(total_sale) AS Total_Sale,
    CONCAT(ROUND((SUM(total_sale) * 100 / SUM(SUM(total_sale)) OVER()),2),'%') AS Sales_Percentage
FROM retail_sales
GROUP BY gender;
```

---

## 4️⃣ Transactions in January 2022
```sql
SELECT *
FROM retail_sales
WHERE sale_date BETWEEN '2022-01-01' AND '2022-01-31';
```

---

## 5️⃣ Average Age of Customers by Category and Gender
```sql
SELECT 
    category,
    gender,
    ROUND(AVG(age)) AS Average_Age
FROM retail_sales
GROUP BY category, gender
ORDER BY category, gender;
```

---

## 6️⃣ Transactions with Price Above Average
```sql
SELECT *
FROM retail_sales
WHERE price_per_unit > (
    SELECT AVG(price_per_unit)
    FROM retail_sales
);
```

---

## 7️⃣ Total Transactions by Gender in Each Category
```sql
SELECT 
    category,
    gender,
    COUNT(*) AS Total_Transactions
FROM retail_sales
GROUP BY category, gender
ORDER BY category, gender;
```

---

## 8️⃣ Top 3 Selling Months Each Year
```sql
SELECT * FROM(
    SELECT 
        YEAR(sale_date) AS Year,
        MONTH(sale_date) AS Month,
        SUM(total_sale) AS Total_Sale_of_the_Month,
        ROW_NUMBER() OVER(
            PARTITION BY YEAR(sale_date)
            ORDER BY SUM(total_sale) DESC
        ) AS Rank_by_sales
    FROM retail_sales
    GROUP BY YEAR(sale_date), MONTH(sale_date)
) AS T
WHERE Rank_by_sales IN (1,2,3);
```

---

## 9️⃣ Top 10 Customers by Total Sales
```sql
SELECT 
    customer_id,
    SUM(total_sale) AS Total_Sales_from_Customer
FROM retail_sales
GROUP BY customer_id
ORDER BY SUM(total_sale) DESC
LIMIT 10;
```

---

## 🔟 Unique Customers per Category
```sql
SELECT 
    category,
    COUNT(DISTINCT customer_id) AS Number_of_Unique_Customers
FROM retail_sales
GROUP BY category;
```

---

## 1️⃣1️⃣ Sales Distribution by Time Shift
```sql
WITH hourly_sales AS (
    SELECT *,
        CASE
            WHEN HOUR(sale_time) < 12 THEN 'Morning'
            WHEN HOUR(sale_time) BETWEEN 12 AND 17 THEN 'Afternoon'
            ELSE 'Evening'
        END AS Shift
    FROM retail_sales
)

SELECT 
    Shift,
    COUNT(*) AS Number_of_Orders
FROM hourly_sales
GROUP BY Shift;
```

---

# 📊 Key Insights
- Identified top-performing product categories.
- Analyzed customer purchasing patterns based on gender and demographics.
- Determined peak sales days and high-performing months.
- Identified top customers contributing most to revenue.
- Analyzed sales distribution across different time shifts.

---

# 🚀 Future Improvements
- Create a Power BI or Tableau dashboard for visualization
- Add indexes for query optimization
- Implement stored procedures and views
- Expand analysis with additional datasets

---

# 👨‍💻 Author

**Tanmoy Patra**

📧 tanmoypatra369@gmail.com  
🔗 LinkedIn: https://www.linkedin.com/in/tanmoy-patra-00b756236  
🐙 GitHub: https://github.com/Tanmoy023
