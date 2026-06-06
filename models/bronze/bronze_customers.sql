SELECT
    current_timestamp       AS _load_timestamp,
    'seeds/customers.csv'   AS _source_file,
    customer_id,
    first_name,
    last_name,
    email,
    city,
    state,
    country,
    birth_date,
    signup_date
FROM {{ ref('customers') }}
