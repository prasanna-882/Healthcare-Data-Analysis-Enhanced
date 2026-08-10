# Healthcare Data Analysis Using SQL

## Patient Admissions, Billing, Hospital Activity and Healthcare Trends

---

## 1. Project Overview

Healthcare data analysis is a valuable application of SQL because it combines data quality validation, aggregation, filtering, time-based analysis, and domain-specific business questions.

In this project, I analyze a synthetic healthcare dataset containing patient demographics, medical conditions, hospital admissions, insurance providers, billing amounts, medications, test results, and admission/discharge dates.

The objective is to use SQL to answer key healthcare analytics questions and identify meaningful patterns in:

- Patient demographics
- Medical conditions
- Hospital activity
- Healthcare billing
- Insurance coverage
- Admission types
- Length of stay
- Test results
- Medication usage
- Admission and billing trends over time

The analysis also includes a data-quality and cleaning stage before performing the final analysis.

> **Important:** This dataset is synthetic and does not contain real patient information. The findings should therefore be treated as an analytical/portfolio exercise rather than evidence about real-world healthcare populations.

---

# 2. Business Questions

The analysis focuses on the following questions:

| Area | Business Question |
|---|---|
| Patient Demographics | What is the age and gender distribution? |
| Medical Conditions | Which medical conditions are most common? |
| Hospitals | Which hospitals handle the most admissions? |
| Billing | Which conditions generate the highest average billing? |
| Insurance | Which insurance providers cover the most records? |
| Admissions | What percentage of admissions are Emergency, Urgent and Elective? |
| Length of Stay | Which conditions have the longest average stay? |
| Testing | What proportion of test results are Normal, Abnormal and Inconclusive? |
| Medication | Which medications are most frequently recorded? |
| Trends | How do admissions and billing change over time? |

---

# 3. Dataset

The dataset is a synthetic healthcare dataset created for educational and analytical purposes.

It contains information about:

- Patient name
- Age
- Gender
- Blood type
- Medical condition
- Date of admission
- Doctor
- Hospital
- Insurance provider
- Billing amount
- Room number
- Admission type
- Discharge date
- Medication
- Test results

The raw dataset initially contained **55,500 records**.

After data-quality validation and cleaning, **54,860 records** were retained for analysis.

---

## 4. Analytical Approach

The analysis followed these stages:

1. Load the raw dataset into BigQuery
2. Validate the dataset structure
3. Check record counts and date ranges
4. Inspect numerical and categorical fields
5. Check for NULL values
6. Investigate negative billing values
7. Investigate duplicate records
8. Validate discharge-date logic
9. Create a cleaned analytical table
10. Verify the cleaned data
11. Calculate baseline KPIs
12. Analyze demographics
13. Analyze medical conditions
14. Analyze hospital activity
15. Analyze billing
16. Analyze insurance providers
17. Analyze admission types
18. Analyze length of stay
19. Analyze test results
20. Analyze medications
21. Analyze trends over time
22. Summarize findings and business implications

---

## 5. Data Validation

### 5.1 Load and Count the Raw Records

```sql
SELECT
    COUNT(*) AS total_records
FROM `healthcare`;
```

### Result

**55,500 records**

---

## 5.2 Inspect the Data

```sql
SELECT *
FROM `healthcare`
LIMIT 10;
```

The first rows were inspected to verify that the imported data matched the expected healthcare dataset structure.

---

# 6. Date Validation

```sql
SELECT
    MIN(`Date of Admission`) AS earliest_admission,
    MAX(`Date of Admission`) AS latest_admission,
    MIN(`Discharge Date`) AS earliest_discharge,
    MAX(`Discharge Date`) AS latest_discharge
FROM `healthcare`;
```

### Result

| Metric | Date |
|---|---|
| Earliest admission | 2019-05-08 |
| Latest admission | 2024-05-07 |
| Earliest discharge | 2019-05-09 |
| Latest discharge | 2024-06-06 |

The admission data covers approximately five years.

---

# 7. Numerical Data Validation

```sql
SELECT
    MIN(Age) AS min_age,
    MAX(Age) AS max_age,
    ROUND(AVG(Age), 2) AS avg_age,
    MIN(`Billing Amount`) AS min_billing,
    MAX(`Billing Amount`) AS max_billing,
    ROUND(AVG(`Billing Amount`), 2) AS avg_billing
FROM `healthcare`;
```

### Initial Result

