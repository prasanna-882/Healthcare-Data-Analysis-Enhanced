SELECT
    `Medical Condition` AS medical_condition,
    COUNT(*) AS records,

    ROUND(
        AVG(
            DATE_DIFF(
                `Discharge Date`,
                `Date of Admission`,
                DAY
            )
        ),
        2
    ) AS average_length_of_stay,

    MIN(
        DATE_DIFF(
            `Discharge Date`,
            `Date of Admission`,
            DAY
        )
    ) AS minimum_length_of_stay,

    MAX(
        DATE_DIFF(
            `Discharge Date`,
            `Date of Admission`,
            DAY
        )
    ) AS maximum_length_of_stay

FROM `healthcare_cleaned`

GROUP BY `Medical Condition`

ORDER BY average_length_of_stay DESC;