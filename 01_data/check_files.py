# PromiseKept | checks every CSV before it goes into SQL
import pandas as pd
from pathlib import Path

folder = Path(".")                       # keep this script beside the CSV files
rows = []
for file in sorted(folder.glob("*.csv")):
    if file.name == "file_check.csv":    # skip our own output
        continue
    df = pd.read_csv(file, dtype=str)    # str keeps the first 0 in zip codes
    rows.append({
        "file": file.name,
        "rows": len(df),
        "columns": df.shape[1],
        "empty_cells": int(df.isna().sum().sum()),
        "duplicate_rows": int(df.duplicated().sum()),
    })

report = pd.DataFrame(rows)
print(report.to_string(index=False))
report.to_csv("file_check.csv", index=False)
