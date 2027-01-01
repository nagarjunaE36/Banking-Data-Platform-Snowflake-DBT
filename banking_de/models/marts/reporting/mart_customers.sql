WITH customers AS (
    SELECT
        customer_sk,
        customer_id
    FROM {{ ref('dim_customers') }}
    WHERE is_current = TRUE
),

account_agg AS (
    SELECT
        customer_id,
        COUNT(DISTINCT account_id) AS total_accounts
    FROM {{ ref('dim_accounts') }}
    WHERE is_current = TRUE
    GROUP BY customer_id
),

txn_agg AS (
    SELECT
        customer_id,
        COUNT(transaction_id) AS total_transactions,
        SUM(amount)           AS total_transaction_amount,
        AVG(amount)           AS avg_transaction_amount,
        MAX(transaction_date) AS last_transaction_date
    FROM {{ ref('fact_transactions') }}
    GROUP BY customer_id
),

atm_agg AS (
    SELECT
        customer_id,
        COUNT(atm_txn_id) AS total_atm_transactions,
        SUM(amount)       AS total_atm_amount
    FROM {{ ref('fact_atm_transactions') }}
    GROUP BY customer_id
),

loan_agg AS (
    SELECT
        customer_id,
        COUNT(loan_id)   AS total_loans,
        SUM(loan_amount) AS total_loan_amount
    FROM {{ ref('fact_loans') }}
    GROUP BY customer_id
),

fraud_agg AS (
    SELECT
        customer_id,
        COUNT(alert_id)     AS total_fraud_alerts,
        SUM(flagged_amount) AS total_flagged_amount
    FROM {{ ref('fact_fraud_alerts') }}
    GROUP BY customer_id
)

SELECT
    c.customer_sk,
    c.customer_id,
    COALESCE(a.total_accounts, 0)           AS total_accounts,
    COALESCE(t.total_transactions, 0)       AS total_transactions,
    COALESCE(t.total_transaction_amount, 0) AS total_transaction_amount,
    COALESCE(t.avg_transaction_amount, 0)   AS avg_transaction_amount,
    t.last_transaction_date,
    COALESCE(atm.total_atm_transactions, 0) AS total_atm_transactions,
    COALESCE(atm.total_atm_amount, 0)       AS total_atm_amount,
    COALESCE(l.total_loans, 0)              AS total_loans,
    COALESCE(l.total_loan_amount, 0)        AS total_loan_amount,
    COALESCE(f.total_fraud_alerts, 0)       AS total_fraud_alerts,
    COALESCE(f.total_flagged_amount, 0)     AS total_flagged_amount
FROM customers c
LEFT JOIN account_agg a ON c.customer_id = a.customer_id
LEFT JOIN txn_agg t     ON c.customer_id = t.customer_id
LEFT JOIN atm_agg atm   ON c.customer_id = atm.customer_id
LEFT JOIN loan_agg l    ON c.customer_id = l.customer_id
LEFT JOIN fraud_agg f   ON c.customer_id = f.customer_id