| Metric | Value |
|---|---:|
| Minimum age | 13 |
| Maximum age | 89 |
| Average age | 51.54 |
| Minimum billing | -$2,008.49 |
| Maximum billing | $52,764.28 |
| Average billing | $25,539.32 |

The negative minimum billing immediately indicated a potential data-quality issue that required investigation.

---

# 8. Categorical Data Validation

## Gender

```sql
SELECT DISTINCT
    Gender
FROM `healthcare`
ORDER BY Gender;
```

Expected categories:

- Female
- Male

## Medical Condition

```sql
SELECT DISTINCT
    `Medical Condition`
FROM `healthcare`
ORDER BY `Medical Condition`;
```

Expected categories:

- Arthritis
- Asthma
- Cancer
- Diabetes
- Hypertension
- Obesity

## Admission Type

```sql
SELECT DISTINCT
    `Admission Type`
FROM `healthcare`
ORDER BY `Admission Type`;
```

Expected categories:

- Elective
- Emergency
- Urgent

## Test Results

```sql
SELECT DISTINCT
    `Test Results`
FROM `healthcare`
ORDER BY `Test Results`;
```

Expected categories:

- Abnormal
- Inconclusive
- Normal

---

# 9. NULL Value Validation

```sql
SELECT
    COUNT(*) AS total_rows,
    COUNTIF(Name IS NULL) AS null_name,
    COUNTIF(Age IS NULL) AS null_age,
    COUNTIF(Gender IS NULL) AS null_gender,
    COUNTIF(`Medical Condition` IS NULL) AS null_condition,
    COUNTIF(`Date of Admission` IS NULL) AS null_admission_date,
    COUNTIF(Doctor IS NULL) AS null_doctor,
    COUNTIF(Hospital IS NULL) AS null_hospital,
    COUNTIF(`Insurance Provider` IS NULL) AS null_insurance,
    COUNTIF(`Billing Amount` IS NULL) AS null_billing,
    COUNTIF(`Admission Type` IS NULL) AS null_admission_type,
    COUNTIF(`Discharge Date` IS NULL) AS null_discharge_date,
    COUNTIF(Medication IS NULL) AS null_medication,
    COUNTIF(`Test Results` IS NULL) AS null_test_results
FROM `healthcare`;
```

### Result

No NULL values were detected across the checked fields.

---

# 10. Investigating Negative Billing

The raw dataset contained negative billing amounts.

## Count negative billing records

```sql
SELECT
    COUNT(*) AS negative_billing_records,
    ROUND(MIN(`Billing Amount`), 2) AS minimum_billing,
    ROUND(MAX(`Billing Amount`), 2) AS highest_negative_billing,
    ROUND(AVG(`Billing Amount`), 2) AS avg_negative_billing
FROM `healthcare`
WHERE `Billing Amount` < 0;
```

### Result

| Metric | Value |
|---|---:|
| Negative records | 108 |
| Minimum billing | -$2,008.49 |
| Highest negative value | -$23.87 |
| Average negative billing | -$499.30 |

Negative billing represented approximately **0.19%** of the raw dataset.

```sql
SELECT
    COUNTIF(`Billing Amount` < 0) AS negative_billing_records,
    COUNT(*) AS total_records,
    ROUND(
        COUNTIF(`Billing Amount` < 0) * 100.0 / COUNT(*),
        2
    ) AS percentage_negative
FROM `healthcare`;
```

### Result

**108 negative records / 55,500 total = 0.19%**

Because this project analyzes healthcare billing amounts as positive charges, these records were excluded from the analytical dataset.

---

# 11. Investigating Duplicate Records

Duplicate records were identified by comparing the complete set of columns.

```sql
SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT TO_JSON_STRING(t)) AS unique_records
FROM `healthcare` AS t;
```

### Result

| Metric | Records |
|---|---:|
| Total records | 55,500 |
| Unique records | 54,966 |

Therefore:

```text
55,500 - 54,966 = 534 duplicate rows
```

---

## Duplicate Groups

```sql
SELECT
    COUNT(*) AS duplicate_groups
FROM (
    SELECT
        TO_JSON_STRING(t) AS row_data,
        COUNT(*) AS occurrences
    FROM `healthcare` AS t
    GROUP BY row_data
    HAVING COUNT(*) > 1
);
```

### Result

**534 duplicate groups**

The largest duplicate count was two occurrences, meaning the identified duplicate groups consisted of pairs of identical records.

---

