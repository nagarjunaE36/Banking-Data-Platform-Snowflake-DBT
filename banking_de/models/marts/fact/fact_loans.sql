SELECT
    l.loan_id,
    c.customer_sk,
    a.account_sk,
    l.customer_id,
    l.account_id,
    TO_NUMBER(TO_CHAR(l.loan_date, 'YYYYMMDD')) AS date_key,
    l.loan_date,
    l.amount                                    AS loan_amount,
    l.loan_type,
    l.loan_status,
    l.branch,
    l.remarks,
    l.flag,
    l._ingested_at
FROM {{ ref('snap_loans') }} l
LEFT JOIN {{ ref('dim_customers') }} c
    ON l.customer_id = c.customer_id
    AND c.is_current = TRUE
LEFT JOIN {{ ref('dim_accounts') }} a
    ON l.account_id = a.account_id
    AND a.is_current = TRUE
WHERE l.dbt_valid_to IS NULL