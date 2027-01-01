{{
    config(
        materialized='incremental',
        unique_key='customer_id',
        incremental_strategy='merge',
        database='BANKING_WH',
        schema='SILVER'
    )
}}


SELECT
    TRIM(customer_id) AS customer_id,
    TRIM(name) AS customer_name,
    COALESCE(NULLIF(UPPER(TRIM(gender)), ''), 'UNKNOWN') AS gender,
    TRY_TO_DATE(dob, 'YYYY-MM-DD') AS dob,
    SPLIT_PART(TRIM(phone), '.', 1) AS phone,
    LOWER(TRIM(email)) AS email,
    INITCAP(TRIM(city)) AS city,
    CASE INITCAP(TRIM(city))
        WHEN 'Hyderabad' THEN 'Telangana'
        WHEN 'Delhi'     THEN 'Delhi'
        WHEN 'Mumbai'    THEN 'Maharashtra'
        WHEN 'Pune'      THEN 'Maharashtra'
        ELSE state
    END AS state,
    UPPER(TRIM(kyc_status)) AS kyc_status,
    TRY_TO_DATE(created_date, 'YYYY-MM-DD') AS created_date,
    _source_file_name,
    _ingested_at
FROM {{ source('banking_raw', 'raw_customers') }}

{% if is_incremental() %}
    WHERE _ingested_at > (SELECT COALESCE(MAX(_ingested_at), '1900-01-01'::TIMESTAMP_NTZ) FROM {{ this }})
{% endif %}

QUALIFY ROW_NUMBER() OVER (
    PARTITION BY TRIM(customer_id)
    ORDER BY _ingested_at DESC
) = 1