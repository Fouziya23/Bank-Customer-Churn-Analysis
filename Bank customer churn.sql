-- CREATE DATABASE bank_churn;
-- USE bank_churn;
SELECT count(*) FROM customers;
SELECT * FROM CUSTOMERS LIMIT 5;
-- Churn vs Non-Churn
SELECT churn, COUNT(*) AS count,
ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM customers), 2) AS percentage
FROM customers
GROUP BY churn;
-- Churn by Country
SELECT country, COUNT(*) AS total,
SUM(churn) AS churned,
ROUND(SUM(churn) * 100.0 / COUNT(*), 2) AS churn_rate
FROM customers
GROUP BY country
ORDER BY churn_rate DESC;
-- Churn by Gender
SELECT gender, COUNT(*) AS total,
SUM(churn) AS churned,
ROUND(SUM(churn) * 100.0 / COUNT(*), 2) AS churn_rate
FROM customers
GROUP BY gender;

-- Churn by Age Group
SELECT 
CASE 
    WHEN age < 30 THEN 'Under 30'
    WHEN age BETWEEN 30 AND 45 THEN '30-45'
    WHEN age BETWEEN 46 AND 60 THEN '46-60'
    ELSE 'Above 60'
END AS age_group,
COUNT(*) AS total,
SUM(churn) AS churned,
ROUND(SUM(churn) * 100.0 / COUNT(*), 2) AS churn_rate
FROM customers
GROUP BY age_group
ORDER BY churn_rate DESC;

-- Churn by Number of Products
SELECT products_number, COUNT(*) AS total,
SUM(churn) AS churned,
ROUND(SUM(churn) * 100.0 / COUNT(*), 2) AS churn_rate
FROM customers
GROUP BY products_number
ORDER BY churn_rate DESC;

-- Average balance of churned vs non-churned
SELECT churn,
ROUND(AVG(balance), 2) AS avg_balance,
ROUND(AVG(credit_score), 2) AS avg_credit_score,
ROUND(AVG(estimated_salary), 2) AS avg_salary
FROM customers
GROUP BY churn;

-- Active vs Inactive member churn
SELECT active_member, COUNT(*) AS total,
SUM(churn) AS churned,
ROUND(SUM(churn) * 100.0 / COUNT(*), 2) AS churn_rate
FROM customers
GROUP BY active_member;

-- High risk customers (high balance + churned)
SELECT customer_id, age, country, balance, credit_score, churn
FROM customers
WHERE churn = 1 AND balance > 100000
ORDER BY balance DESC
LIMIT 10;

-- Customer risk ranking using RANK()
SELECT customer_id, country, age, balance, credit_score,
RANK() OVER (ORDER BY credit_score ASC) AS risk_rank
FROM customers
WHERE churn = 1
LIMIT 10;