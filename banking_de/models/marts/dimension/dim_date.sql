WITH date_spine AS (
    SELECT
        DATEADD(DAY, SEQ4(), '2020-01-01'::DATE) AS date_day
    FROM TABLE(GENERATOR(ROWCOUNT => 4018))
)

SELECT
    TO_NUMBER(TO_CHAR(date_day, 'YYYYMMDD'))    AS date_key,
    date_day,
    YEAR(date_day)                              AS year,
    QUARTER(date_day)                           AS quarter,
    MONTH(date_day)                             AS month,
    MONTHNAME(date_day)                         AS month_name,
    WEEKOFYEAR(date_day)                        AS week_of_year,
    DAY(date_day)                               AS day_of_month,
    DAYNAME(date_day)                           AS day_name,
    CASE
        WHEN DAYOFWEEK(date_day) IN (0, 6) THEN TRUE
        ELSE FALSE
    END                                         AS is_weekend
FROM date_spine