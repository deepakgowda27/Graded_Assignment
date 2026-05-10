-- Q1
SELECT
    LOWER(TRIM(status)) AS status_clean,
    COUNT(*) AS transaction_count
FROM transactions
GROUP BY LOWER(TRIM(status))
ORDER BY transaction_count DESC;


-- Q2
SELECT
    merchants,
    SUM(amount_usd) AS total_captured_gmv
FROM transactions
WHERE LOWER(TRIM(status)) = 'captured'
GROUP BY merchants
ORDER BY total_captured_gmv DESC;


-- Q3
SELECT
    merchants,
    SUM(amount_usd) AS total_captured_gmv
FROM transactions
WHERE LOWER(TRIM(status)) = 'captured'
GROUP BY merchants
ORDER BY total_captured_gmv DESC
LIMIT 10;


-- Q4
SELECT
    transaction_date,
    SUM(
        CASE
            WHEN LOWER(TRIM(status)) = 'captured'
            THEN amount_usd
            ELSE 0
        END
    ) AS daily_gmv,

    COUNT(
        CASE
            WHEN LOWER(TRIM(status)) = 'captured'
            THEN 1
        END
    ) AS successful_txn_count

FROM transactions
GROUP BY transaction_date
ORDER BY transaction_date;


-- Q5
SELECT
    merchants,
    COUNT(
        CASE
            WHEN LOWER(TRIM(status)) LIKE '%chargeback%'
            THEN 1
        END
    ) * 1.0 / COUNT(*) AS chargeback_ratio

FROM transactions
GROUP BY merchants
HAVING
    COUNT(
        CASE
            WHEN LOWER(TRIM(status)) LIKE '%chargeback%'
            THEN 1
        END
    ) * 1.0 / COUNT(*) > 0.01
ORDER BY chargeback_ratio DESC;


-- Q6
SELECT
    Region,
    AVG(cleaned_risk_score) AS avg_risk_score,
    COUNT(*) AS txn_count
FROM transactions
GROUP BY Region
HAVING
    AVG(cleaned_risk_score) > 50
    AND COUNT(*) > 20
ORDER BY avg_risk_score DESC;

-- Q7
SELECT
    user_id,
    transaction_date,
    COUNT(*) AS issue_txn_count
FROM transactions
WHERE
    LOWER(TRIM(status)) LIKE '%failed%'
    OR LOWER(TRIM(status)) LIKE '%chargeback%'
GROUP BY user_id, transaction_date
HAVING COUNT(*) >= 3
ORDER BY issue_txn_count DESC;

user_id	transaction_date	issue_txn_count
"U008"	"05-03-2026"	"4"


-- Q8
SELECT
    merchants,
    COUNT(*) AS chargeback_count,
    COUNT(DISTINCT user_id) AS unique_users,
    SUM(amount_usd) AS total_chargeback_amount
FROM transactions
WHERE LOWER(TRIM(status)) LIKE '%chargeback%'
GROUP BY merchants
ORDER BY total_chargeback_amount DESC;