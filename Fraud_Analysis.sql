use fraud_analyst;
select * from fraud;
# High-Value Transactions
SELECT
*
FROM fraud
WHERE amount > 100000;

# Actual Fraud Transactions
SELECT *
FROM fraud
WHERE isFraud = 1;
# Flagged vs Actual Fraud
SELECT 
    isFlaggedFraud,
    COUNT(*) AS total_transactions
FROM fraud
GROUP BY isFlaggedFraud;

#Fraud by Transaction Type
SELECT
    type,
    COUNT(*) AS fraud_cases,
    SUM(amount) AS fraud_amount
FROM fraud
WHERE isFraud = 1
GROUP BY type
ORDER BY fraud_cases DESC;

# Balance Manipulation Detection (CRITICAL LOGIC)
SELECT *
FROM fraud
WHERE isFraud = 1
AND (oldbalanceOrg - amount <> newbalanceOrig);

# Destination Account Sudden Balance Increase
SELECT *
FROM fraud
WHERE isFraud = 1
AND (newbalanceDest - oldbalanceDest) > amount;

#Top Fraud-Origin Accounts
SELECT
    nameOrig,
    COUNT(*) AS fraud_count,
    SUM(amount) AS total_fraud_amount
FROM fraud
WHERE isFraud = 1
GROUP BY nameOrig
ORDER BY fraud_count DESC;
 
 #Fraud Rate
SELECT 
    ROUND(SUM(isFraud) / COUNT(*) * 100, 2) AS fraud_percentage
FROM fraud;

