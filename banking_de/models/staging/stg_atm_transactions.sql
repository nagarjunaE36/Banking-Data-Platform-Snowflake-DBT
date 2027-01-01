{{
    config(
        materialized='incremental',
        unique_key='atm_txn_id',
        incremental_strategy='merge',
        database='BANKING_WH',
        schema='SILVER'
    )
}}

SELECT
    TRIM(atm_txn_id)                                              AS atm_txn_id,
    TRIM(customer_id)                                             AS customer_id,
    TRIM(account_id)                                              AS account_id,
    COALESCE(amount, 0.00)                                        AS amount,
    COALESCE(NULLIF(UPPER(TRIM(status)), ''), 'UNKNOWN')          AS atm_txn_status,
    COALESCE(NULLIF(UPPER(TRIM(type)), ''), 'UNKNOWN')            AS atm_txn_type,
    COALESCE(
        TRY_TO_DATE(TRIM(date), 'YYYY-MM-DD'),
        TRY_TO_DATE(TRIM(date), 'DD-MM-YYYY')
    )                                                             AS atm_txn_date,
    TRIM(branch)                                                  AS branch,
    COALESCE(NULLIF(UPPER(TRIM(remarks)), ''), 'PENDING')         AS remarks,
    COALESCE(NULLIF(UPPER(TRIM(flag)), ''), 'UNKNOWN')            AS flag,
    _source_file_name,
    _ingested_at
FROM {{ source('banking_raw', 'raw_atm_transactions') }}

{% if is_incremental() %}
    WHERE _ingested_at > (SELECT COALESCE(MAX(_ingested_at), '1900-01-01'::TIMESTAMP_NTZ) FROM {{ this }})
{% endif %}

QUALIFY ROW_NUMBER() OVER (
    PARTITION BY TRIM(atm_txn_id)
    ORDER BY _ingested_at DESC
) = 1