-- Covers the full data range 2022-01-01 → 2024-12-31.
-- To extend: update the end date in GENERATE_SERIES below.
SELECT
    CAST(STRFTIME(d.day, '%Y%m%d') AS INTEGER)   AS date_key,
    d.day                                         AS full_date,
    YEAR(d.day)                                   AS year,
    QUARTER(d.day)                                AS quarter,
    'Q' || QUARTER(d.day) || ' ' || YEAR(d.day)  AS quarter_label,
    MONTH(d.day)                                  AS month,
    STRFTIME(d.day, '%B')                         AS month_name,
    STRFTIME(d.day, '%b')                         AS month_short,
    WEEKOFYEAR(d.day)                             AS week_of_year,
    DAYOFMONTH(d.day)                             AS day_of_month,
    ISODOW(d.day)                                 AS day_of_week,
    STRFTIME(d.day, '%A')                         AS day_name,
    STRFTIME(d.day, '%a')                         AS day_short,
    ISODOW(d.day) IN (6, 7)                       AS is_weekend,
    YEAR(d.day)                                   AS fiscal_year,
    QUARTER(d.day)                                AS fiscal_quarter
FROM (
    SELECT UNNEST(
        GENERATE_SERIES(DATE '2022-01-01', DATE '2024-12-31', INTERVAL '1 day')
    ) AS day
) d
