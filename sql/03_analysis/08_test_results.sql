SELECT
    `Test Results` AS test_result,
    COUNT(*) AS records,
    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (),
        2
    ) AS percentage
FROM `healthcare_cleaned`
GROUP BY `Test Results`
ORDER BY records DESC;