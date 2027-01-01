{% snapshot snap_loans %}

{{
    config(
        target_database='BANKING_WH',
        target_schema='SNAPSHOTS',
        unique_key='loan_id',
        strategy='check',
        check_cols='all',
        invalidate_hard_deletes=True
    )
}}

SELECT * FROM {{ ref('stg_loans') }}

{% endsnapshot %}