SELECT
    `Admission Type` AS admission_type,
    COUNT(*) AS admissions,
    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (),
        2
    ) AS percentage
FROM `healthcare_cleaned`
GROUP BY `Admission Type`
ORDER BY admissions DESC;