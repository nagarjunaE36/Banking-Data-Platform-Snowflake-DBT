SELECT
    t.transaction_id,
    c.customer_sk,
    a.account_sk,
    t.customer_id,
    t.account_id,
    TO_NUMBER(TO_CHAR(t.transaction_date, 'YYYYMMDD')) AS date_key,
    t.transaction_date,
    t.amount,
    t.transaction_type,
    t.transaction_status,
    t.branch,
    t.remarks,
    t.flag,
    t._ingested_at
FROM {{ ref('stg_transactions') }} t
LEFT JOIN {{ ref('dim_customers') }} c
    ON t.customer_id = c.customer_id
    AND c.is_current = TRUE
LEFT JOIN {{ ref('dim_accounts') }} a
    ON t.account_id = a.account_id
    AND a.is_current = TRUE