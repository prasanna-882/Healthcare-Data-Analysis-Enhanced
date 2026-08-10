SELECT
    Medication AS medication,
    COUNT(*) AS records,
    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (),
        2
    ) AS percentage
FROM `healthcare_cleaned`
GROUP BY Medication
ORDER BY records DESC;