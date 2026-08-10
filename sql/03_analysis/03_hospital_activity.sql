-- Top Hospitals --

SELECT
    Hospital AS hospital,
    COUNT(*) AS admissions
FROM `healthcare_cleaned`
GROUP BY Hospital
ORDER BY admissions DESC
LIMIT 10;

-- Average in-patient --
SELECT
    COUNT(DISTINCT Hospital) AS unique_hospitals,
    COUNT(*) AS total_admissions,
    ROUND(
        COUNT(*) / COUNT(DISTINCT Hospital),
        2
    ) AS avg_admissions_per_hospital
FROM `healthcare_cleaned`;

-- Hospital Concentration --
SELECT
    CASE
        WHEN admissions = 1 THEN '1 admission'
        WHEN admissions = 2 THEN '2 admissions'
        WHEN admissions BETWEEN 3 AND 5 THEN '3–5 admissions'
        WHEN admissions BETWEEN 6 AND 10 THEN '6–10 admissions'
        ELSE '11+ admissions'
    END AS admission_group,

    COUNT(*) AS hospitals,
    SUM(admissions) AS total_admissions

FROM (
    SELECT
        Hospital,
        COUNT(*) AS admissions
    FROM `healthcare_cleaned`
    GROUP BY Hospital
)

GROUP BY admission_group

ORDER BY
    CASE admission_group
        WHEN '1 admission' THEN 1
        WHEN '2 admissions' THEN 2
        WHEN '3–5 admissions' THEN 3
        WHEN '6–10 admissions' THEN 4
        ELSE 5
    END;

