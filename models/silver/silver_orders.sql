WITH deduped AS (
    SELECT
        *,
        ROW_NUMBER() OVER (PARTITION BY order_id ORDER BY _load_timestamp DESC) AS rn
    FROM {{ ref('bronze_orders') }}
    WHERE order_id     IS NOT NULL
      AND customer_id  IS NOT NULL
      AND product_id   IS NOT NULL
      AND store_id     IS NOT NULL
      AND quantity     ~ '^[0-9]+$'
      AND unit_price   ~ '^[0-9]+\.?[0-9]*$'
      AND discount_pct ~ '^[0-9]+\.?[0-9]*$'
),
typed AS (
    SELECT
        order_id,
        customer_id,
        product_id,
        store_id,
        TRY_CAST(order_date  AS DATE)          AS order_date,
        CAST(quantity        AS INTEGER)        AS quantity,
        CAST(unit_price      AS DECIMAL(10,2))  AS unit_price,
        CAST(discount_pct    AS DECIMAL(5,4))   AS discount_pct
    FROM deduped
    WHERE rn = 1
)
SELECT
    order_id,
    customer_id,
    product_id,
    store_id,
    order_date,
    quantity,
    unit_price,
    discount_pct,
    ROUND(quantity * unit_price, 2)                          AS gross_amount,
    ROUND(quantity * unit_price * discount_pct, 2)           AS discount_amount,
    ROUND(quantity * unit_price * (1 - discount_pct), 2)     AS net_amount,
    current_timestamp                                        AS _silver_ts
FROM typed
-- Referential integrity: only keep orders whose FK values exist in silver dims.
WHERE order_date IS NOT NULL
  AND customer_id IN (SELECT customer_id FROM {{ ref('silver_customers') }})
  AND product_id  IN (SELECT product_id  FROM {{ ref('silver_products') }})
  AND store_id    IN (SELECT store_id    FROM {{ ref('silver_stores') }})
