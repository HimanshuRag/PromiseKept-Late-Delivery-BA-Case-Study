# Build guide

Five sprints. Check the expected result before moving on.

## Sprint 1: data and planning

1. Download the data and run the check. See [`01_data`](01_data). Expected: orders has 99,441 rows.
2. Create a Scrum project in Jira and add the backlog. See [`06_jira`](06_jira).
3. Load the customers file in Excel with Power Query. Set the zip code to Text. Expected: 99,441 rows, 96,096 people, SP 41,746.

## Sprint 2: SQL

1. Create a database named `promisekept` in pgAdmin and run `01_create_tables.sql`.
2. Import the 8 CSV files in the order given in [`03_sql`](03_sql).
3. Run files `02` to `05`. Expected: `vw_orders` has 95,082 rows, late rate 6.85%.
4. Save the result of `SELECT * FROM vw_orders;` as `vw_orders.csv`.

## Sprint 3: Excel

1. Load `vw_orders.csv` with Power Query.
2. Build the sheets Checks, Seller Pareto, Root Cause and Impact.
3. Compare with the [reference workbook](02_excel). Expected: 347 sellers at 80%, new late rate 5.27%.

## Sprint 4: requirements

1. Draw the as-is and to-be maps in draw.io.
2. Write the BRD and FRD with your own checked numbers. See [`05_ba_docs`](05_ba_docs).

## Sprint 5: dashboard and testing

1. Load `vw_orders.csv` in Power BI and add the tables and measures from [`DAX_measures.md`](04_powerbi/DAX_measures.md).
2. Build the 3 pages. Expected: Late % card shows 6.85%.
3. Run the dashboard UAT cases and record the result.
