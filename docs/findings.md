# Healthcare Analysis — Findings

## 1. Dataset Overview

After data cleaning:

- **Total records:** 54,860
- **Average patient age:** 51.53 years
- **Age range:** 13–89 years
- **Total billing:** $1.404B
- **Average billing:** $25,594.63
- **Admission period:** May 2019 – May 2024

---

## 2. Data Quality Findings

The original dataset contained **55,500 records**.

During validation:

- **108 records** had negative billing amounts, representing **0.19%** of records.
- **534 duplicate record groups** were identified.
- Each duplicate group occurred twice.
- No NULL values were found in the analyzed columns.
- No invalid discharge dates were found.
- Length of stay ranged from **1 to 30 days**.

After removing negative billing records and exact duplicates:

> **54,860 unique records remained.**

---

## 3. Patient Demographics

### Gender

| Gender | Records | Percentage |
|---|---:|---:|
| Male | 27,449 | 50.03% |
| Female | 27,411 | 49.97% |

The dataset has an almost equal male/female distribution.

### Age

The average patient age is **51.53 years**.

The largest age groups are:

| Age Group | Records | Percentage |
|---|---:|---:|
| 18–29 | 9,473 | 17.27% |
| 50–59 | 8,247 | 15.03% |
| 30–39 | 8,088 | 14.74% |
| 60–69 | 8,085 | 14.74% |
| 40–49 | 8,028 | 14.63% |
| 70–79 | 7,985 | 14.56% |
| 80+ | 4,838 | 8.82% |
| Under 18 | 116 | 0.21% |

The patient population is concentrated among adults, with very few records for patients under 18.

---

## 4. Medical Conditions

The six medical conditions are distributed almost evenly.

| Condition | Records | Percentage |
|---|---:|---:|
| Arthritis | 9,207 | 16.78% |
| Diabetes | 9,197 | 16.76% |
| Hypertension | 9,131 | 16.64% |
| Obesity | 9,127 | 16.64% |
| Cancer | 9,121 | 16.63% |
| Asthma | 9,077 | 16.55% |

**Arthritis** has the highest number of records, while **Asthma** has the lowest.

The differences are small, so no single condition dominates the dataset.

---

## 5. Hospital Activity

The cleaned dataset contains:

- **39,815 unique hospitals**
- **54,860 total admissions**
- **1.38 average admissions per hospital**

Hospital activity is highly fragmented.

Most hospitals have very few records:

| Hospital Admission Group | Hospitals |
|---|---:|
| 1 admission | 32,026 |
| 2 admissions | 5,463 |
| 3–5 admissions | 1,782 |
| 6–10 admissions | 384 |
| 11+ admissions | 160 |

This means most hospitals appear only once or a small number of times in the dataset.

The hospital names with the highest recorded admissions include **LLC Smith (44)**, **Ltd Smith (39)**, and **Johnson PLC / Smith Ltd (37 each)**.

---

## 6. Billing

### Overall Billing

- **Total billing:** $1,404,121,601.31
- **Average billing:** $25,594.63
- **Minimum billing:** $9.24
- **Maximum billing:** $52,764.28

### Billing by Medical Condition

| Condition | Average Billing |
|---|---:|
| Obesity | $25,859.22 |
| Diabetes | $25,714.33 |
| Asthma | $25,685.39 |
| Hypertension | $25,559.84 |
| Arthritis | $25,542.90 |
| Cancer | $25,205.92 |

**Obesity** has the highest average billing, while **Cancer** has the lowest.

The difference between the highest and lowest average billing is relatively small, indicating similar billing levels across conditions.

---

## 7. Insurance

| Insurance Provider | Records | Percentage |
|---|---:|---:|
| Cigna | 11,115 | 20.26% |
| Medicare | 11,018 | 20.08% |
| UnitedHealthcare | 10,995 | 20.04% |
| Blue Cross | 10,937 | 19.94% |
| Aetna | 10,795 | 19.68% |

Insurance coverage is highly balanced.

**Cigna** has the largest share at 20.26%, while **Aetna** has the smallest at 19.68%.

