# Healthcare Data Analysis & Business Intelligence

An end-to-end healthcare analytics project using Python, SQL and Power BI to analyze hospital admissions, billing patterns, medical conditions, insurance providers and patient demographics.

## Project Overview

This project focuses on transforming raw healthcare data into meaningful business insights through data cleaning, validation, analysis, data modelling and interactive dashboard development.

The enhanced analysis uses Python and Pandas for data processing and Power BI for business intelligence reporting.

**Note:** The dataset is synthetic and does not contain real patient records.

## Project Objectives

- Clean and validate healthcare data.
- Identify data quality issues.
- Analyze hospital admission patterns.
- Understand billing distribution across medical conditions.
- Compare admission types and insurance providers.
- Build an interactive Power BI dashboard.
- Present findings through meaningful KPIs and visualizations.

## Dataset Information

- Source: [Kaggle Healthcare Dataset](https://www.kaggle.com/datasets/prasad22/healthcare-dataset)
- Original records: 55,500
- Records after cleaning: 54,860
- Columns: 15
- Data period: 2019–2024

## Data Cleaning & Validation – Python

Developed a Python data processing pipeline using Pandas.

Key activities:

- Identified and removed duplicate records.
- Removed records containing negative billing amounts.
- Standardized patient name capitalization.
- Converted admission and discharge dates into datetime format.
- Calculated Length of Stay.
- Validated age, billing and length-of-stay values.
- Exported the enhanced dataset for further analysis.

**Cleaning results:**

| Metric | Result |
|---|---:|
| Original records | 55,500 |
| Final records | 54,860 |
| Duplicate records removed | 534 |
| Negative billing records | 108 |
| Total records removed | 640 |

## Data Analysis & Business KPIs

Performed exploratory and business-focused analysis using Python.

Key metrics:

- Total Admissions
- Total Billing
- Average Billing
- Average Patient Age
- Average Length of Stay

Analysis areas:

- Admissions by medical condition.
- Average billing by medical condition.
- Admissions by admission type.
- Admissions by insurance provider.
- Test result distribution.
- Monthly admission trends.

## Data Modelling – Star Schema

Created a simplified Star Schema using Python.

**Fact table:**
- Fact_Admissions

**Dimension tables:**
- Dim_Date
- Dim_Condition
- Dim_Insurance
- Dim_Medication
- Dim_Admission_Type
- Dim_Test_Result

Exported the fact and dimension tables as CSV files for analytical modelling.

## Power BI Dashboard

Developed an interactive healthcare analytics dashboard.

### Key Performance Indicators
- Total Admissions
- Total Billing
- Average Billing
- Average Patient Age
- Average Length of Stay

### Visualizations
- Admissions by Medical Condition
- Admissions by Admission Type
- Admissions by Insurance Provider
- Monthly Admissions Trend
- Admissions by Test Results
- Average Billing by Medical Condition

### Interactive Filters
- Admission Date
- Medical Condition
- Admission Type

## Technology Stack

| Technology | Purpose |
|---|---|
| Python | Data processing and analysis |
| Pandas | Data cleaning and transformation |
| SQL | Healthcare data analysis |
| Power BI | Dashboard development |
| DAX | KPI calculations |
| Git & GitHub | Version control |

## Project Structure

```text
Healthcare-Data-Analysis/
│
├── data/
│   ├── raw/
│   ├── clean/
│   ├── analytics/
│   └── model/
│
├── python/
│   ├── healthcare_analysis.py
│   └── create_star_schema.py
│
├── powerbi/
│   ├── Healthcare_Analytics_Dashboard.pbix
│   └── Healthcare_Analysis.pbix
│
├── sql/
│
├── docs/
│
└── README.md
```

## Key Outcomes

- Processed and validated 55,500 healthcare records.
- Produced a clean dataset of 54,860 records.
- Developed reusable Python data cleaning and analysis scripts.
- Generated analytical summary datasets and Star Schema exports.
- Built an interactive Power BI dashboard with five KPIs and multiple visualizations.
- Identified admission and billing patterns across healthcare categories.

## Dataset & Original Project Attribution

The project builds upon the original healthcare dataset and analysis by **Pranav M S Krishnan**.

Original GitHub repository:  
https://github.com/Pranav-MSK/Healthcare-Data-Analysis

Original Kaggle analysis:  
https://www.kaggle.com/code/pranavmskrishnan/healthcare-data-analysis-using-sql

Additional Python processing, analytical outputs, data modelling and Power BI dashboard enhancements are documented in this repository.

---

**Project Focus:** Healthcare Analytics | Data Cleaning | Business Intelligence | Data Visualization