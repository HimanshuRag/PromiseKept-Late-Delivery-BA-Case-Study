-- PromiseKept | Step 3: can we trust the data?
-- C1. Row count of every table
SELECT 'customers' AS table_name, COUNT(*) AS total_rows FROM customers
UNION ALL SELECT 'sellers', COUNT(*) FROM sellers
UNION ALL SELECT 'products', COUNT(*) FROM products
UNION ALL SELECT 'category_names', COUNT(*) FROM category_names
UNION ALL SELECT 'orders', COUNT(*) FROM orders
UNION ALL SELECT 'order_items', COUNT(*) FROM order_items
UNION ALL SELECT 'order_payments', COUNT(*) FROM order_payments
UNION ALL SELECT 'order_reviews', COUNT(*) FROM order_reviews;

-- C2. Orders by status
SELECT order_status, COUNT(*) AS total_orders
FROM orders GROUP BY order_status ORDER BY total_orders DESC;

-- C3. Problems in the dates
SELECT
  COUNT(*) FILTER (WHERE order_status = 'delivered' AND order_delivered_customer_date IS NULL) AS delivered_without_date,
  COUNT(*) FILTER (WHERE order_approved_at IS NULL) AS approval_missing,
  COUNT(*) FILTER (WHERE order_delivered_carrier_date < order_approved_at) AS shipped_before_approval,
  COUNT(*) FILTER (WHERE order_delivered_customer_date < order_delivered_carrier_date) AS delivered_before_shipped
FROM orders;

-- C4. Orders with more than one review, and more than one seller
SELECT
  (SELECT COUNT(*) FROM (SELECT order_id FROM order_reviews GROUP BY order_id HAVING COUNT(*) > 1) a) AS orders_with_2_reviews,
  (SELECT COUNT(*) FROM (SELECT order_id FROM order_items GROUP BY order_id HAVING COUNT(DISTINCT seller_id) > 1) b) AS orders_with_2_sellers;
