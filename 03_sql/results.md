# SQL results

Output of the files in this folder, run on PostgreSQL 16 with the full Olist data.

## 02_customer_practice.sql

**Q1. Rows and real people**

| total_rows | order_level_ids | real_people |
|---|---|---|
| 99441 | 99441 | 96096 |

**Q2. People who came back**

| repeat_people |
|---|
| 2997 |

**Q3. Top states, share and running share**

| customer_state | total_rows | share_pct | running_pct |
|---|---|---|---|
| SP | 41746 | 41.98 | 41.98 |
| RJ | 12852 | 12.92 | 54.90 |
| MG | 11635 | 11.70 | 66.61 |
| RS | 5466 | 5.50 | 72.10 |
| PR | 5045 | 5.07 | 77.18 |
| SC | 3637 | 3.66 | 80.83 |
| BA | 3380 | 3.40 | 84.23 |

**Q4. Zip codes that start with 0**

| zip_starts_with_zero |
|---|
| 23995 |

## 03_data_checks.sql

**C1. Row count of every table**

| table_name | total_rows |
|---|---|
| category_names | 71 |
| sellers | 3095 |
| products | 32951 |
| order_payments | 103886 |
| customers | 99441 |
| order_items | 112650 |
| order_reviews | 99224 |
| orders | 99441 |

**C2. Orders by status**

| order_status | total_orders |
|---|---|
| delivered | 96478 |
| shipped | 1107 |
| canceled | 625 |
| unavailable | 609 |
| invoiced | 314 |
| processing | 301 |
| created | 5 |
| approved | 2 |

**C3. Problems in the dates**

| delivered_without_date | approval_missing | shipped_before_approval | delivered_before_shipped |
|---|---|---|---|
| 8 | 160 | 1359 | 23 |

**C4. Orders with more than one review, and more than one seller**

| orders_with_2_reviews | orders_with_2_sellers |
|---|---|
| 547 | 1278 |

## 05_analysis.sql

**A1. How many orders break the promise?**

| delivered_orders | late_orders | late_pct | avg_days_late |
|---|---|---|---|
| 95082 | 6509 | 6.85 | 10.6 |

**A2. Which step takes longer when an order is late?**

| result | total_orders | approval_days | seller_days | courier_days | total_days |
|---|---|---|---|---|---|
| On time | 88573 | 0.40 | 2.65 | 8.00 | 11.05 |
| Late | 6509 | 0.50 | 5.57 | 27.88 | 33.95 |

**A3. Does a missed seller deadline raise the late rate?**

| seller_result | total_orders | late_orders | late_pct |
|---|---|---|---|
| Seller missed deadline | 8688 | 1814 | 20.88 |
| Seller on time | 86394 | 4695 | 5.43 |

**A4. Which customer states suffer most?**

| customer_state | total_orders | late_orders | late_pct | late_rank |
|---|---|---|---|---|
| AL | 393 | 83 | 21.12 | 1 |
| MA | 704 | 125 | 17.76 | 2 |
| SE | 333 | 51 | 15.32 | 3 |
| PI | 469 | 66 | 14.07 | 4 |
| CE | 1259 | 176 | 13.98 | 5 |
| RJ | 12210 | 1492 | 12.22 | 6 |
| BA | 3210 | 391 | 12.18 | 7 |
| PA | 936 | 104 | 11.11 | 8 |
| ES | 1968 | 213 | 10.82 | 9 |
| PB | 509 | 53 | 10.41 | 10 |
| MS | 696 | 68 | 9.77 | 11 |
| PE | 1573 | 153 | 9.73 | 12 |
| RN | 467 | 44 | 9.42 | 13 |
| SC | 3492 | 291 | 8.33 | 14 |
| GO | 1921 | 126 | 6.56 | 15 |
| RS | 5260 | 325 | 6.18 | 16 |
| MT | 871 | 53 | 6.08 | 17 |
| DF | 2041 | 118 | 5.78 | 18 |
| MG | 11186 | 517 | 4.62 | 19 |
| SP | 39902 | 1813 | 4.54 | 20 |
| PR | 4842 | 199 | 4.11 | 21 |

**A5. Do a few sellers cause most of the missed deadlines? (Pareto)**

| sellers_for_80_pct | total_sellers | share_of_sellers_pct |
|---|---|---|
| 347 | 2951 | 11.8 |

**A6. What does a late order do to the review?**

| result | avg_review | bad_review_pct |
|---|---|---|
| On time | 4.29 | 9.2 |
| Late | 2.27 | 62.4 |

**A7. Late rate month by month**

| purchase_month | total_orders | late_pct |
|---|---|---|
| 2016-10 | 261 | 0.77 |
| 2017-01 | 747 | 2.95 |
| 2017-02 | 1638 | 2.99 |
| 2017-03 | 2545 | 4.56 |
| 2017-04 | 2279 | 6.58 |
| 2017-05 | 3530 | 3.00 |
| 2017-06 | 3130 | 3.00 |
| 2017-07 | 3841 | 2.81 |
| 2017-08 | 4190 | 2.91 |
| 2017-09 | 4136 | 4.35 |
| 2017-10 | 4478 | 4.18 |
| 2017-11 | 7287 | 12.41 |
| 2017-12 | 5508 | 7.43 |
| 2018-01 | 7045 | 5.71 |
| 2018-02 | 6543 | 14.15 |
| 2018-03 | 7001 | 18.97 |
| 2018-04 | 6409 | 4.70 |
| 2018-05 | 6681 | 6.57 |
| 2018-06 | 5973 | 1.17 |
| 2018-07 | 5593 | 3.61 |
| 2018-08 | 6265 | 6.24 |

**A8. Late orders: whose step was slow?**

| late_group | late_orders | share_pct |
|---|---|---|
| Seller on time, late after handover | 4695 | 72.1 |
| Seller handed over late | 1814 | 27.9 |

**A9. Same state or different state: does the route matter?**

| route | total_orders | courier_days | late_pct |
|---|---|---|---|
| Different state | 60901 | 11.91 | 8.13 |
| Same state | 34181 | 4.82 | 4.56 |

**A10. Rio de Janeiro against the rest**

| area | total_orders | late_orders | late_pct | courier_days | promised_days |
|---|---|---|---|---|---|
| RJ | 12210 | 1492 | 12.22 | 12.05 | 27.0 |
| Other states | 82872 | 5017 | 6.05 | 8.97 | 24.0 |

**A11. Busy routes with the highest late rate**

| route | total_orders | late_orders | late_pct | courier_days |
|---|---|---|---|---|
| SP to RJ | 8064 | 1149 | 14.25 | 12.94 |
| SP to BA | 2279 | 293 | 12.86 | 16.52 |
| SP to ES | 1445 | 179 | 12.39 | 12.47 |
| SP to PE | 1117 | 111 | 9.94 | 15.68 |
| SP to SC | 2291 | 222 | 9.69 | 12.57 |

**A12. Input for the impact sheet: late, outside RJ, seller missed the deadline**

| late_non_rj_seller_missed |
|---|
| 1486 |
