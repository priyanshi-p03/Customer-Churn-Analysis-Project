
CREATE DATABASE Customer_Churn;
USE Customer_churn;

# Renaming Table
SELECT COUNT(*) FROM `telco-customer-churn`; 
RENAME TABLE `telco-customer-churn` TO churn_data;

# Check Dataset
DESCRIBE churn_data;
SELECT * FROM churn_data LIMIT 10;

# Count Total Customers
SELECT COUNT(*) AS Total_Customers FROM churn_data;

# Find Churned Customers
SELECT COUNT(*) AS Churned_Customers FROM churn_data
WHERE Churn='Yes';

# Calculate Churn rate
SELECT ROUND(COUNT(CASE WHEN Churn='Yes' THEN 1 END)*100/COUNT(*),2) AS Churn_Rate
FROM churn_data;

# Gender-wise churn analysis
SELECT gender, COUNT(*) AS Total_Customers,
SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) AS Churned
FROM churn_data
GROUP BY gender;

# Contract-wise churn analysis
SELECT Contract, COUNT(*) AS Customers,
SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) AS Churned
From churn_data
GROUP BY Contract;

# Internet Service-wise churn analysis
SELECT InternetService, COUNT(*) AS Customers,
SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) AS Churned
From churn_data
GROUP BY InternetService;

# Payment Method-wise churn analysis
SELECT PaymentMethod, COUNT(*) AS Customers,
SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) AS Churned
FROM churn_data
GROUP BY PaymentMethod;

# Monthly Charges analsyis
SELECT AVG(MonthlyCharges) AS Avg_Monthly_Charges
FROM churn_data
WHERE Churn='Yes';

# Tenure Analysis
SELECT Churn, AVG(tenure) AS Avg_Tenure
FROM churn_data
GROUP BY Churn;

# Senior Citizen-wise churn analysis
SELECT SeniorCitizen, COUNT(*) AS Customers,
SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) AS Churned
FROM churn_data
GROUP BY SeniorCitizen;






