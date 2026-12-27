-- PromiseKept | Step 5: the business questions
-- A1. How many orders break the promise?
SELECT COUNT(*) AS delivered_orders, SUM(is_late) AS late_orders,
       ROUND(100.0 * SUM(is_late) / COUNT(*), 2) AS late_pct,
       ROUND(AVG(days_late) FILTER (WHERE is_late = 1), 1) AS avg_days_late
FROM vw_orders;

-- A2. Which step takes longer when an order is late?
SELECT CASE WHEN is_late = 1 THEN 'Late' ELSE 'On time' END AS result,
       COUNT(*) AS total_orders,
       ROUND(AVG(approval_days), 2) AS approval_days,
       ROUND(AVG(seller_days), 2)   AS seller_days,
       ROUND(AVG(courier_days), 2)  AS courier_days,
       ROUND(AVG(total_days), 2)    AS total_days
FROM vw_orders GROUP BY is_late ORDER BY is_late;

-- A3. Does a missed seller deadline raise the late rate?
SELECT CASE WHEN seller_missed_deadline = 1 THEN 'Seller missed deadline' ELSE 'Seller on time' END AS seller_result,
       COUNT(*) AS total_orders, SUM(is_late) AS late_orders,
       ROUND(100.0 * SUM(is_late) / COUNT(*), 2) AS late_pct
FROM vw_orders GROUP BY seller_missed_deadline ORDER BY late_pct DESC;

-- A4. Which customer states suffer most?
SELECT customer_state, COUNT(*) AS total_orders, SUM(is_late) AS late_orders,
       ROUND(100.0 * SUM(is_late) / COUNT(*), 2) AS late_pct,
       RANK() OVER (ORDER BY 1.0 * SUM(is_late) / COUNT(*) DESC) AS late_rank
FROM vw_orders GROUP BY customer_state HAVING COUNT(*) >= 300
ORDER BY late_rank;

-- A5. Do a few sellers cause most of the missed deadlines? (Pareto)
WITH s AS (
  SELECT seller_id, SUM(seller_missed_deadline) AS missed
  FROM vw_orders GROUP BY seller_id
), p AS (
  SELECT seller_id, missed,
         ROW_NUMBER() OVER (ORDER BY missed DESC, seller_id) AS seller_no,
         SUM(missed) OVER (ORDER BY missed DESC, seller_id)  AS running_missed,
         SUM(missed) OVER () AS total_missed,
         COUNT(*) OVER ()    AS total_sellers
  FROM s
)
SELECT MIN(seller_no) AS sellers_for_80_pct, MAX(total_sellers) AS total_sellers,
       ROUND(100.0 * MIN(seller_no) / MAX(total_sellers), 1) AS share_of_sellers_pct
FROM p WHERE running_missed >= 0.8 * total_missed;

-- A6. What does a late order do to the review?
SELECT CASE WHEN is_late = 1 THEN 'Late' ELSE 'On time' END AS result,
       ROUND(AVG(review_score), 2) AS avg_review,
       ROUND(100.0 * COUNT(*) FILTER (WHERE review_score <= 2) / COUNT(review_score), 1) AS bad_review_pct
FROM vw_orders GROUP BY is_late ORDER BY is_late;

-- A7. Late rate month by month
SELECT TO_CHAR(purchase_date, 'YYYY-MM') AS purchase_month,
       COUNT(*) AS total_orders,
       ROUND(100.0 * SUM(is_late) / COUNT(*), 2) AS late_pct
FROM vw_orders GROUP BY 1 HAVING COUNT(*) >= 100 ORDER BY 1;

-- A8. Late orders: whose step was slow?
SELECT CASE WHEN seller_missed_deadline = 1 THEN 'Seller handed over late'
            ELSE 'Seller on time, late after handover' END AS late_group,
       COUNT(*) AS late_orders,
       ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 1) AS share_pct
FROM vw_orders WHERE is_late = 1 GROUP BY seller_missed_deadline ORDER BY late_orders DESC;

-- A9. Same state or different state: does the route matter?
SELECT CASE WHEN seller_state = customer_state THEN 'Same state' ELSE 'Different state' END AS route,
       COUNT(*) AS total_orders,
       ROUND(AVG(courier_days), 2) AS courier_days,
       ROUND(100.0 * SUM(is_late) / COUNT(*), 2) AS late_pct
FROM vw_orders GROUP BY 1 ORDER BY late_pct DESC;

-- A10. Rio de Janeiro against the rest
SELECT CASE WHEN customer_state = 'RJ' THEN 'RJ' ELSE 'Other states' END AS area,
       COUNT(*) AS total_orders, SUM(is_late) AS late_orders,
       ROUND(100.0 * SUM(is_late) / COUNT(*), 2) AS late_pct,
       ROUND(AVG(courier_days), 2) AS courier_days,
       ROUND(AVG(promised_date - purchase_date), 1) AS promised_days
FROM vw_orders GROUP BY 1 ORDER BY 1 DESC;

-- A11. Busy routes with the highest late rate
SELECT seller_state || ' to ' || customer_state AS route,
       COUNT(*) AS total_orders, SUM(is_late) AS late_orders,
       ROUND(100.0 * SUM(is_late) / COUNT(*), 2) AS late_pct,
       ROUND(AVG(courier_days), 2) AS courier_days
FROM vw_orders GROUP BY seller_state, customer_state
HAVING COUNT(*) >= 1000 ORDER BY late_pct DESC LIMIT 5;

-- A12. Input for the impact sheet: late, outside RJ, seller missed the deadline
SELECT COUNT(*) AS late_non_rj_seller_missed
FROM vw_orders
WHERE is_late = 1 AND customer_state <> 'RJ' AND seller_missed_deadline = 1;