# 12. Checking Overlap Between Duplicates and Negative Billing

Before cleaning, I checked whether negative billing records were also duplicated.

```sql
SELECT
    COUNT(*) AS negative_billing_duplicate_groups
FROM (
    SELECT
        `Name`,
        `Age`,
        `Gender`,
        `Blood Type`,
        `Medical Condition`,
        `Date of Admission`,
        `Doctor`,
        `Hospital`,
        `Insurance Provider`,
        `Billing Amount`,
        `Room Number`,
        `Admission Type`,
        `Discharge Date`,
        `Medication`,
        `Test Results`,
        COUNT(*) AS occurrences
    FROM `healthcare`
    GROUP BY
        `Name`,
        `Age`,
        `Gender`,
        `Blood Type`,
        `Medical Condition`,
        `Date of Admission`,
        `Doctor`,
        `Hospital`,
        `Insurance Provider`,
        `Billing Amount`,
        `Room Number`,
        `Admission Type`,
        `Discharge Date`,
        `Medication`,
        `Test Results`
    HAVING COUNT(*) > 1
)
WHERE `Billing Amount` < 0;
```

### Result

**2 negative-billing duplicate groups**

This overlap is important when explaining the final record count.

---

# 13. Validating Discharge Dates

A discharge date should not occur before the admission date.

```sql
SELECT
    COUNT(*) AS invalid_discharge_dates
FROM `healthcare`
WHERE `Discharge Date` < `Date of Admission`;
```

### Result

**0 invalid discharge dates**

---

# 14. Length of Stay Validation

```sql
SELECT
    MIN(
        DATE_DIFF(
            `Discharge Date`,
            `Date of Admission`,
            DAY
        )
    ) AS min_los,

    MAX(
        DATE_DIFF(
            `Discharge Date`,
            `Date of Admission`,
            DAY
        )
    ) AS max_los,

    ROUND(
        AVG(
            DATE_DIFF(
                `Discharge Date`,
                `Date of Admission`,
                DAY
            )
        ),
        2
    ) AS avg_los

FROM `healthcare`;
```

### Result

| Metric | Days |
|---|---:|
| Minimum LOS | 1 |
| Maximum LOS | 30 |
| Average LOS | 15.51 |

The calculated length of stay is within the expected range.

---

# 15. Creating the Clean Analytical Dataset

The cleaned table removes exact duplicates and excludes negative billing values.

```sql
CREATE OR REPLACE TABLE
`healthcare_cleaned`
AS

SELECT DISTINCT
    `Name`,
    `Age`,
    `Gender`,
    `Blood Type`,
    `Medical Condition`,
    `Date of Admission`,
    `Doctor`,
    `Hospital`,
    `Insurance Provider`,
    `Billing Amount`,
    `Room Number`,
    `Admission Type`,
    `Discharge Date`,
    `Medication`,
    `Test Results`

FROM
`healthcare`

WHERE
`Billing Amount` >= 0;
```

---

# 16. Verifying the Clean Dataset

## Record count

```sql
SELECT
    COUNT(*) AS cleaned_records
FROM `healthcare_cleaned`;
```

### Result

**54,860 records**

---

## Duplicate validation

```sql
SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT TO_JSON_STRING(t)) AS unique_records
FROM `healthcare_cleaned` AS t;
```

### Result

| Total | Unique |
|---:|---:|
| 54,860 | 54,860 |

No exact duplicate records remain.

---

## Negative billing validation

```sql
SELECT
    COUNTIF(`Billing Amount` < 0) AS negative_billing_records,
    MIN(`Billing Amount`) AS minimum_billing
FROM `healthcare_cleaned`;
```

### Result

| Metric | Value |
|---|---:|
| Negative billing records | 0 |
| Minimum valid billing | $9.24 |

---

# 17. Data Quality Summary

| Quality Check | Result |
|---|---:|
| Raw records | 55,500 |
| Exact duplicate rows identified | 534 |
| Negative billing records identified | 108 |
| Additional negative-billing rows removed | 106 |
| Clean records | 54,860 |
| Remaining duplicates | 0 |
| Remaining negative billing | 0 |
| NULL values | 0 |
| Invalid discharge dates | 0 |
| LOS range | 1–30 days |

The final record count is:

```text
55,500
- 534 duplicate rows
- 106 remaining negative-billing rows
= 54,860 clean records
```

The reason only 106 additional rows were removed for negative billing is that two negative-billing records were already part of the duplicate records removed during deduplication.

