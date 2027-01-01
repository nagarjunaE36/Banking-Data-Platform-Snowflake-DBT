SELECT
    card_id,
    customer_id,
    account_id,
    amount          AS card_limit_amount,
    card_status,
    card_type,
    card_date,
    branch,
    remarks,
    flag,
    _ingested_at
FROM {{ ref('stg_credit_cards') }}