SELECT
    MIN(`Date of Admission`) AS earliest_admission,
    MAX(`Date of Admission`) AS latest_admission,
    MIN(`Discharge Date`) AS earliest_discharge,
    MAX(`Discharge Date`) AS latest_discharge
FROM `healthcare`;