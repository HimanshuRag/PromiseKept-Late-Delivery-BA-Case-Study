-- PromiseKept | Step 4: one clean row per delivered order
ANALYZE;                    -- helps PostgreSQL plan a fast query
DROP MATERIALIZED VIEW IF EXISTS vw_orders;
CREATE MATERIALIZED VIEW vw_orders AS
WITH item AS (              -- bring items down to one row per order first
  SELECT order_id,
         COUNT(*)                  AS items,
         COUNT(DISTINCT seller_id) AS sellers,
         MAX(shipping_limit_date)  AS ship_by,
         SUM(price)                AS item_value,
         SUM(freight_value)        AS freight_value
  FROM order_items GROUP BY order_id
),
first_item AS (             -- seller and category of the first item
  SELECT i.order_id, i.seller_id, s.seller_state,
         COALESCE(c.product_category_name_english, p.product_category_name, 'unknown') AS category
  FROM order_items i
  JOIN sellers s ON s.seller_id = i.seller_id
  JOIN products p ON p.product_id = i.product_id
  LEFT JOIN category_names c ON c.product_category_name = p.product_category_name
  WHERE i.order_item_id = 1
),
review AS (
  SELECT order_id, ROUND(AVG(review_score), 1) AS review_score
  FROM order_reviews GROUP BY order_id
)
SELECT o.order_id, cu.customer_unique_id, cu.customer_state,
       f.seller_id, f.seller_state, f.category,
       i.items, i.sellers, i.item_value, i.freight_value, r.review_score,
       o.order_purchase_timestamp::date      AS purchase_date,
       o.order_estimated_delivery_date::date AS promised_date,
       o.order_delivered_customer_date::date AS delivered_date,
       ROUND((EXTRACT(EPOCH FROM o.order_approved_at - o.order_purchase_timestamp) / 86400)::numeric, 2)                    AS approval_days,
       ROUND((EXTRACT(EPOCH FROM o.order_delivered_carrier_date - o.order_approved_at) / 86400)::numeric, 2)                AS seller_days,
       ROUND((EXTRACT(EPOCH FROM o.order_delivered_customer_date - o.order_delivered_carrier_date) / 86400)::numeric, 2)    AS courier_days,
       ROUND((EXTRACT(EPOCH FROM o.order_delivered_customer_date - o.order_purchase_timestamp) / 86400)::numeric, 2)        AS total_days,
       o.order_delivered_customer_date::date - o.order_estimated_delivery_date::date                                       AS days_late,
       CASE WHEN o.order_delivered_customer_date::date > o.order_estimated_delivery_date::date THEN 1 ELSE 0 END           AS is_late,
       CASE WHEN o.order_delivered_carrier_date > i.ship_by THEN 1 ELSE 0 END                                              AS seller_missed_deadline
FROM orders o
JOIN customers cu ON cu.customer_id = o.customer_id
JOIN item i       ON i.order_id = o.order_id
JOIN first_item f ON f.order_id = o.order_id
LEFT JOIN review r ON r.order_id = o.order_id
WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date IS NOT NULL
  AND o.order_delivered_carrier_date IS NOT NULL
  AND o.order_approved_at IS NOT NULL
  AND o.order_delivered_carrier_date >= o.order_approved_at
  AND o.order_delivered_customer_date >= o.order_delivered_carrier_date;
