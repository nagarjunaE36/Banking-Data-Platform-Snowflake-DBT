SELECT
    dbt_scd_id                                              AS customer_sk,
    * EXCLUDE (dbt_scd_id, dbt_updated_at, dbt_valid_from, dbt_valid_to),
    dbt_valid_from                                          AS valid_from,
    dbt_valid_to                                            AS valid_to,
    CASE WHEN dbt_valid_to IS NULL THEN TRUE ELSE FALSE END AS is_current
FROM {{ ref('snap_customers') }}