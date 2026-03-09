-- Retail Sales Analysis
CREATE DATABASE Retail_Sales_Analysis;
USE Retail_Sales_Analysis;

-- Create tables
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

SELECT * FROM retail_sales LIMIT 100;

-- To verify how many records are inserted as compaire the excel
SELECT COUNT(*) FROM retail_sales; 

-- Do EDA for null values
SELECT * FROM retail_sales 
WHERE transactions_id IS NULL
	OR sale_date IS NULL
	OR sale_time IS NULL
    OR category IS NULL
    OR quantiy IS NULL
    OR price_per_unit IS NULL
    OR cogs IS NULL
    OR total_sale IS NULL;

-- Delete those rows where category, quantiy, price_per_unit, cogs, total_sale IS NULL
DELETE FROM retail_sales
WHERE category IS NULL
    OR quantiy IS NULL
    OR price_per_unit IS NULL
    OR cogs IS NULL
    OR total_sale IS NULL;

-- Data exploration

-- 1. How many sales we have
SELECT COUNT(*)  AS `Total Sales` FROM retail_sales;

-- 2. Hom many customeres we have
SELECT COUNT(DISTINCT customer_id) AS `Total active customers` FROM retail_sales;

-- 3. Hom many categories we have
SELECT COUNT(DISTINCT category) AS `Total number of categories` FROM retail_sales;
SELECT DISTINCT category AS `unique product categories` FROM retail_sales;

-- Data analysis with finding business key problems and answers

-- Q1. Sales based on day of the week
SELECT 
	DAYNAME(sale_date) AS `Day`,
	ROUND(AVG(total_sale), 2) AS `Average Sale`,
    SUM(total_sale) AS `Total Sale`,    
    CONCAT((ROUND((SUM(total_sale)  * 100 / SUM(SUM(total_sale)) OVER()), 2)), '%') AS `Sales Percentage`
FROM retail_sales
GROUP BY DAYNAME(sale_date), DAYOFWEEK(sale_date)
ORDER BY DAYOFWEEK(sale_date);

-- Q2. Sales based on product category
SELECT
	category,
    ROUND(AVG(total_sale), 2) AS `Average Sale`,
    SUM(total_sale) AS 	`Total Sale`,
    CONCAT(ROUND((SUM(total_sale) * 100 / SUM(SUM(total_sale)) OVER()), 2), '%')   AS `Sales Percentage`
FROM retail_sales
GROUP BY category;

-- Q3. Sales based on gender
SELECT
	gender,
    ROUND(AVG(total_sale), 2) AS `Average Sale`,
    SUM(total_sale) AS `Total Sale`,
    CONCAT(ROUND((SUM(total_sale) * 100 / SUM(SUM(total_sale)) OVER()), 2), '%') AS `Sales Percentage`
FROM retail_sales
GROUP BY gender;

-- Q4. All sales details which is happen on January 2022
SELECT *
FROM retail_sales
WHERE sale_date BETWEEN '2022-01-01' AND '2022-01-31';

-- Q5. average age of the customer for each categori
SELECT 
	category,
    gender,
    ROUND(AVG(AGE)) AS `Average age`
FROM retail_sales
GROUP BY category, gender
ORDER BY category, gender;

-- Q6. Find all trasactions where customer buy the product which cost is more then average products cost
SELECT *
FROM retail_sales
WHERE price_per_unit > (SELECT AVG(price_per_unit) FROM retail_sales);

-- Q7. find total number of transaction made by each genger in each category.
SELECT 
	category,
    gender,
    COUNT(*) AS `Total number of Transactions`
FROM retail_sales
GROUP BY category, gender
ORDER BY category, gender;

-- Q8. Average sales for each month and find the top 3 selling moth in each year
SELECT * FROM (
	SELECT 
		 YEAR(sale_date) AS Year,
		 MONTH(sale_date) AS Month,
		 SUM(total_sale) As `Total sale of the month`,
		 ROW_NUMBER() OVER(
			PARTITION BY YEAR(sale_date)
			ORDER BY SUM(total_sale) DESC
		 ) AS Rank_by_sales     
	FROM retail_sales
	GROUP BY YEAR(sale_date), MONTH(sale_date)
) AS T
WHERE Rank_by_sales IN (1, 2, 3);

-- Q9. Find top 10 customer based on the highest number of sales
SELECT COUNT(DISTINCT customer_id) FROM retail_sales;
SELECT 
	customer_id,
    SUM(total_sale) AS `Total Sales from the customer`
FROM retail_sales
GROUP BY customer_id
ORDER BY SUM(total_sale) DESC
LIMIT 10;

-- Q10. Find the number of unique customer perchased in each categori
SELECT 
	category,
    COUNT(DISTINCT customer_id) AS `Number of unique customer`
FROM retail_sales
GROUP BY category;

-- Q11. Write a query to create each shift and number of orders (Example Morning <= 12, Afternoon between 12 and 17, Evining > 17)
WITH hourly_sales AS (
	SELECT *,
		CASE
			WHEN HOUR(sale_time) < 12 THEN 'Morning'
			WHEN HOUR(sale_time) BETWEEN 12 AND 17 THEN 'Afternoon'
			ELSE 'Evining'
		END AS Shift
	FROM retail_sales
)
SELECT 
	Shift,
    COUNT(*) AS `Number of ordes`
FROM hourly_sales
GROUP BY Shift; 



