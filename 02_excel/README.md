# 02_excel

[`PromiseKept_Reference.xlsx`](PromiseKept_Reference.xlsx) is the reference workbook. The numbers are live formulas on the `Orders` sheet, apart from the SQL column in `Checks` and the seller list.

| Sheet | What it shows |
| --- | --- |
| Checks | 9 results, Excel against SQL. All 9 match |
| Stages | Days spent at approval, seller and courier (`AVERAGEIFS`) |
| States, Months | Late rate by state and month (`COUNTIFS`) with charts |
| Seller_Pareto | Running share of missed deadlines for 2,951 sellers |
| Root_Cause | 5 Whys with evidence |
| Impact | What-if estimate with one assumption cell |
| Orders | 95,082 delivered orders |

> Status: this is the reference version. My own build, with Power Query and PivotTables, will be added after I complete it.
