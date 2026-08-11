SELECT
    Hospital AS hospital,
    COUNT(*) AS admissions
FROM `healthcare_cleaned`
GROUP BY Hospital
ORDER BY admissions DESC
LIMIT 10;