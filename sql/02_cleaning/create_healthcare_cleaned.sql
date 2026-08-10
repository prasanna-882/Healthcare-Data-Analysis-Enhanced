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

-- Validating the cleaned data --

-- Row Count --
SELECT
    COUNT(*) AS cleaned_records
FROM `healthcare_cleaned`;

-- Duplicate validation --

SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT TO_JSON_STRING(t)) AS unique_records
FROM `healthcare_cleaned` AS t;

-- Negative billing validation --
SELECT
    COUNTIF(`Billing Amount` < 0) AS negative_billing_records,
    MIN(`Billing Amount`) AS minimum_billing
FROM `healthcare_cleaned`;