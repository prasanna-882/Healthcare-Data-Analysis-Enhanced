-- Billing by Medical Condition --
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
