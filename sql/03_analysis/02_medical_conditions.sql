SELECT
    `Medical Condition` AS medical_condition,
    COUNT(*) AS records,
    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (),
        2
    ) AS percentage
FROM `healthcare_cleaned`
GROUP BY `Medical Condition`
ORDER BY records DESC;