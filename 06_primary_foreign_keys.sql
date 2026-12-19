-- ============================================================================
-- STEP 6: PRIMARY KEY, FOREIGN KEY & RELATIONSHIPS
-- Goal: Understand how Primary Keys and Foreign Keys enforce clean data.
-- ============================================================================

-- Enable Foreign Key enforcement in SQLite
PRAGMA foreign_keys = ON;

-- 1. Inspect how 'registrations.event_id' points to 'events.event_id'
SELECT reg_id, full_name, event_id FROM registrations;
SELECT event_id, event_name FROM events;

-- 2. Primary Key Uniqueness Test (This will fail if uncommented because reg_id=1 exists)
-- INSERT INTO registrations (reg_id, full_name, email, college, event_id)
-- VALUES (1, 'Duplicate User', 'dup@example.com', 'Test College', 1);

-- 3. Foreign Key Integrity Test (This will fail if uncommented because event_id=99 does not exist)
-- INSERT INTO registrations (full_name, email, college, event_id)
-- VALUES ('Invalid Event User', 'invalid@example.com', 'Test College', 99);
