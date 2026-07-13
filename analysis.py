"""Clean and validate the manufacturing dataset, then create KPI exports."""
from pathlib import Path
import sqlite3
import pandas as pd

BASE = Path(__file__).resolve().parent
SOURCE = BASE / "manufacturing_production_data.csv"

df = pd.read_csv(SOURCE, parse_dates=["Date"])
df = df.drop_duplicates(subset=["Record_ID"]).copy()
numeric = [c for c in df.columns if c not in {"Record_ID", "Date", "Month", "Plant", "Machine_ID", "Machine_Type", "Shift", "Product", "Status"}]
df[numeric] = df[numeric].apply(pd.to_numeric, errors="coerce")
df = df.dropna(subset=["Date", "Machine_ID", "Total_Units", "Good_Units"])
df = df[(df["Good_Units"] >= 0) & (df["Good_Units"] <= df["Total_Units"])]

summary = df.groupby("Month", as_index=False).agg(
    total_units=("Total_Units", "sum"),
    good_units=("Good_Units", "sum"),
    defective_units=("Defective_Units", "sum"),
    downtime_min=("Downtime_Min", "sum"),
    planned_time_min=("Planned_Time_Min", "sum"),
    total_cost_eur=("Total_Cost_EUR", "sum"),
    average_oee=("OEE", "mean"),
)
summary["defect_rate"] = summary["defective_units"] / summary["total_units"]
summary["downtime_rate"] = summary["downtime_min"] / summary["planned_time_min"]
summary["cost_per_good_unit"] = summary["total_cost_eur"] / summary["good_units"]
summary.to_csv(BASE / "monthly_kpi_summary.csv", index=False)

with sqlite3.connect(BASE / "manufacturing.db") as connection:
    df.to_sql("production", connection, if_exists="replace", index=False)

print(f"Validated {len(df):,} production records")
print(summary.round(3).to_string(index=False))
