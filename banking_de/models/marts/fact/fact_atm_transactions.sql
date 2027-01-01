SELECT
    atm.atm_txn_id,
    c.customer_sk,
    a.account_sk,
    atm.customer_id,
    atm.account_id,
    TO_NUMBER(TO_CHAR(atm.atm_txn_date, 'YYYYMMDD')) AS date_key,
    atm.atm_txn_date,
    atm.amount,
    atm.atm_txn_type,
    atm.atm_txn_status,
    atm.branch,
    atm.remarks,
    atm.flag,
    atm._ingested_at
FROM {{ ref('stg_atm_transactions') }} atm
LEFT JOIN {{ ref('dim_customers') }} c
    ON atm.customer_id = c.customer_id
    AND c.is_current = TRUE
LEFT JOIN {{ ref('dim_accounts') }} a
    ON atm.account_id = a.account_id
    AND a.is_current = TRUE