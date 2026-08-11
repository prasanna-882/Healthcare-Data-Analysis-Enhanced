SELECT
    `Insurance Provider` AS insurance_provider,
    COUNT(*) AS admissions,
    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
        2
    ) AS percentage
FROM `healthcare_cleaned`
GROUP BY `Insurance Provider`
ORDER BY admissions DESC;