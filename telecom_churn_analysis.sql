-- Telecom Customer Churn Analysis Project

---------------------------------------------------
-- Step 1: Select the database
---------------------------------------------------
USE telecom_project;


---------------------------------------------------
-- Step 2: View dataset
-- Display first 10 rows from the customer churn table
---------------------------------------------------
SELECT * 
FROM customerchurn
LIMIT 10;


---------------------------------------------------
-- Step 3: Count total number of customers
---------------------------------------------------
SELECT COUNT(*) AS total_customers
FROM customerchurn;


---------------------------------------------------
-- Step 4: Calculate churn distribution
-- Count customers who churned vs customers who stayed
---------------------------------------------------
SELECT Churn, COUNT(*) AS total_customers
FROM customerchurn
GROUP BY Churn;


---------------------------------------------------
-- Step 5: Calculate overall churn rate
-- Find total customers, churned customers,
-- and churn percentage
---------------------------------------------------
SELECT 
COUNT(*) AS total_customers,

SUM(CASE 
    WHEN Churn = 'Yes' THEN 1 
    ELSE 0 
END) AS churn_customers,

(SUM(CASE 
    WHEN Churn = 'Yes' THEN 1 
    ELSE 0 
END) * 100.0) / COUNT(*) AS churn_rate

FROM customerchurn;


---------------------------------------------------
-- Step 6: Analyze churn by contract type
-- Identify which contract type has highest churn
---------------------------------------------------
SELECT Contract, COUNT(*) AS churn_count
FROM customerchurn
WHERE Churn = 'Yes'
GROUP BY Contract
ORDER BY churn_count DESC;


---------------------------------------------------
-- Step 7: Payment Method Analysis
-- Identify which payment methods have highest churn
---------------------------------------------------
SELECT `Payment Method`, COUNT(*) AS churn_customers
FROM customerchurn
WHERE Churn = 'Yes'
GROUP BY `Payment Method`
ORDER BY churn_customers DESC;


---------------------------------------------------
-- Step 8: Internet Service Analysis
-- Analyze churn across internet service types
---------------------------------------------------
SELECT `Internet Service`, COUNT(*) AS churn_count
FROM customerchurn
WHERE Churn = 'Yes'
GROUP BY `Internet Service`;


---------------------------------------------------
-- Step 9: Monthly Charges Analysis
-- Compare average monthly charges of churned
-- and non-churned customers
---------------------------------------------------
SELECT 
Churn,
AVG(`Monthly Charges`) AS avg_monthly_charge
FROM customerchurn
GROUP BY Churn;


---------------------------------------------------
-- Step 10: Tenure Analysis
-- Group customers by tenure duration
-- and analyze churn behavior
---------------------------------------------------
SELECT 
CASE
    WHEN tenure < 12 THEN '0-1 Year'
    WHEN tenure BETWEEN 12 AND 24 THEN '1-2 Years'
    ELSE '2+ Years'
END AS tenure_group,

COUNT(*) AS churn_customers

FROM customerchurn
WHERE Churn = 'Yes'
GROUP BY tenure_group;


---------------------------------------------------
-- Step 11: High Risk Customer Identification
-- Identify customers with:
-- Month-to-month contracts
-- High monthly charges
-- High churn risk
---------------------------------------------------
SELECT `Customer ID`, `Monthly Charges`, Contract
FROM customerchurn
WHERE Churn = 'Yes'
AND Contract = 'Month-to-month'
AND `Monthly Charges` > 70;