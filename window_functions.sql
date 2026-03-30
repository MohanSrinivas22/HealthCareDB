-- =============================================================================
-- WINDOW FUNCTIONS — Healthcare Database
-- =============================================================================


-- -----------------------------------------------------------------------------
-- 1. RANKING & LEADERBOARDS
-- -----------------------------------------------------------------------------

-- 1.1 Rank doctors by number of appointments
SELECT
    d.doctor_id,
    d.first_name + ' ' + d.last_name       AS doctor_name,
    COUNT(a.appt_id)                        AS total_appointments,
    RANK()     OVER (ORDER BY COUNT(a.appt_id) DESC) AS rank,
    DENSE_RANK() OVER (ORDER BY COUNT(a.appt_id) DESC) AS dense_rank
FROM doctor d
JOIN appointment a ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_id, d.first_name, d.last_name;


-- 1.2 Rank patients by total amount billed
SELECT
    p.patient_id,
    p.first_name + ' ' + p.last_name       AS patient_name,
    SUM(b.total_amount)                     AS total_billed,
    RANK()       OVER (ORDER BY SUM(b.total_amount) DESC) AS rank,
    DENSE_RANK() OVER (ORDER BY SUM(b.total_amount) DESC) AS dense_rank
FROM patient p
JOIN billing b ON p.patient_id = b.patient_id
GROUP BY p.patient_id, p.first_name, p.last_name;


-- 1.3 Rank diagnoses by severity within each doctor
SELECT
    d.first_name + ' ' + d.last_name       AS doctor_name,
    dg.description                          AS diagnosis,
    dg.severity,
    RANK() OVER (
        PARTITION BY dg.doctor_id
        ORDER BY
            CASE dg.severity
                WHEN 'severe'   THEN 1
                WHEN 'moderate' THEN 2
                WHEN 'mild'     THEN 3
                ELSE 4
            END
    ) AS severity_rank
FROM diagnosis dg
JOIN doctor d ON dg.doctor_id = d.doctor_id;


-- -----------------------------------------------------------------------------
-- 2. RUNNING TOTALS & CUMULATIVE ANALYSIS
-- -----------------------------------------------------------------------------

-- 2.1 Running total of billing amounts per patient over time
SELECT
    p.first_name + ' ' + p.last_name       AS patient_name,
    b.due_date,
    b.total_amount,
    SUM(b.total_amount) OVER (
        PARTITION BY b.patient_id
        ORDER BY b.due_date
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    )                                       AS running_total
FROM billing b
JOIN patient p ON b.patient_id = p.patient_id;


-- 2.2 Cumulative prescriptions issued by each doctor over time
SELECT
    d.first_name + ' ' + d.last_name       AS doctor_name,
    pr.start_date,
    COUNT(pr.prescription_id) OVER (
        PARTITION BY pr.doctor_id
        ORDER BY pr.start_date
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    )                                       AS cumulative_prescriptions
FROM prescription pr
JOIN doctor d ON pr.doctor_id = d.doctor_id;


-- -----------------------------------------------------------------------------
-- 3. LAG & LEAD — COMPARING ACROSS ROWS
-- -----------------------------------------------------------------------------

-- 3.1 Days between a patient's appointments
SELECT
    p.first_name + ' ' + p.last_name       AS patient_name,
    a.appt_date                             AS current_appt,
    LAG(a.appt_date) OVER (
        PARTITION BY a.patient_id
        ORDER BY a.appt_date
    )                                       AS previous_appt,
    DATEDIFF(DAY,
        LAG(a.appt_date) OVER (
            PARTITION BY a.patient_id
            ORDER BY a.appt_date
        ),
        a.appt_date
    )                                       AS days_since_last_visit
FROM appointment a
JOIN patient p ON a.patient_id = p.patient_id;


-- 3.2 Compare current bill vs previous bill per patient
SELECT
    p.first_name + ' ' + p.last_name       AS patient_name,
    b.due_date,
    b.total_amount                          AS current_bill,
    LAG(b.total_amount) OVER (
        PARTITION BY b.patient_id
        ORDER BY b.due_date
    )                                       AS previous_bill,
    b.total_amount - LAG(b.total_amount) OVER (
        PARTITION BY b.patient_id
        ORDER BY b.due_date
    )                                       AS bill_difference
FROM billing b
JOIN patient p ON b.patient_id = p.patient_id;


-- 3.3 Time taken per lab test vs previous lab test for same patient
SELECT
    p.first_name + ' ' + p.last_name       AS patient_name,
    lt.test_name,
    lt.ordered_at,
    lt.completed_at,
    DATEDIFF(MINUTE, lt.ordered_at, lt.completed_at)    AS minutes_taken,
    LAG(DATEDIFF(MINUTE, lt.ordered_at, lt.completed_at)) OVER (
        PARTITION BY lt.patient_id
        ORDER BY lt.ordered_at
    )                                       AS prev_test_minutes_taken
FROM lab_test lt
JOIN patient p ON lt.patient_id = p.patient_id;


