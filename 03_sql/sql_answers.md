# SQL Answers

## Q1
### Query
SELECT
    LOWER(TRIM(status)) AS status_clean,
    COUNT(*) AS transaction_count
FROM transactions
GROUP BY LOWER(TRIM(status))
ORDER BY transaction_count DESC;

### Result Summary
status_clean	transaction_count
"captured"	"19"
"failed e05 timeout"	"7"
"chargeback"	"4"


## Q2
### Query
SELECT
    merchants,
    SUM(amount_usd) AS total_captured_gmv
FROM transactions
WHERE LOWER(TRIM(status)) = 'captured'
GROUP BY merchants
ORDER BY total_captured_gmv DESC;

### Result Summary
merchants	total_captured_gmv
"BETA STORES "	"33431"
" ALPHA MART "	"29984.5"
"DELTA TRAVELS"	"10300"
"City Pharma"	"8640"


## Q3
### Query
SELECT
    merchants,
    SUM(amount_usd) AS total_captured_gmv
FROM transactions
WHERE LOWER(TRIM(status)) = 'captured'
GROUP BY merchants
ORDER BY total_captured_gmv DESC
LIMIT 10;

### Result Summary
merchants	total_captured_gmv
"BETA STORES "	"33431"
" ALPHA MART "	"29984.5"
"DELTA TRAVELS"	"10300"
"City Pharma"	"8640"


## Q4
### Query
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

### Result Summary
transaction_date	daily_gmv	successful_txn_count

"01-03-2026"	"26382"	"5"
"02-03-2026"	"11080"	"3"
"03-03-2026"	"16031.5"	"4"
"04-03-2026"	"13920"	"4"
"05-03-2026"	"6136"	"1"
"06-03-2026"	"8806"	"2"


## Q5
### Query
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

### Result Summary
merchants	chargeback_ratio

"Eco Home"	"0.5"
"DELTA TRAVELS"	"0.25"
"BETA STORES "	"0.09090909090909091"
" ALPHA MART "	"0.09090909090909091"


## Q6
### Query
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

### Result Summary
--- no rows


## Q7
### Query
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

### Result Summary
user_id	transaction_date	issue_txn_count
"U008"	"05-03-2026"	"4"


## Q8
### Query
SELECT
    merchants,
    COUNT(*) AS chargeback_count,
    COUNT(DISTINCT user_id) AS unique_users,
    SUM(amount_usd) AS total_chargeback_amount
FROM transactions
WHERE LOWER(TRIM(status)) LIKE '%chargeback%'
GROUP BY merchants
ORDER BY total_chargeback_amount DESC;

### Result Summary
merchants	chargeback_count	unique_users	total_chargeback_amount
"Eco Home"	"1"	"1"	"6649"
" ALPHA MART "	"1"	"1"	"5400"
"DELTA TRAVELS"	"1"	"1"	"2500"
"BETA STORES "	"1"	"1"	"1711"
