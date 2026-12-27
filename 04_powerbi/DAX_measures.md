# DAX measures

Load `vw_orders.csv` (exported from SQL) as a table named `Orders`.

## Tables

```dax
Date = ADDCOLUMNS(CALENDAR(DATE(YEAR(MIN(Orders[purchase_date])),1,1), DATE(YEAR(MAX(Orders[purchase_date])),12,31)), "Month", FORMAT([Date], "YYYY-MM"))
Seller = DISTINCT(SELECTCOLUMNS(Orders, "seller_id", Orders[seller_id], "seller_state", Orders[seller_state]))
State = DISTINCT(SELECTCOLUMNS(Orders, "customer_state", Orders[customer_state]))
```

Relationships, one to many: `Date[Date]` to `Orders[purchase_date]`, `Seller[seller_id]` to `Orders[seller_id]`, `State[customer_state]` to `Orders[customer_state]`.

## Columns in Orders

```dax
Route = Orders[seller_state] & " to " & Orders[customer_state]
Result = IF(Orders[is_late] = 1, "Late", "On time")
```

## Measures

| Measure | DAX | Expected value |
| --- | --- | --- |
| Delivered Orders | `COUNTROWS(Orders)` | 95,082 |
| Late Orders | `SUM(Orders[is_late])` | 6,509 |
| Late % | `DIVIDE([Late Orders], [Delivered Orders])` | 6.85% |
| Avg Days Late | `CALCULATE(AVERAGE(Orders[days_late]), Orders[is_late] = 1)` | 10.6 |
| Avg Courier Days | `AVERAGE(Orders[courier_days])` | 27.88 late, 8.00 on time |
| Avg Seller Days | `AVERAGE(Orders[seller_days])` | 5.57 late, 2.65 on time |
| Avg Approval Days | `AVERAGE(Orders[approval_days])` | 0.50 late, 0.40 on time |
| Seller Miss % | `DIVIDE(SUM(Orders[seller_missed_deadline]), [Delivered Orders])` | 9.14% |
| Avg Review | `AVERAGE(Orders[review_score])` | 2.27 late, 4.29 on time |
| Late % Last Month | `CALCULATE([Late %], DATEADD('Date'[Date], -1, MONTH))` | Changes with the month |