---

# 18. Baseline Dataset Profile

```sql
SELECT
    COUNT(*) AS total_records,
    ROUND(AVG(Age), 2) AS average_age,
    MIN(Age) AS minimum_age,
    MAX(Age) AS maximum_age,
    ROUND(AVG(`Billing Amount`), 2) AS average_billing,
    ROUND(SUM(`Billing Amount`), 2) AS total_billing,
    MIN(`Date of Admission`) AS earliest_admission,
    MAX(`Date of Admission`) AS latest_admission
FROM `healthcare_cleaned`;
```

### Final Dataset Profile

| KPI | Value |
|---|---:|
| Records analyzed | 54,860 |
| Average age | 51.53 years |
| Age range | 13–89 |
| Average billing | $25,594.63 |
| Total billing | $1.404B |
| Average LOS | 15.51 days |
| LOS range | 1–30 days |
| Admission period | May 8, 2019 – May 7, 2024 |

> **Terminology note:** The dataset does not contain a patient ID. Therefore, the analysis refers to records or admissions rather than claiming that all 54,860 records represent unique patients.

---

# 19. Patient Demographics

## 19.1 Gender Distribution

```sql
SELECT
    Gender,
    COUNT(*) AS records,
    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (),
        2
    ) AS percentage
FROM `healthcare_cleaned`
GROUP BY Gender
ORDER BY records DESC;
```

### Result

| Gender | Records | Percentage |
|---|---:|---:|
| Male | 27,449 | 50.03% |
| Female | 27,411 | 49.97% |

### Finding

The gender distribution is almost perfectly balanced. The difference between the two groups is only 38 records.

This suggests that gender does not create a meaningful imbalance within this synthetic dataset.

---

# 20. Age Distribution

```sql
SELECT
    Age,
    COUNT(*) AS records,
    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (),
        2
    ) AS percentage
FROM `healthcare_cleaned`
GROUP BY Age
ORDER BY Age;
```

For a more useful business view, age groups can be created:

```sql
SELECT
    CASE
        WHEN Age < 18 THEN 'Under 18'
        WHEN Age BETWEEN 18 AND 29 THEN '18–29'
        WHEN Age BETWEEN 30 AND 39 THEN '30–39'
        WHEN Age BETWEEN 40 AND 49 THEN '40–49'
        WHEN Age BETWEEN 50 AND 59 THEN '50–59'
        WHEN Age BETWEEN 60 AND 69 THEN '60–69'
        WHEN Age BETWEEN 70 AND 79 THEN '70–79'
        ELSE '80+'
    END AS age_group,

    COUNT(*) AS records,

    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (),
        2
    ) AS percentage

FROM `healthcare_cleaned`

GROUP BY age_group

ORDER BY
    CASE
        WHEN age_group = 'Under 18' THEN 1
        WHEN age_group = '18–29' THEN 2
        WHEN age_group = '30–39' THEN 3
        WHEN age_group = '40–49' THEN 4
        WHEN age_group = '50–59' THEN 5
        WHEN age_group = '60–69' THEN 6
        WHEN age_group = '70–79' THEN 7
        WHEN age_group = '80+' THEN 8
    END;
```

### Result

| Age Group | Share |
|---|---:|
| Under 18 | 0.21% |
| 18–29 | 17.27% |
| 30–39 | 14.74% |
| 40–49 | 14.63% |
| 50–59 | 15.03% |
| 60–69 | 14.74% |
| 70–79 | 14.56% |
| 80+ | 8.82% |

### Finding

The 18–29 group is the largest age segment at 17.27%.

The 30–79 age groups are remarkably evenly distributed, each accounting for roughly 14.5–15.0% of records.

The unusually even distribution is another indication that the dataset is synthetically generated.

---

# 21. Medical Conditions

## Which conditions are most common?

```sql
SELECT
    `Medical Condition` AS medical_condition,
    COUNT(*) AS records,
    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (),
        2
    ) AS percentage
FROM `healthcare_cleaned`
GROUP BY `Medical Condition`
ORDER BY records DESC;
```

### Result

| Medical Condition | Records | Share |
|---|---:|---:|
| Arthritis | 9,207 | 16.78% |
| Diabetes | 9,197 | 16.76% |
| Hypertension | 9,131 | 16.64% |
| Obesity | 9,127 | 16.64% |
| Cancer | 9,121 | 16.63% |
| Asthma | 9,077 | 16.55% |

