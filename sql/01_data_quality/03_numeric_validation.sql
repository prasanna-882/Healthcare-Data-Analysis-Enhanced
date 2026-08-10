SELECT
    MIN(Age) AS min_age,
    MAX(Age) AS max_age,
    ROUND(AVG(Age), 2) AS avg_age,
    MIN(`Billing Amount`) AS min_billing,
    MAX(`Billing Amount`) AS max_billing,
    ROUND(AVG(`Billing Amount`), 2) AS avg_billing
FROM `healthcare`;