# Telecom Customer Churn Analysis (SQL)

## Project Overview

Developed an SQL-based customer churn analysis project to identify factors influencing customer attrition in a telecom company using a dataset containing over **7,000 customer records**.

This project focuses on using SQL for data exploration, churn analysis, customer segmentation, and identifying high-risk customers through various business-driven queries.

---

## Dataset Information

The dataset contains the following fields:

* LoyaltyID
* Customer ID
* Senior Citizen
* Partner
* Dependents
* Tenure
* Phone Service
* Multiple Lines
* Internet Service
* Online Security
* Online Backup
* Device Protection
* Tech Support
* Streaming TV
* Streaming Movies
* Contract
* Paperless Billing
* Payment Method
* Monthly Charges
* Total Charges
* Churn

**Total Records:** 7,043 rows

---

## Project Workflow

### 1. Database Creation

Created a new SQL database for the project.

```sql
CREATE DATABASE telecom_project;
```

---

### 2. Database Selection

```sql
USE telecom_project;
```

---

### 3. Dataset Import

Imported the customer churn CSV dataset into MySQL database using MySQL Workbench.

---

### 4. Data Exploration

* Viewed dataset structure
* Checked total customer records
* Verified successful data import

---

## Analysis Performed

### Churn Distribution Analysis

Identified how many customers churned vs retained customers.

### Churn Rate Analysis

Calculated overall customer churn percentage.

### Contract Type Analysis

Analyzed which contract types had the highest churn rates.

### Payment Method Analysis

Identified payment methods associated with higher churn.

### Internet Service Analysis

Compared churn behavior across internet service categories.

### Monthly Charges Analysis

Compared average monthly charges between churned and retained customers.

### Tenure Analysis

Grouped customers based on tenure duration to analyze churn trends.

### High-Risk Customer Identification

Identified customers with:

* Month-to-month contracts
* High monthly charges
* Higher probability of churn

---

## SQL Techniques Used

* SELECT
* WHERE
* GROUP BY
* ORDER BY
* Aggregate Functions (`COUNT`, `AVG`, `SUM`)
* CASE Statements
* Filtering Conditions
* Customer Segmentation Queries

---

## Key Business Insights

* Month-to-month contract customers showed the highest churn.
* Customers paying via electronic check had higher churn rates.
* Customers with higher monthly charges were more likely to churn.
* New customers had higher churn compared to long-term customers.
* Certain internet service users showed higher churn behavior.

---

## Tools Used

* MySQL
* MySQL Workbench
* SQL Queries
* CSV Dataset

---

## Project Files

* telecom_churn_analysis.sql
* CustomerChurn.csv
* README.md

---

## Conclusion

This project demonstrates my ability to use SQL for data extraction, business analysis, and customer churn problem-solving by converting raw telecom data into actionable business insights.

