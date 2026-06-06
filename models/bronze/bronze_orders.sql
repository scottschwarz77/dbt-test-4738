SELECT
    current_timestamp       AS _load_timestamp,
    'seeds/orders.csv'      AS _source_file,
    order_id,
    customer_id,
    product_id,
    store_id,
    order_date,
    quantity,
    unit_price,
    discount_pct
FROM {{ ref('orders') }}
