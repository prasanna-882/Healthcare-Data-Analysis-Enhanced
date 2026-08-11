-- Average billing by condition --
SELECT
    `Medical Condition` AS medical_condition,
    COUNT(*) AS admissions,
    ROUND(AVG(`Billing Amount`), 2) AS average_billing,
    ROUND(SUM(`Billing Amount`), 2) AS total_billing
FROM `healthcare_cleaned`
GROUP BY `Medical Condition`
ORDER BY average_billing DESC;