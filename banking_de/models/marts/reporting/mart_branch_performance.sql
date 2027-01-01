WITH txn_by_branch AS (
    SELECT
        branch,
        COUNT(transaction_id)       AS total_transactions,
        COUNT(DISTINCT customer_id) AS active_customers,
        SUM(amount)                 AS total_txn_volume
    FROM {{ ref('fact_transactions') }}
    GROUP BY branch
),

loans_by_branch AS (
    SELECT
        branch,
        COUNT(loan_id)   AS total_loans,
        SUM(loan_amount) AS total_loan_volume
    FROM {{ ref('fact_loans') }}
    GROUP BY branch
),

fraud_by_branch AS (
    SELECT
        branch,
        COUNT(alert_id)     AS total_fraud_alerts,
        SUM(flagged_amount) AS total_flagged_amount
    FROM {{ ref('fact_fraud_alerts') }}
    GROUP BY branch
)

SELECT
    COALESCE(t.branch, l.branch, f.branch) AS branch,
    COALESCE(t.active_customers, 0)        AS active_customers,
    COALESCE(t.total_transactions, 0)      AS total_transactions,
    COALESCE(t.total_txn_volume, 0)        AS total_txn_volume,
    COALESCE(l.total_loans, 0)             AS total_loans,
    COALESCE(l.total_loan_volume, 0)       AS total_loan_volume,
    COALESCE(f.total_fraud_alerts, 0)      AS total_fraud_alerts,
    COALESCE(f.total_flagged_amount, 0)    AS total_flagged_amount
FROM txn_by_branch t
FULL OUTER JOIN loans_by_branch l ON t.branch = l.branch
FULL OUTER JOIN fraud_by_branch f ON COALESCE(t.branch, l.branch) = f.branch