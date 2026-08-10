-- Gender Distribution --
SELECT
    Gender,
    COUNT(*) AS records,
    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (),
        2
    ) AS percentage
FROM `healthcare_cleaned`
GROUP BY Gender
ORDER BY records DESC;

-- Age Distribution --
SELECT
    Age,
    COUNT(*) AS records,
    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (),
        2
    ) AS percentage
FROM `healthcare_cleaned`
GROUP BY Age
ORDER BY Age;

-- Age Groups --
SELECT
    CASE
        WHEN Age < 18 THEN 'Under 18'
        WHEN Age BETWEEN 18 AND 29 THEN '18–29'
        WHEN Age BETWEEN 30 AND 39 THEN '30–39'
        WHEN Age BETWEEN 40 AND 49 THEN '40–49'
        WHEN Age BETWEEN 50 AND 59 THEN '50–59'
        WHEN Age BETWEEN 60 AND 69 THEN '60–69'
        WHEN Age BETWEEN 70 AND 79 THEN '70–79'
        ELSE '80+'
    END AS age_group,
    COUNT(*) AS records,
    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (),
        2
    ) AS percentage
FROM `healthcare_cleaned`
GROUP BY age_group
ORDER BY
    CASE
        WHEN age_group = 'Under 18' THEN 1
        WHEN age_group = '18–29' THEN 2
        WHEN age_group = '30–39' THEN 3
        WHEN age_group = '40–49' THEN 4
        WHEN age_group = '50–59' THEN 5
        WHEN age_group = '60–69' THEN 6
        WHEN age_group = '70–79' THEN 7
        WHEN age_group = '80+' THEN 8
    END;