-- Counting negative billing --
SELECT
    COUNT(*) AS negative_billing_records,
    ROUND(MIN(`Billing Amount`), 2) AS minimum_billing,
    ROUND(MAX(`Billing Amount`), 2) AS highest_negative_billing,
    ROUND(AVG(`Billing Amount`), 2) AS avg_negative_billing
FROM `healthcare`
WHERE `Billing Amount` < 0;

-- Percentage of negative billing records --
SELECT
    COUNTIF(`Billing Amount` < 0) AS negative_billing_records,
    COUNT(*) AS total_records,
    ROUND(
        COUNTIF(`Billing Amount` < 0) * 100.0 / COUNT(*),
        2
    ) AS percentage_negative
FROM `healthcare`;