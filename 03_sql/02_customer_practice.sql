-- PromiseKept | Step 2: practice on the customers table
-- Q1. Rows and real people
SELECT COUNT(*) AS total_rows,
       COUNT(DISTINCT customer_id) AS order_level_ids,
       COUNT(DISTINCT customer_unique_id) AS real_people
FROM customers;

-- Q2. People who came back
SELECT COUNT(*) AS repeat_people
FROM (SELECT customer_unique_id
      FROM customers
      GROUP BY customer_unique_id
      HAVING COUNT(*) > 1) AS r;

-- Q3. Top states, share and running share
WITH s AS (
  SELECT customer_state, COUNT(*) AS total_rows
  FROM customers
  GROUP BY customer_state
)
SELECT customer_state, total_rows,
       ROUND(100.0 * total_rows / SUM(total_rows) OVER (), 2) AS share_pct,
       ROUND(100.0 * SUM(total_rows) OVER (ORDER BY total_rows DESC, customer_state)
             / SUM(total_rows) OVER (), 2) AS running_pct
FROM s
ORDER BY total_rows DESC
LIMIT 7;

-- Q4. Zip codes that start with 0
-- The CSV stores the prefix without its leading zero (for example 01310 is saved as 1310),
-- so LIKE '0%' finds nothing. Pad the prefix back to 5 characters before checking.
SELECT COUNT(*) AS zip_starts_with_zero
FROM customers
WHERE LPAD(customer_zip_code_prefix, 5, '0') LIKE '0%';
