-- ============================================================================
-- STEP 5: AGGREGATE FUNCTIONS & GROUP BY
-- Goal: Generate summary statistics and counts from registration data.
-- ============================================================================

-- 1. COUNT: Total number of active registrations
SELECT COUNT(*) AS total_registrations
FROM registrations;

-- 2. SUM, AVG, MIN, MAX on event entry fees
SELECT
    SUM(entry_fee) AS sum_of_all_fees,
    AVG(entry_fee) AS average_fee,
    MIN(entry_fee) AS lowest_fee,
    MAX(entry_fee) AS highest_fee
FROM events;

-- 3. GROUP BY: Count how many students registered from each college
SELECT college, COUNT(*) AS student_count
FROM registrations
GROUP BY college
ORDER BY student_count DESC;

-- 4. GROUP BY: Count how many students signed up per event_id
SELECT event_id, COUNT(*) AS signups
FROM registrations
GROUP BY event_id;

-- 5. HAVING: Filter grouped results (Colleges with more than 1 student)
SELECT college, COUNT(*) AS student_count
FROM registrations
GROUP BY college
HAVING COUNT(*) > 1;
