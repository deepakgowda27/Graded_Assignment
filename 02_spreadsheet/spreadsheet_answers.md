# Transaction Analysis Report

## Overview
This report provides a summary of the cleaned transaction data.

## Data Preview
The dataset contains 30 transactions. Below are the first 10 rows:

| transaction_id   | transaction_date   | merchant_name   |   raw_amount | currency   | status             | risk_score   |   cleaned_risk_score | Region   | user_id   | payment_method   |   usd_rate |   amount_usd |   High Value Flag |   High Risk Flag |
|:-----------------|:-------------------|:----------------|-------------:|:-----------|:-------------------|:-------------|---------------------:|:---------|:----------|:-----------------|-----------:|-------------:|------------------:|-----------------:|
| T001             | 01-03-2026         | ALPHA MART      |       420000 | INR        | CAPTURED           | score:62     |                   62 | APAC     | U001      | UPI              |     0.0119 |       4998   |                 0 |                0 |
| T002             | 01-03-2026         | ALPHA MART      |       210000 | INR        | CAPTURED           | 55           |                   55 | nan      | U002      | Card             |     0.0119 |       2499   |                 0 |                0 |
| T003             | 01-03-2026         | BETA STORES     |       510000 | INR        | CAPTURED           | 71           |                   71 | APAC     | U003      | NetBanking       |     0.0119 |       6069   |                 1 |                1 |
| T004             | 02-03-2026         | BETA STORES     |       160000 | INR        | FAILED e05 TIMEOUT | 68           |                   68 | APAC     | U004      | Card             |     0.012  |       1920   |                 0 |                0 |
| T005             | 02-03-2026         | ALPHA MART      |       390000 | INR        | CAPTURED           | 58           |                   58 | nan      | U001      | UPI              |     0.012  |       4680   |                 0 |                0 |
| T006             | 02-03-2026         | BETA STORES     |       275000 | INR        | CAPTURED           | score:64     |                   64 | nan      | U005      | Wallet           |     0.012  |       3300   |                 0 |                0 |
| T007             | 02-03-2026         | ALPHA MART      |       450000 | INR        | chargeback         | risk-83      |                   83 | APAC     | U006      | Card             |     0.012  |       5400   |                 1 |                1 |
| T008             | 03-03-2026         | BETA STORES     |       340000 | INR        | CAPTURED           | 59           |                   59 | nan      | U007      | UPI              |     0.0121 |       4114   |                 0 |                0 |
| T009             | 03-03-2026         | ALPHA MART      |       125000 | INR        | CAPTURED           | 46           |                   46 | APAC     | U002      | Wallet           |     0.0121 |       1512.5 |                 0 |                0 |
| T010             | 03-03-2026         | BETA STORES     |       610000 | INR        | CAPTURED           | risk-77      |                   77 | nan      | U003      | Card             |     0.0121 |       7381   |                 0 |                1 |

## Key Statistics

### Status Distribution
| Status | Count |
| :--- | :--- |
| status             |   count |
|:-------------------|--------:|
| CAPTURED           |      19 |
| FAILED e05 TIMEOUT |       7 |
| chargeback         |       3 |
| chargeback         |       1 |

### Merchant Distribution
| Merchant | Count |
| :--- | :--- |
| merchant_name   |   count |
|:----------------|--------:|
| ALPHA MART      |      11 |
| BETA STORES     |      11 |
| DELTA TRAVELS   |       4 |
| City Pharma     |       2 |
| Eco Home        |       2 |

### Payment Method Distribution
| Method | Count |
| :--- | :--- |
| payment_method   |   count |
|:-----------------|--------:|
| Card             |      13 |
| UPI              |       9 |
| Wallet           |       5 |
| NetBanking       |       3 |

## Financial Summary
- **Total Volume (USD):** $116,080.00
- **Average Risk Score:** 58.63
- **High Value Transactions:** 6
- **High Risk Transactions:** 9

## Data Schema
The following columns are included in the dataset:
- `transaction_id`: Unique identifier for each transaction.
- `transaction_date`: Date of the transaction.
- `merchant_name`: Name of the merchant.
- `raw_amount`: Amount in original currency.
- `currency`: Currency of the transaction.
- `status`: Transaction status (CAPTURED, FAILED, etc.).
- `cleaned_risk_score`: Numeric risk score (0-100).
- `Region`: Geographic region.
- `payment_method`: Method used (Card, UPI, NetBanking, Wallet).
- `amount_usd`: Transaction amount converted to USD.
- `High Value Flag`: Boolean flag for high-value transactions.
- `High Risk Flag`: Boolean flag for high-risk transactions.
