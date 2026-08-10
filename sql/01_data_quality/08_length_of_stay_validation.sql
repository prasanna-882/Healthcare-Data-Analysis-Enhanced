-- Validating discharge dates --
SELECT
    COUNT(*) AS invalid_discharge_dates
FROM `healthcare`
WHERE `Discharge Date` < `Date of Admission`;

-- Validating length of stay --
SELECT
    MIN(
        DATE_DIFF(
            `Discharge Date`,
            `Date of Admission`,
            DAY
        )
    ) AS min_los,

    MAX(
        DATE_DIFF(
            `Discharge Date`,
            `Date of Admission`,
            DAY
        )
    ) AS max_los,

    ROUND(
        AVG(
            DATE_DIFF(
                `Discharge Date`,
                `Date of Admission`,
                DAY
            )
        ),
        2
    ) AS avg_los

FROM `healthcare`;