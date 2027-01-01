SELECT
    f.alert_id,
    c.customer_sk,
    a.account_sk,
    f.customer_id,
    f.account_id,
    TO_NUMBER(TO_CHAR(f.alert_date, 'YYYYMMDD')) AS date_key,
    f.alert_date,
    f.amount                                     AS flagged_amount,
    f.alert_type,
    f.alert_status,
    f.branch,
    f.remarks,
    f.flag,
    f._ingested_at
FROM {{ ref('stg_fraud_alerts') }} f
LEFT JOIN {{ ref('dim_customers') }} c
    ON f.customer_id = c.customer_id
    AND c.is_current = TRUE
LEFT JOIN {{ ref('dim_accounts') }} a
    ON f.account_id = a.account_id
    AND a.is_current = TRUE