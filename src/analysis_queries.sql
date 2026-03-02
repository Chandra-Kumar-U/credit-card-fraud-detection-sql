-- =============================================
-- Credit Card Fraud Detection
-- Script: Analysis Queries
-- Author: Chandra Kumar
-- Date: 02-03-2026
-- =============================================

-- 1. Total transactions vs Fraud transactions
SELECT 
    COUNT(*) AS total_transactions,
    SUM(CASE WHEN class = 1 THEN 1 ELSE 0 END) AS fraud_transactions,
    SUM(CASE WHEN class = 0 THEN 1 ELSE 0 END) AS legitimate_transactions,
    ROUND(SUM(CASE WHEN class = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS fraud_percentage
FROM credit_card_transactions;

-- 2. Fraud vs Legitimate transaction amount comparison
SELECT 
    CASE WHEN class = 1 THEN 'Fraud' ELSE 'Legitimate' END AS transaction_type,
    COUNT(*) AS total_transactions,
    ROUND(AVG(amount)::NUMERIC, 2) AS avg_amount,
    ROUND(MIN(amount)::NUMERIC, 2) AS min_amount,
    ROUND(MAX(amount)::NUMERIC, 2) AS max_amount,
    ROUND(SUM(amount)::NUMERIC, 2) AS total_amount
FROM credit_card_transactions
GROUP BY class
ORDER BY class DESC;

-- 3. Top 10 highest fraud transactions by amount
SELECT 
    time,
    amount,
    class
FROM credit_card_transactions
WHERE class = 1
ORDER BY amount DESC
LIMIT 10;

-- 4. Fraud transactions by time of day
SELECT 
    CASE 
        WHEN (time::INT / 3600) % 24 BETWEEN 0 AND 5 THEN 'Night (12AM-6AM)'
        WHEN (time::INT / 3600) % 24 BETWEEN 6 AND 11 THEN 'Morning (6AM-12PM)'
        WHEN (time::INT / 3600) % 24 BETWEEN 12 AND 17 THEN 'Afternoon (12PM-6PM)'
        ELSE 'Evening (6PM-12AM)'
    END AS time_of_day,
    COUNT(*) AS total_transactions,
    SUM(CASE WHEN class = 1 THEN 1 ELSE 0 END) AS fraud_count,
    ROUND(SUM(CASE WHEN class = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS fraud_percentage
FROM credit_card_transactions
GROUP BY 1
ORDER BY fraud_percentage DESC;

-- 5. High value fraud transactions (amount > 1000)
SELECT 
    COUNT(*) AS high_value_fraud_count,
    ROUND(AVG(amount)::NUMERIC, 2) AS avg_fraud_amount,
    ROUND(MAX(amount)::NUMERIC, 2) AS max_fraud_amount,
    ROUND(SUM(amount)::NUMERIC, 2) AS total_fraud_amount
FROM credit_card_transactions
WHERE class = 1 AND amount > 1000;

-- 6. Rank fraud transactions by amount using window function
SELECT 
    time,
    amount,
    class,
    RANK() OVER (ORDER BY amount DESC) AS amount_rank
FROM credit_card_transactions
WHERE class = 1
ORDER BY amount_rank;
```