### Finding

No medical condition dominates the dataset.

Each condition accounts for approximately 16.5–16.8% of records.

Therefore, admission volume alone does not provide a strong basis for prioritizing one condition over another in this dataset.

---

# 22. Hospital Activity

## Top Hospitals

```sql
SELECT
    Hospital AS hospital,
    COUNT(*) AS admissions
FROM `healthcare_cleaned`
GROUP BY Hospital
ORDER BY admissions DESC
LIMIT 10;
```

The highest-volume hospital had only **44 admissions**.

However, a more important finding emerged from analyzing hospital concentration.

```sql
SELECT
    COUNT(DISTINCT Hospital) AS unique_hospitals,
    COUNT(*) AS total_admissions,
    ROUND(
        COUNT(*) / COUNT(DISTINCT Hospital),
        2
    ) AS avg_admissions_per_hospital
FROM `healthcare_cleaned`;
```

### Result

| Metric | Value |
|---|---:|
| Unique hospitals | 39,815 |
| Total records | 54,860 |
| Average records per hospital | 1.38 |

### Hospital concentration

```sql
SELECT
    CASE
        WHEN admissions = 1 THEN '1 admission'
        WHEN admissions = 2 THEN '2 admissions'
        WHEN admissions BETWEEN 3 AND 5 THEN '3–5 admissions'
        WHEN admissions BETWEEN 6 AND 10 THEN '6–10 admissions'
        ELSE '11+ admissions'
    END AS admission_group,

    COUNT(*) AS hospitals,
    SUM(admissions) AS total_admissions

FROM (
    SELECT
        Hospital,
        COUNT(*) AS admissions
    FROM `healthcare_cleaned`
    GROUP BY Hospital
)

GROUP BY admission_group

ORDER BY
    CASE admission_group
        WHEN '1 admission' THEN 1
        WHEN '2 admissions' THEN 2
        WHEN '3–5 admissions' THEN 3
        WHEN '6–10 admissions' THEN 4
        ELSE 5
    END;
```

### Result

| Hospital Activity | Hospitals | Admissions |
|---|---:|---:|
| 1 admission | 32,026 | 32,026 |
| 2 admissions | 5,463 | 10,926 |
| 3–5 admissions | 1,782 | 6,338 |
| 6–10 admissions | 384 | 2,851 |
| 11+ admissions | 160 | 2,719 |

### Finding

**32,026 of 39,815 hospitals, or approximately 80.4%, have only one recorded admission.**

This indicates extremely fragmented hospital activity.

Therefore, hospital-level comparisons should be treated cautiously. The synthetic generation of hospital names does not resemble a realistic concentrated hospital network.

For visualization, a **Top 10 Hospitals by Admissions** chart can still be included, but it should be presented as "Hospital Activity" rather than a meaningful real-world hospital performance ranking.

---

# 23. Billing Analysis

## Billing by Medical Condition

```sql
SELECT
    `Medical Condition` AS medical_condition,
    COUNT(*) AS records,
    ROUND(AVG(`Billing Amount`), 2) AS average_billing,
    ROUND(SUM(`Billing Amount`), 2) AS total_billing,
    ROUND(MIN(`Billing Amount`), 2) AS minimum_billing,
    ROUND(MAX(`Billing Amount`), 2) AS maximum_billing
FROM `healthcare_cleaned`
GROUP BY `Medical Condition`
ORDER BY average_billing DESC;
```

### Result

| Condition | Records | Average Billing | Total Billing |
|---|---:|---:|---:|
| Obesity | 9,127 | $25,859.22 | $236.02M |
| Diabetes | 9,197 | $25,714.33 | $236.49M |
| Asthma | 9,077 | $25,685.39 | $233.15M |
| Hypertension | 9,131 | $25,559.84 | $233.39M |
| Arthritis | 9,207 | $25,542.90 | $235.17M |
| Cancer | 9,121 | $25,205.92 | $229.90M |

### Finding

Obesity has the highest average billing at **$25,859.22**, while Cancer has the lowest at **$25,205.92**.

The difference is only approximately **$653 per record**, or roughly 2.6% of the Cancer average.

Therefore, medical condition alone does not appear to strongly differentiate billing amounts in this dataset.

### Important distinction

Diabetes produces the highest total billing at approximately **$236.49M**, even though Obesity has the highest average billing.

This demonstrates the difference between:

**Average billing** = average cost per record

and

**Total billing** = record volume × average billing

