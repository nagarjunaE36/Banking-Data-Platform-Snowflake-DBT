SELECT 'fact_transactions' AS source_table, transaction_id AS record_id, transaction_date AS txn_date
FROM {{ ref('fact_transactions') }}
WHERE transaction_date > CURRENT_DATE()

UNION ALL

SELECT 'fact_atm_transactions' AS source_table, atm_txn_id AS record_id, atm_txn_date AS txn_date
FROM {{ ref('fact_atm_transactions') }}
WHERE atm_txn_date > CURRENT_DATE()