-- -----------------------------------------------------------------------------
-- 4. MOVING AVERAGES & ROLLING WINDOWS
-- -----------------------------------------------------------------------------

-- 4.1 3-appointment rolling average billing amount per patient
SELECT
    p.first_name + ' ' + p.last_name       AS patient_name,
    b.due_date,
    b.total_amount,
    AVG(CAST(b.total_amount AS DECIMAL(14,2))) OVER (
        PARTITION BY b.patient_id
        ORDER BY b.due_date
        ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
    )                                       AS rolling_3_avg_bill
FROM billing b
JOIN patient p ON b.patient_id = p.patient_id;


-- 4.2 Rolling count of lab tests ordered per doctor (last 3 tests)
SELECT
    d.first_name + ' ' + d.last_name       AS doctor_name,
    lt.ordered_at,
    lt.test_name,
    COUNT(lt.test_id) OVER (
        PARTITION BY lt.doctor_id
        ORDER BY lt.ordered_at
        ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
    )                                       AS rolling_3_test_count
FROM lab_test lt
JOIN doctor d ON lt.doctor_id = d.doctor_id;


-- -----------------------------------------------------------------------------
-- 5. FIRST VALUE & LAST VALUE
-- -----------------------------------------------------------------------------

-- 5.1 Each patient's very first diagnosis
SELECT DISTINCT
    p.first_name + ' ' + p.last_name       AS patient_name,
    FIRST_VALUE(dg.description) OVER (
        PARTITION BY dg.patient_id
        ORDER BY dg.diagnosis_date
        ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING
    )                                       AS first_diagnosis,
    FIRST_VALUE(dg.diagnosis_date) OVER (
        PARTITION BY dg.patient_id
        ORDER BY dg.diagnosis_date
        ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING
    )                                       AS first_diagnosis_date
FROM diagnosis dg
JOIN patient p ON dg.patient_id = p.patient_id;


-- 5.2 Most recent prescription per patient
SELECT DISTINCT
    p.first_name + ' ' + p.last_name       AS patient_name,
    LAST_VALUE(m.name) OVER (
        PARTITION BY pr.patient_id
        ORDER BY pr.start_date
        ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING
    )                                       AS latest_medication,
    LAST_VALUE(pr.start_date) OVER (
        PARTITION BY pr.patient_id
        ORDER BY pr.start_date
        ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING
    )                                       AS latest_prescription_date
FROM prescription pr
JOIN patient p  ON pr.patient_id   = p.patient_id
JOIN medication m ON pr.medication_id = m.medication_id;


-- -----------------------------------------------------------------------------
-- 6. NTILE — PERCENTILE & DISTRIBUTION
-- -----------------------------------------------------------------------------

-- 6.1 Bucket all bills into 4 quartiles by total amount
SELECT
    p.first_name + ' ' + p.last_name       AS patient_name,
    b.total_amount,
    NTILE(4) OVER (
        ORDER BY b.total_amount
    )                                       AS billing_quartile
FROM billing b
JOIN patient p ON b.patient_id = p.patient_id;


-- 6.2 Classify patients into high / mid / low spenders
SELECT
    patient_name,
    total_billed,
    spend_tier,
    CASE spend_tier
        WHEN 1 THEN 'Low Spender'
        WHEN 2 THEN 'Mid Spender'
        WHEN 3 THEN 'High Spender'
    END                                     AS spend_category
FROM (
    SELECT
        p.first_name + ' ' + p.last_name   AS patient_name,
        SUM(b.total_amount)                 AS total_billed,
        NTILE(3) OVER (
            ORDER BY SUM(b.total_amount)
        )                                   AS spend_tier
    FROM billing b
    JOIN patient p ON b.patient_id = p.patient_id
    GROUP BY p.patient_id, p.first_name, p.last_name
) AS spend_summary;


-- -----------------------------------------------------------------------------
-- 7. ROW_NUMBER — DEDUPLICATION
-- -----------------------------------------------------------------------------

-- 7.1 Most recent insurance record per patient
SELECT *
FROM (
    SELECT
        p.first_name + ' ' + p.last_name   AS patient_name,
        i.policy_no,
        i.policy_name,
        i.start_date,
        i.end_date,
        ROW_NUMBER() OVER (
            PARTITION BY i.patient_id
            ORDER BY i.start_date DESC
        )                                   AS rn
    FROM insurance i
    JOIN patient p ON i.patient_id = p.patient_id
) AS latest_insurance
WHERE rn = 1;


-- 7.2 Latest lab test result per appointment
SELECT *
FROM (
    SELECT
        a.appt_id,
        a.appt_date,
        lt.test_name,
        lt.test_result,
        lt.completed_at,
        ROW_NUMBER() OVER (
            PARTITION BY lt.appt_id
            ORDER BY lt.completed_at DESC
        )                                   AS rn
    FROM lab_test lt
    JOIN appointment a ON lt.appt_id = a.appt_id
) AS latest_test
WHERE rn = 1;