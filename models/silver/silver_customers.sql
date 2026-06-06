WITH deduped AS (
    SELECT
        *,
        ROW_NUMBER() OVER (PARTITION BY customer_id ORDER BY _load_timestamp DESC) AS rn
    FROM {{ ref('bronze_customers') }}
    WHERE customer_id IS NOT NULL
)
SELECT
    customer_id,
    first_name,
    last_name,
    first_name || ' ' || last_name                           AS full_name,
    LOWER(TRIM(email))                                       AS email,
    city,
    state,
    country,
    TRY_CAST(birth_date  AS DATE)                            AS birth_date,
    TRY_CAST(signup_date AS DATE)                            AS signup_date,
    DATE_DIFF('year', TRY_CAST(birth_date AS DATE), TODAY()) AS age_years,
    current_timestamp                                        AS _silver_ts
FROM deduped
WHERE rn = 1
