
import pandas as pd
from pathlib import Path

BASE_DIR = Path(__file__).resolve().parent.parent
INPUT_FILE = BASE_DIR / "data" / "clean" / "healthcare_enhanced.csv"
OUTPUT_DIR = BASE_DIR / "data" / "model"

OUTPUT_DIR.mkdir(parents=True, exist_ok=True)

df = pd.read_csv(INPUT_FILE)

# Generate admission key
df.insert(0, "Admission_Key", range(1, len(df) + 1))

# Create Date dimension
dates = pd.concat([
    pd.to_datetime(df["Date of Admission"]),
    pd.to_datetime(df["Discharge Date"])
]).drop_duplicates().sort_values()

dim_date = pd.DataFrame({"Date": dates})
dim_date["Date_Key"] = dim_date["Date"].dt.strftime("%Y%m%d").astype(int)
dim_date["Year"] = dim_date["Date"].dt.year
dim_date["Quarter"] = "Q" + dim_date["Date"].dt.quarter.astype(str)
dim_date["Month_Number"] = dim_date["Date"].dt.month
dim_date["Month_Name"] = dim_date["Date"].dt.month_name()
dim_date["Date"] = dim_date["Date"].dt.strftime("%Y-%m-%d")

dim_date = dim_date[
    ["Date_Key", "Date", "Year", "Quarter", "Month_Number", "Month_Name"]
]

# Create categorical dimensions
def create_dimension(column, key_name):
    values = sorted(df[column].dropna().unique())
    dimension = pd.DataFrame({column: values})
    dimension.insert(0, key_name, range(1, len(values) + 1))
    return dimension

dimensions = {
    "condition": ("Medical Condition", "Condition_Key"),
    "insurance": ("Insurance Provider", "Insurance_Key"),
    "medication": ("Medication", "Medication_Key"),
    "admission_type": ("Admission Type", "Admission_Type_Key"),
    "test_result": ("Test Results", "Test_Result_Key")
}

# Create and save dimensions
for filename, (column, key) in dimensions.items():
    dimension = create_dimension(column, key)
    dimension.to_csv(OUTPUT_DIR / f"Dim_{filename}.csv", index=False)

dim_date.to_csv(OUTPUT_DIR / "Dim_Date.csv", index=False)

# Create fact table with foreign keys
fact = df.copy()

for filename, (column, key) in dimensions.items():
    mapping = create_dimension(column, key)
    lookup = dict(zip(mapping[column], mapping[key]))
    fact[key] = fact[column].map(lookup)

date_lookup = dict(zip(
    pd.to_datetime(dim_date["Date"]),
    dim_date["Date_Key"]
))

fact["Admission_Date_Key"] = pd.to_datetime(
    fact["Date of Admission"]
).map(date_lookup)

fact["Discharge_Date_Key"] = pd.to_datetime(
    fact["Discharge Date"]
).map(date_lookup)

fact = fact[[
    "Admission_Key",
    "Admission_Date_Key",
    "Discharge_Date_Key",
    "Condition_Key",
    "Insurance_Key",
    "Medication_Key",
    "Admission_Type_Key",
    "Test_Result_Key",
    "Age",
    "Gender",
    "Blood Type",
    "Billing Amount",
    "Length of Stay",
    "Room Number",
    "Name",
    "Doctor",
    "Hospital"
]]

fact.to_csv(OUTPUT_DIR / "Fact_Admissions.csv", index=False)

print("STAR SCHEMA CREATED SUCCESSFULLY")
print("Fact Admissions:", len(fact))
print("Date Dimension:", len(dim_date))

for file in OUTPUT_DIR.glob("*.csv"):
    print(file.name, "-", len(pd.read_csv(file)), "rows")
