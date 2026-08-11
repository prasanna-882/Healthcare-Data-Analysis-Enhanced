-- Total Admissions --
SELECT
    COUNT(*) AS total_admissions
FROM `healthcare_cleaned`;

-- Total Billing --
SELECT
    ROUND(SUM(`Billing Amount`), 2) AS total_billing
FROM `healthcare_cleaned`;

-- Average Billing --
SELECT
    ROUND(AVG(`Billing Amount`), 2) AS average_billing
FROM `healthcare_cleaned`;

-- Avergae Length of Stay --
SELECT
    ROUND(
        AVG(
            DATE_DIFF(
                `Discharge Date`,
                `Date of Admission`,
                DAY
            )
        ),
        2
    ) AS average_length_of_stay
FROM `healthcare_cleaned`;