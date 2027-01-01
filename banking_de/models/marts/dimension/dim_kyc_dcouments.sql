SELECT
    document_id,
    customer_id,
    account_id,
    document_type,
    document_status,
    document_date,
    branch,
    remarks,
    flag,
    _ingested_at
FROM {{ ref('stg_kyc_documents') }}