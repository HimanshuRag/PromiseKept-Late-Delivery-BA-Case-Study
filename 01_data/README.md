# 01_data

The raw CSV files are not stored here. Download them from the source:

**[Brazilian E-Commerce Public Dataset by Olist, Kaggle](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)** (licence: CC BY-NC-SA 4.0)

1. Click **Download** at the top of the page and extract the zip into a folder named `data`.
2. Put [`check_files.py`](check_files.py) in that folder and run `python check_files.py` (needs `pip install pandas`).
3. Compare your output with [`file_check.csv`](file_check.csv).

| File | Rows | Used for |
| --- | --- | --- |
| olist_orders_dataset.csv | 99,441 | Every date from purchase to delivery |
| olist_order_items_dataset.csv | 112,650 | Seller, price, handover deadline |
| olist_customers_dataset.csv | 99,441 | Customer state |
| olist_sellers_dataset.csv | 3,095 | Seller state |
| olist_products_dataset.csv | 32,951 | Category |
| product_category_name_translation.csv | 71 | Category in English |
| olist_order_reviews_dataset.csv | 99,224 | Review score |
| olist_order_payments_dataset.csv | 103,886 | Loaded, not used in the findings |
| olist_geolocation_dataset.csv | 1,000,163 | Not used |

The workbook in `02_excel` holds a table derived from this dataset, so the same licence applies to that table.