---

## 8. Admission Types

| Admission Type | Admissions | Percentage |
|---|---:|---:|
| Elective | 18,437 | 33.61% |
| Urgent | 18,353 | 33.45% |
| Emergency | 18,070 | 32.94% |

Admission types are almost evenly distributed, with each category accounting for roughly one-third of admissions.

---

## 9. Length of Stay

Overall:

- **Minimum:** 1 day
- **Maximum:** 30 days
- **Average:** 15.51 days

### Average Stay by Condition

| Condition | Average Stay |
|---|---:|
| Asthma | 15.68 days |
| Cancer | 15.51 days |
| Arthritis | 15.50 days |
| Obesity | 15.44 days |
| Hypertension | 15.44 days |
| Diabetes | 15.43 days |

**Asthma** has the longest average stay at 15.68 days.

However, differences between conditions are small.

---

## 10. Test Results

| Test Result | Records | Percentage |
|---|---:|---:|
| Abnormal | 18,399 | 33.54% |
| Normal | 18,302 | 33.36% |
| Inconclusive | 18,159 | 33.10% |

The three test-result categories are almost evenly distributed.

---

## 11. Medication

| Medication | Records | Percentage |
|---|---:|---:|
| Lipitor | 11,018 | 20.08% |
| Ibuprofen | 11,002 | 20.05% |
| Aspirin | 10,963 | 19.98% |
| Paracetamol | 10,945 | 19.95% |
| Penicillin | 10,932 | 19.93% |

Medication usage is also highly balanced.

**Lipitor** is the most frequently recorded medication, while **Penicillin** is the least frequent.

---

## 12. Admission Trends

### Admissions by Year

| Year | Admissions | Total Billing | Average Billing |
|---|---:|---:|---:|
| 2019 | 7,280 | $187.52M | $25,758.02 |
| 2020 | 11,157 | $283.96M | $25,451.25 |
| 2021 | 10,795 | $277.19M | $25,677.31 |
| 2022 | 10,891 | $278.63M | $25,583.10 |
| 2023 | 10,918 | $279.68M | $25,616.50 |
| 2024 | 3,819 | $97.15M | $25,438.72 |

The lower totals in **2019 and 2024** reflect that the dataset only covers part of those years.

From 2020–2023, annual admissions remain relatively stable at around **10.8K–11.2K admissions**.

Average billing also remains relatively stable, generally between **$25.4K and $25.7K**.

### Monthly Trends

Monthly admissions fluctuate throughout the period, generally remaining within the range of approximately **770–1,002 admissions** for full months.

The highest monthly admission count recorded was:

> **1,002 admissions in August 2020.**

The lowest full-month count was:

> **770 admissions in February 2022.**

May 2024 contains only **212 admissions**, reflecting the partial-year coverage.

---

# Key Takeaways

1. **Patient demographics are balanced**, particularly by gender.
2. **Medical conditions are evenly distributed**, with no dominant condition.
3. **Hospital activity is highly fragmented**, with most hospitals appearing only once.
4. **Billing is relatively consistent across medical conditions.**
5. **Insurance providers have an almost equal share of patients.**
6. **Emergency, Urgent, and Elective admissions are evenly distributed.**
7. **Average length of stay is approximately 15.5 days**, with little variation between conditions.
8. **Test results and medication frequencies are also highly balanced.**
9. **Admissions remained relatively stable from 2020–2023.**
10. **Average billing remained stable over time**, despite changes in admission volume.

---

## Business Implications

Based on this synthetic dataset, the main areas worth monitoring in a real healthcare environment would be:

- **Hospital utilization:** identify facilities with unusually high or low admission volumes.
- **Billing:** monitor cost differences by condition and over time.
- **Length of stay:** investigate unusually long stays and their operational impact.
- **Admission demand:** use Emergency, Urgent, and Elective trends for resource planning.
- **Insurance mix:** monitor changes in payer distribution.
- **Patient demographics:** track changes in age and patient composition over time.

> "These findings are descriptive and based on synthetic data. They should not be interpreted as real-world clinical or healthcare policy conclusions."