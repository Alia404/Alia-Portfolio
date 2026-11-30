-- HPLC Quality Monitoring & Exception Analysis
-- SQLite queries for the synthetic portfolio dataset.
-- Import data/hplc_demo_data.csv as table hplc_runs before running these queries.
-- All data and thresholds are illustrative; not Sun Pharma data or release criteria.

-- 1. Dataset size
SELECT COUNT(*) AS total_records
FROM hplc_runs;

-- 2. Overall KPI summary
SELECT
    COUNT(*) AS total_runs,
    SUM(CASE WHEN Run_Status = 'PASS' THEN 1 ELSE 0 END) AS pass_runs,
    SUM(CASE WHEN Run_Status = 'REVIEW' THEN 1 ELSE 0 END) AS review_runs,
    ROUND(
        100.0 * SUM(CASE WHEN Run_Status = 'PASS' THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0), 2
    ) AS pass_rate_pct,
    ROUND(
        100.0 * SUM(CASE WHEN Run_Status = 'REVIEW' THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0), 2
    ) AS review_rate_pct,
    ROUND(AVG(Recovery_pct), 2) AS average_recovery,
    ROUND(AVG(ABS(RT_Shift_min)), 3) AS average_absolute_rt_shift_min,
    COUNT(DISTINCT Peptide) AS peptide_types,
    COUNT(DISTINCT Batch_ID) AS batch_labels
FROM hplc_runs;

-- 3. Performance by peptide type
SELECT
    Peptide,
    COUNT(*) AS total_runs,
    SUM(CASE WHEN Run_Status = 'PASS' THEN 1 ELSE 0 END) AS pass_runs,
    SUM(CASE WHEN Run_Status = 'REVIEW' THEN 1 ELSE 0 END) AS review_runs,
    ROUND(
        100.0 * SUM(CASE WHEN Run_Status = 'PASS' THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0), 2
    ) AS pass_rate_pct,
    ROUND(AVG(Recovery_pct), 2) AS average_recovery
FROM hplc_runs
GROUP BY Peptide
ORDER BY pass_rate_pct ASC, review_runs DESC;

-- 4. Performance by batch
SELECT
    Batch_ID,
    Peptide,
    COUNT(*) AS total_runs,
    SUM(CASE WHEN Run_Status = 'PASS' THEN 1 ELSE 0 END) AS pass_runs,
    SUM(CASE WHEN Run_Status = 'REVIEW' THEN 1 ELSE 0 END) AS review_runs,
    ROUND(AVG(Recovery_pct), 2) AS average_recovery
FROM hplc_runs
GROUP BY Batch_ID, Peptide
ORDER BY review_runs DESC, Batch_ID;

-- 5. Number of records meeting each illustrative exception rule.
-- Counts are not mutually exclusive: one record may trigger multiple rules.
SELECT 'Recovery outside 95-105' AS criterion, COUNT(*) AS flagged_records
FROM hplc_runs
WHERE Recovery_pct < 95 OR Recovery_pct > 105
UNION ALL
SELECT 'Absolute RT shift above 0.30 min', COUNT(*)
FROM hplc_runs
WHERE ABS(RT_Shift_min) > 0.30
UNION ALL
SELECT 'Tailing factor above 1.80', COUNT(*)
FROM hplc_runs
WHERE Tailing_Factor > 1.80
UNION ALL
SELECT 'Theoretical plates below 2000', COUNT(*)
FROM hplc_runs
WHERE Theoretical_Plates < 2000
UNION ALL
SELECT 'Resolution below 1.50', COUNT(*)
FROM hplc_runs
WHERE Resolution < 1.50;

-- 6. Detailed list of records labelled REVIEW in the provided demo dataset
SELECT
    Sample_ID,
    Peptide,
    Batch_ID,
    Recovery_pct,
    RT_Shift_min,
    Tailing_Factor,
    Theoretical_Plates,
    Resolution,
    Run_Status
FROM hplc_runs
WHERE Run_Status = 'REVIEW'
ORDER BY Peptide, Batch_ID, Sample_ID;

-- 7. Data-quality check: status counts
SELECT Run_Status, COUNT(*) AS record_count
FROM hplc_runs
GROUP BY Run_Status
ORDER BY Run_Status;

-- 8. Validation: derive status from the five illustrative rules and compare it
--    with the Run_Status label stored in the CSV.
SELECT
    Run_Status AS labelled_status,
    CASE
        WHEN Recovery_pct < 95 OR Recovery_pct > 105
          OR ABS(RT_Shift_min) > 0.30
          OR Tailing_Factor > 1.80
          OR Theoretical_Plates < 2000
          OR Resolution < 1.50
        THEN 'REVIEW' ELSE 'PASS'
    END AS rule_based_status,
    COUNT(*) AS record_count
FROM hplc_runs
GROUP BY labelled_status, rule_based_status
ORDER BY labelled_status, rule_based_status;
-- If labelled and rule-based statuses always match, the rules reproduce the labels.