---

# 24. Insurance Providers

```sql
SELECT
    `Insurance Provider` AS insurance_provider,
    COUNT(*) AS records,
    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (),
        2
    ) AS percentage
FROM `healthcare_cleaned`
GROUP BY `Insurance Provider`
ORDER BY records DESC;
```

### Result

| Insurance Provider | Records | Share |
|---|---:|---:|
| Cigna | 11,115 | 20.26% |
| Medicare | 11,018 | 20.08% |
| UnitedHealthcare | 10,995 | 20.04% |
| Blue Cross | 10,937 | 19.94% |
| Aetna | 10,795 | 19.68% |

### Finding

Insurance coverage is extremely balanced.

Cigna has the largest share at 20.26%, while Aetna has the smallest at 19.68%.

The difference is less than one percentage point, suggesting that no provider dominates the dataset.

---

# 25. Admission Types

```sql
SELECT
    `Admission Type` AS admission_type,
    COUNT(*) AS admissions,
    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (),
        2
    ) AS percentage
FROM `healthcare_cleaned`
GROUP BY `Admission Type`
ORDER BY admissions DESC;
```

### Result

| Admission Type | Admissions | Share |
|---|---:|---:|
| Elective | 18,437 | 33.61% |
| Urgent | 18,353 | 33.45% |
| Emergency | 18,070 | 32.94% |

### Finding

Admission types are almost perfectly balanced.

The difference between the largest and smallest categories is only **0.67 percentage points**.

No admission type dominates the dataset.

---

# 26. Length of Stay

## Which conditions have the longest average stay?

```sql
SELECT
    `Medical Condition` AS medical_condition,
    COUNT(*) AS records,

    ROUND(
        AVG(
            DATE_DIFF(
                `Discharge Date`,
                `Date of Admission`,
                DAY
            )
        ),
        2
    ) AS average_length_of_stay,

    MIN(
        DATE_DIFF(
            `Discharge Date`,
            `Date of Admission`,
            DAY
        )
    ) AS minimum_length_of_stay,

    MAX(
        DATE_DIFF(
            `Discharge Date`,
            `Date of Admission`,
            DAY
        )
    ) AS maximum_length_of_stay

FROM `healthcare_cleaned`

GROUP BY `Medical Condition`

ORDER BY average_length_of_stay DESC;
```

### Result

| Condition | Average LOS |
|---|---:|
| Asthma | 15.68 days |
| Cancer | 15.51 days |
| Arthritis | 15.50 days |
| Obesity | 15.44 days |
| Hypertension | 15.44 days |
| Diabetes | 15.43 days |

### Finding

Asthma has the longest average stay at **15.68 days**, while Diabetes has the shortest at **15.43 days**.

The total difference is only **0.25 days**, approximately six hours.

Therefore, length of stay is remarkably consistent across medical conditions.

There is little evidence that condition is a meaningful differentiator of LOS within this synthetic dataset.

---

# 27. Test Results

```sql
SELECT
    `Test Results` AS test_result,
    COUNT(*) AS records,
    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (),
        2
    ) AS percentage
FROM `healthcare_cleaned`
GROUP BY `Test Results`
ORDER BY records DESC;
```

### Result

| Test Result | Records | Share |
|---|---:|---:|
| Abnormal | 18,399 | 33.54% |
| Normal | 18,302 | 33.36% |
| Inconclusive | 18,159 | 33.10% |

### Finding

The three test-result categories are almost perfectly balanced.

The largest category, Abnormal, is only 0.44 percentage points higher than Inconclusive.

Because this dataset is synthetic, these percentages should **not** be interpreted as real-world clinical prevalence.

---

# 28. Medication Analysis

```sql
SELECT
    Medication AS medication,
    COUNT(*) AS records,
    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (),
        2
    ) AS percentage
FROM `healthcare_cleaned`
GROUP BY Medication
ORDER BY records DESC;
```

### Result

| Medication | Records | Share |
|---|---:|---:|
| Lipitor | 11,018 | 20.08% |
| Ibuprofen | 11,002 | 20.05% |
| Aspirin | 10,963 | 19.98% |
| Paracetamol | 10,945 | 19.95% |
| Penicillin | 10,932 | 19.93% |

### Finding

Medication usage is extremely balanced.

Lipitor has the highest share at 20.08%, while Penicillin has the lowest at 19.93%.

The difference is only **0.15 percentage points**, meaning there is no meaningful medication concentration.

