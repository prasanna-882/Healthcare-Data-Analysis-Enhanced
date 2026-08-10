-- Annual Trends --
SELECT
    EXTRACT(YEAR FROM `Date of Admission`) AS admission_year,
    COUNT(*) AS admissions,
    ROUND(SUM(`Billing Amount`), 2) AS total_billing,
    ROUND(AVG(`Billing Amount`), 2) AS average_billing
FROM `healthcare_cleaned`
GROUP BY admission_year
ORDER BY admission_year;

-- Monthly Trends --
SELECT
    DATE_TRUNC(`Date of Admission`, MONTH) AS admission_month,
    COUNT(*) AS admissions,
    ROUND(SUM(`Billing Amount`), 2) AS total_billing,
    ROUND(AVG(`Billing Amount`), 2) AS average_billing
FROM `healthcare_cleaned`
GROUP BY admission_month
ORDER BY admission_month;