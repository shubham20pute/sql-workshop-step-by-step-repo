-- ============================================================================
-- STEP 7: INNER JOIN & LEFT JOIN
-- Goal: Combine columns from 'registrations' and 'events' into one readable view.
-- ============================================================================

-- 1. INNER JOIN: Shows ONLY rows where event_id matches in BOTH tables
-- Notice: 'UI/UX Design Jam' (event_id = 4) will NOT appear because nobody registered for it.
SELECT
    registrations.reg_id,
    registrations.full_name,
    registrations.college,
    events.event_name,
    events.entry_fee
FROM registrations
INNER JOIN events ON registrations.event_id = events.event_id;

-- 2. Using Table Aliases (r and e) for cleaner SQL
SELECT
    r.full_name,
    e.event_name,
    e.category,
    e.entry_fee
FROM registrations r
INNER JOIN events e ON r.event_id = e.event_id
ORDER BY e.event_name ASC;

-- 3. LEFT JOIN: Shows ALL rows from the LEFT table ('events'), even if 0 registrations exist
-- Notice: 'UI/UX Design Jam' appears with 0 signups!
SELECT
    e.event_name,
    e.entry_fee,
    COUNT(r.reg_id) AS total_signups
FROM events e
LEFT JOIN registrations r ON e.event_id = r.event_id
GROUP BY e.event_id, e.event_name, e.entry_fee
ORDER BY total_signups DESC;
