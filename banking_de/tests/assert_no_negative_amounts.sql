SELECT 'fact_transactions' AS source_table, transaction_id AS record_id, amount
FROM {{ ref('fact_transactions') }}
WHERE amount < 0

UNION ALL

SELECT 'fact_atm_transactions' AS source_table, atm_txn_id AS record_id, amount
FROM {{ ref('fact_atm_transactions') }}
WHERE amount < 0

UNION ALL

SELECT 'fact_loans' AS source_table, loan_id AS record_id, loan_amount AS amount
FROM {{ ref('fact_loans') }}
WHERE loan_amount < 0