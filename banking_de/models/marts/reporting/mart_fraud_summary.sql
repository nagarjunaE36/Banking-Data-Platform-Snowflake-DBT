SELECT
    branch,
    alert_type,
    alert_status,
    COUNT(alert_id)             AS alert_count,
    COUNT(DISTINCT customer_id) AS affected_customers,
    COUNT(DISTINCT account_id)  AS affected_accounts,
    SUM(flagged_amount)         AS total_flagged_amount,
    AVG(flagged_amount)         AS avg_flagged_amount,
    MIN(alert_date)             AS first_alert_date,
    MAX(alert_date)             AS latest_alert_date
FROM {{ ref('fact_fraud_alerts') }}
GROUP BY
    branch,
    alert_type,
    alert_status