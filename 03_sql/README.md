# 03_sql

PostgreSQL. Run the files in order in pgAdmin.

| File | What it does |
| --- | --- |
| [`01_create_tables.sql`](01_create_tables.sql) | Creates 8 tables with keys. Import the CSV files after this |
| [`02_customer_practice.sql`](02_customer_practice.sql) | Row counts, repeat customers, state share |
| [`03_data_checks.sql`](03_data_checks.sql) | Missing dates, dates in the wrong order, repeated reviews |
| [`04_order_view.sql`](04_order_view.sql) | Builds `vw_orders`: one row per delivered order |
| [`05_analysis.sql`](05_analysis.sql) | 12 business questions |

Results: [`results.md`](results.md)

**Import order:** customers, sellers, category_names, products, orders, order_items, order_payments, order_reviews. Format csv, encoding UTF8, header on.

**Rules**
- Late means the delivery date is after the promised date. Same-day delivery is on time.
- 1,396 of 96,478 delivered orders are left out because a date is missing or out of order. With them, the late rate is 6.77% instead of 6.85%.
- An order can have several items and sellers. Items are grouped to one row per order before joining, so no order is counted twice. Seller state and category come from the first item.

**SQL used:** joins, CTEs, `GROUP BY`, `HAVING`, `CASE`, `FILTER`, window functions (`RANK`, `ROW_NUMBER`, running `SUM`), materialized view.