---

# 29. Admissions and Billing Trends

## Annual Trends

```sql
SELECT
    EXTRACT(YEAR FROM `Date of Admission`) AS admission_year,
    COUNT(*) AS admissions,
    ROUND(SUM(`Billing Amount`), 2) AS total_billing,
    ROUND(AVG(`Billing Amount`), 2) AS average_billing
FROM `healthcare_cleaned`
GROUP BY admission_year
ORDER BY admission_year;
```

### Result

| Year | Admissions | Total Billing | Avg. Billing |
|---|---:|---:|---:|
| 2019* | 7,280 | $187.52M | $25,758 |
| 2020 | 11,157 | $283.96M | $25,451 |
| 2021 | 10,795 | $277.19M | $25,677 |
| 2022 | 10,891 | $278.63M | $25,583 |
| 2023 | 10,918 | $279.68M | $25,617 |
| 2024* | 3,819 | $97.15M | $25,439 |

\* 2019 and 2024 are partial years.

### Finding

The complete years are 2020–2023.

Across these years:

- Admissions remained around 10.8K–11.2K
- Total annual billing remained around $277M–$284M
- Average billing remained around $25.5K–$25.7K

There is no strong sustained upward or downward trend in admissions or average billing.

---

# 30. Monthly Trends

```sql
SELECT
    DATE_TRUNC(`Date of Admission`, MONTH) AS admission_month,
    COUNT(*) AS admissions,
    ROUND(SUM(`Billing Amount`), 2) AS total_billing,
    ROUND(AVG(`Billing Amount`), 2) AS average_billing
FROM `healthcare_cleaned`
GROUP BY admission_month
ORDER BY admission_month;
```

### Key observations

- Monthly admissions generally fall between approximately 800 and 1,000 records.
- The highest full month was August 2020 with **1,002 admissions**.
- The lowest complete month was February 2022 with **770 admissions**.
- May 2024 contains only **212 admissions** because the dataset ends on May 7, 2024.
- Average billing generally remains within approximately $24.5K–$26.8K.

### Finding

Monthly admission volume is relatively stable, while average billing fluctuates within a relatively narrow range.

No sustained upward or downward billing trend is evident.

Partial periods should be excluded when making year-over-year or month-over-month comparisons.

---

# 31. Overall Findings

The analysis produced five major portfolio-level findings.

## Finding 1 — Healthcare activity is highly balanced

Medical conditions, insurance providers, admission types, medications and test results are all distributed remarkably evenly.

There is no obvious single category driving patient volume.

---

## Finding 2 — Billing differences between conditions are small

Obesity has the highest average billing at approximately $25.9K, while Cancer has the lowest at approximately $25.2K.

The difference is only around $653 per record.

Therefore, medical condition alone does not appear to be a strong differentiator of billing in this dataset.

---

## Finding 3 — Hospital activity is extremely fragmented

There are 39,815 unique hospital names across 54,860 records.

Approximately **80.4% of hospitals have only one recorded admission**.

This makes hospital-level performance comparisons unreliable for this dataset.

---

## Finding 4 — Length of stay is highly consistent

Average LOS ranges from only 15.43 to 15.68 days across medical conditions.

The difference between the highest and lowest averages is just 0.25 days.

Therefore, condition-level differences in LOS are minimal.

---

## Finding 5 — Admissions and billing are stable over time

Across the complete years 2020–2023, admissions remain around 10.8K–11.2K annually.

Average billing remains around $25.5K–$25.7K.

No sustained long-term increase or decline is evident.

---

# 32. Business Recommendations

Because this is synthetic data and many dimensions are highly balanced, the recommendations should be framed as analytical recommendations rather than real-world healthcare policy.

## 1. Focus on cost drivers beyond medical condition

Medical condition alone produces only small differences in average billing.

A deeper analysis should investigate other variables such as:

- Admission type
- Length of stay
- Hospital
- Insurance provider
- Medication
- Age group

A multivariate analysis could determine whether combinations of factors explain billing variation more effectively.

---

## 2. Avoid using hospital rankings as performance indicators

The hospital dimension is extremely fragmented, with most hospitals appearing only once.

Therefore, hospital-level rankings should not be interpreted as genuine performance rankings.

A more realistic dataset would require standardized hospital identifiers and repeated observations for meaningful benchmarking.

---

## 3. Monitor billing trends rather than assuming growth

Billing remains relatively stable over the analyzed period.

