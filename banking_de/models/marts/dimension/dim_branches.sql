SELECT
    branch_id,
    customer_id,
    account_id,
    branch,
    branch_status,
    branch_type,
    branch_date,
    remarks,
    flag,
    _ingested_at
FROM {{ ref('stg_branches') }}