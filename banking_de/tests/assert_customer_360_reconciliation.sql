WITH fact_total AS (
    SELECT COALESCE(SUM(amount), 0) AS total_amount
    FROM {{ ref('fact_transactions') }}
),
mart_total AS (
    SELECT COALESCE(SUM(total_transaction_amount), 0) AS total_amount
    FROM {{ ref('mart_customer_360') }}
)

SELECT
    f.total_amount AS fact_total_amount,
    m.total_amount AS mart_total_amount,
    ABS(f.total_amount - m.total_amount) AS variance
FROM fact_total f
CROSS JOIN mart_total m
WHERE ABS(f.total_amount - m.total_amount) > 0.01