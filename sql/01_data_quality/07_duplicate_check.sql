-- Duplicate records --
SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT TO_JSON_STRING(t)) AS unique_records
FROM `healthcare` AS t;

-- Duplicate Groups --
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

-- Negative Billing Amount & Duplicate Groups --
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