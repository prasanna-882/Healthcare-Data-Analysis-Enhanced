
import pandas as pd
from pathlib import Path

# File paths
BASE_DIR = Path(__file__).resolve().parent.parent
RAW_FILE = BASE_DIR / "data" / "raw" / "healthcare.csv"
OUTPUT_FILE = BASE_DIR / "data" / "clean" / "healthcare_enhanced.csv"

# Load raw data
df = pd.read_csv(RAW_FILE)

raw_count = len(df)

# Remove exact duplicates
df = df.drop_duplicates()

# Remove negative billing records
df = df[df["Billing Amount"] >= 0].copy()

# Standardize patient names
df["Name"] = df["Name"].str.title()

# Convert date columns
df["Date of Admission"] = pd.to_datetime(
    df["Date of Admission"], errors="coerce"
)
df["Discharge Date"] = pd.to_datetime(
    df["Discharge Date"], errors="coerce"
)

# Calculate length of stay
df["Length of Stay"] = (
    df["Discharge Date"] - df["Date of Admission"]
).dt.days

# Data quality checks
assert df["Name"].notna().all()
assert df["Age"].between(0, 100).all()
assert df["Billing Amount"].ge(0).all()
assert df["Length of Stay"].ge(1).all()
assert not df.duplicated().any()

# Save enhanced dataset
OUTPUT_FILE.parent.mkdir(parents=True, exist_ok=True)
df.to_csv(OUTPUT_FILE, index=False)

# Summary
print("PYTHON DATA CLEANING COMPLETED")
print("--------------------------------")
print("Original records:", raw_count)
print("Final records:", len(df))
print("Records removed:", raw_count - len(df))
print("Duplicates:", df.duplicated().sum())
print("Negative billing:", (df["Billing Amount"] < 0).sum())
print("Average length of stay:", round(df["Length of Stay"].mean(), 2))
print("Output saved to:", OUTPUT_FILE)



# --------------------------------
# HEALTHCARE BUSINESS KPI ANALYSIS
# --------------------------------

print("\nHEALTHCARE BUSINESS ANALYSIS")
print("--------------------------------")

# Overall KPIs
print("Total Admissions:", len(df))
print("Total Billing:", round(df["Billing Amount"].sum(), 2))
print("Average Billing:", round(df["Billing Amount"].mean(), 2))
print("Average Patient Age:", round(df["Age"].mean(), 2))
print("Average Length of Stay:", round(df["Length of Stay"].mean(), 2))

# Admissions by medical condition
print("\nAdmissions by Medical Condition:")
print(df["Medical Condition"].value_counts().to_string())

# Billing by medical condition
print("\nAverage Billing by Condition:")
print(
    df.groupby("Medical Condition")["Billing Amount"]
    .mean()
    .round(2)
    .sort_values(ascending=False)
)

# Admission type analysis
print("\nAdmissions by Type:")
print(df["Admission Type"].value_counts().to_string())

# Insurance analysis
print("\nAdmissions by Insurance Provider:")
print(df["Insurance Provider"].value_counts().to_string())

# Test result distribution
print("\nTest Result Distribution:")
print(df["Test Results"].value_counts().to_string())

# Monthly admission trends
df["Admission Month"] = pd.to_datetime(
    df["Date of Admission"]
).dt.to_period("M")

monthly_admissions = df.groupby("Admission Month").size()

print("\nMonthly Admissions (First 12 Months):")
print(monthly_admissions.head(12).to_string())



# --------------------------------
# EXPORT KPI SUMMARIES FOR POWER BI
# --------------------------------

OUTPUT_DIR = BASE_DIR / "data" / "analytics"
OUTPUT_DIR.mkdir(parents=True, exist_ok=True)

# Condition summary
condition_summary = df.groupby("Medical Condition").agg(
    Admissions=("Name", "count"),
    Average_Billing=("Billing Amount", "mean"),
    Total_Billing=("Billing Amount", "sum"),
    Average_LOS=("Length of Stay", "mean")
).round(2)

condition_summary.to_csv(
    OUTPUT_DIR / "condition_summary.csv"
)

# Admission type summary
admission_summary = df.groupby("Admission Type").agg(
    Admissions=("Name", "count"),
    Average_Billing=("Billing Amount", "mean")
).round(2)

admission_summary.to_csv(
    OUTPUT_DIR / "admission_summary.csv"
)

# Insurance summary
insurance_summary = df.groupby("Insurance Provider").agg(
    Admissions=("Name", "count"),
    Total_Billing=("Billing Amount", "sum")
).round(2)

insurance_summary.to_csv(
    OUTPUT_DIR / "insurance_summary.csv"
)

# Monthly trend
monthly_summary = df.groupby("Admission Month").agg(
    Admissions=("Name", "count"),
    Total_Billing=("Billing Amount", "sum")
).round(2)

monthly_summary.to_csv(
    OUTPUT_DIR / "monthly_summary.csv"
)

print("\nPOWER BI EXPORT COMPLETED")
print("Files saved in:", OUTPUT_DIR)
