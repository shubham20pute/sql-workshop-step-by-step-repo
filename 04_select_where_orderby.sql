-- ============================================================================
-- STEP 4: QUERYING, FILTERING & SORTING - SELECT, WHERE, ORDER BY
-- Goal: Retrieve specific rows and sort results for an Admin Dashboard.
-- ============================================================================

-- 1. SELECT all columns
SELECT * FROM registrations;

-- 2. SELECT specific columns only
SELECT full_name, email, college FROM registrations;

-- 3. WHERE: Exact match filtering
SELECT full_name, email
FROM registrations
WHERE college = 'KK Wagh College';

-- 4. WHERE with comparison operators (>, >=, <, <=, !=)
SELECT event_name, entry_fee
FROM events
WHERE entry_fee >= 500;

-- 5. WHERE with AND / OR
SELECT full_name, college, event_id
FROM registrations
WHERE college = 'KK Wagh College' AND event_id = 1;

-- 6. WHERE with LIKE (Pattern matching: % = any characters)
-- Find students whose names start with 'A'
SELECT full_name, email
FROM registrations
WHERE full_name LIKE 'A%';

-- 7. ORDER BY: Sort results (ASC = A-Z / Low-High, DESC = Z-A / High-Low)
SELECT event_name, entry_fee
FROM events
ORDER BY entry_fee DESC;

SELECT full_name, college
FROM registrations
ORDER BY full_name ASC;
