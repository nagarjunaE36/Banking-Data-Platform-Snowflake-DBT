SELECT
    employee_id,
    customer_id,
    account_id,
    branch,
    employee_status,
    employee_type,
    employee_date,
    remarks,
    flag,
    _ingested_at
FROM {{ ref('stg_employees') }}