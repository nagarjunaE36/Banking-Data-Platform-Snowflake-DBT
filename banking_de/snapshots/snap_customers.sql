{% snapshot snap_customers %}

{{
    config(
        target_database='BANKING_WH',
        target_schema='SNAPSHOTS',
        unique_key='customer_id',
        strategy='check',
        check_cols='all',
        invalidate_hard_deletes=True
    )
}}

SELECT * FROM {{ ref('stg_customers') }}

{% endsnapshot %}