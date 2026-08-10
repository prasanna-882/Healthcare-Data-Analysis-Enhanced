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