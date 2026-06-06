WITH enriched AS (
    SELECT
        o.order_id,
        o.order_date,
        o.customer_id,
        o.product_id,
        o.store_id,
        o.quantity,
        o.unit_price,
        o.discount_pct,
        o.gross_amount,
        o.discount_amount,
        o.net_amount,
        p.cost_price,
        ROUND(o.quantity * p.cost_price, 2)                  AS cost_amount,
        ROUND(o.net_amount - (o.quantity * p.cost_price), 2) AS gross_margin
    FROM {{ ref('silver_orders') }}   o
    JOIN {{ ref('silver_products') }} p ON p.product_id = o.product_id
)
SELECT
    ROW_NUMBER() OVER (ORDER BY e.order_id)             AS sales_key,
    e.order_id,
    CAST(STRFTIME(e.order_date, '%Y%m%d') AS INTEGER)   AS date_key,
    dc.customer_key,
    dp.product_key,
    ds.store_key,
    e.quantity,
    e.unit_price,
    e.discount_pct,
    e.gross_amount,
    e.discount_amount,
    e.net_amount,
    e.cost_amount,
    e.gross_margin,
    ROUND(e.gross_margin / NULLIF(e.net_amount, 0), 4)  AS gross_margin_pct,
    current_timestamp                                   AS _gold_ts
FROM enriched e
JOIN {{ ref('dim_customer') }} dc ON dc.customer_id = e.customer_id
JOIN {{ ref('dim_product') }}  dp ON dp.product_id  = e.product_id
JOIN {{ ref('dim_store') }}    ds ON ds.store_id    = e.store_id
