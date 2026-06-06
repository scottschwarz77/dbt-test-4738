SELECT
    ROW_NUMBER() OVER (ORDER BY customer_id) AS customer_key,
    customer_id,
    full_name,
    email,
    city,
    state,
    country,
    age_years,
    CASE
        WHEN age_years < 25 THEN '18-24'
        WHEN age_years < 35 THEN '25-34'
        WHEN age_years < 45 THEN '35-44'
        WHEN age_years < 55 THEN '45-54'
        WHEN age_years < 65 THEN '55-64'
        ELSE                    '65+'
    END AS age_band,
    signup_date,
    YEAR(signup_date) AS signup_year
FROM {{ ref('silver_customers') }}
