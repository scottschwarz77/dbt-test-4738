SELECT
    current_timestamp       AS _load_timestamp,
    'seeds/products.csv'    AS _source_file,
    product_id,
    product_name,
    category,
    subcategory,
    brand,
    cost_price,
    list_price
FROM {{ ref('products') }}