Organizations using a similar analytical framework should monitor:

- Average billing
- Total billing
- Billing per admission
- Billing by admission type
- Billing by condition
- Billing over time

This helps distinguish volume growth from actual changes in cost per admission.

---

## 4. Use interactive segmentation

A dashboard can allow users to filter by:

- Gender
- Age group
- Medical condition
- Admission type
- Insurance provider
- Test result

This allows analysts to investigate whether patterns emerge within specific patient segments even when the overall dataset appears balanced.

---

## 5. Improve the underlying data model for future analysis

A more realistic healthcare analytics dataset should contain:

- Unique patient ID
- Standardized hospital ID
- Physician ID
- Encounter ID
- More realistic condition frequencies
- Actual treatment costs
- Insurance reimbursement
- Patient out-of-pocket cost
- Readmission indicators
- Procedure information

These additions would allow substantially deeper healthcare analytics.

---

# 33. Power BI Dashboard

The SQL analysis was also used to develop an interactive Power BI dashboard.

The dashboard focuses on the following KPIs and visuals:

### KPIs

- Total Admissions
- Total Billing
- Average Billing
- Average Length of Stay

### Visualizations

- Admissions by Type
- Admissions by Medical Condition
- Average Billing by Medical Condition
- Hospital Activity
- Insurance Distribution
- Test Result Distribution
- Monthly Admissions and Billing Trends

### Interactive filters

- Gender
- Age Group
- Medical Condition
- Admission Type
- Insurance Provider

The dashboard is designed to allow users to move from high-level KPIs to detailed segment-level analysis.

---

# 34. Limitations

Several limitations should be considered when interpreting the results.

### Synthetic data

The dataset is explicitly synthetic and was generated for educational purposes.

Therefore, the observed distributions should not be treated as representative of real healthcare populations.

### No unique patient identifier

The dataset does not contain a patient ID.

Therefore, the analysis cannot establish whether multiple records belong to the same individual.

For this reason, this project uses the terms **records** and **admissions** rather than claiming that every record represents a unique patient.

### Highly balanced categorical distributions

Medical conditions, insurance providers, admission types, medications and test results are unusually balanced.

This limits the ability to identify strong real-world differences.

### Fragmented hospital dimension

The dataset contains 39,815 hospital names for 54,860 records, with approximately 80.4% of hospitals appearing only once.

This makes hospital-level performance analysis unreliable.

### Partial years

2019 and 2024 are incomplete years.

Therefore, they should not be compared directly with complete years when analyzing annual trends.

### Partial month

May 2024 is incomplete because the dataset ends on May 7, 2024.

It should therefore not be compared directly with complete months.

---

# 35. Conclusion

This project demonstrates an end-to-end SQL-based healthcare data analysis workflow.

Starting with 55,500 raw records, the dataset was validated and cleaned by identifying duplicate records, investigating negative billing values, checking NULL values, and validating admission/discharge dates.

The final analytical dataset contained **54,860 records**.

The analysis covered patient demographics, medical conditions, hospital activity, billing, insurance, admission types, length of stay, test results, medication usage, and trends over time.

The most important analytical lesson from the project is that **not every dataset contains strong business patterns**.

Several categories were almost perfectly balanced, billing differences between medical conditions were small, hospital activity was highly fragmented, and trends over time were relatively stable.

Rather than forcing conclusions from these small differences, the analysis recognizes these characteristics as findings in themselves.

This demonstrates an important data-analysis skill: identifying when the data supports a meaningful conclusion—and when it does not.

---

# 36. Project Summary

### Data

**55,500 raw records**

↓

### Data Quality

- 534 duplicate rows identified
- 108 negative billing records identified
- 0 NULL values
- 0 invalid discharge dates

↓

### Cleaning

**54,860 final records**

↓

### Analysis

- Patient demographics
- Medical conditions
- Hospital activity
- Billing
- Insurance
- Admissions
- Length of stay
- Test results
- Medication
- Time trends

↓

### Deliverables

- SQL analysis notebook
- Clean analytical dataset
- Power BI dashboard
- Business findings and recommendations

---

## Key Portfolio Takeaways

**54,860** records analyzed

**$1.404B** total billing

**$25,594.63** average billing

**15.51 days** average length of stay

**80.4%** of hospitals have one recorded admission

**No major long-term billing trend**

**Highly balanced categorical distributions**

**Synthetic dataset — findings are for analytical demonstration, not clinical inference**