-- ============================================================================
-- STEP 2: DDL (DATA DEFINITION LANGUAGE) - CREATE, ALTER, DROP
-- Goal: Build and modify the structure of your database tables.
-- ============================================================================

-- 1. CREATE TABLE: Parent table storing available events
CREATE TABLE events (
    event_id INTEGER PRIMARY KEY AUTOINCREMENT,
    event_name TEXT NOT NULL,
    category TEXT,
    entry_fee INTEGER
);

-- 2. CREATE TABLE: Child table storing student registrations
CREATE TABLE registrations (
    reg_id INTEGER PRIMARY KEY AUTOINCREMENT,
    full_name TEXT NOT NULL,
    email TEXT UNIQUE,
    college TEXT,
    event_id INTEGER,
    FOREIGN KEY (event_id) REFERENCES events(event_id)
);

-- 3. ALTER TABLE: Add a new 'phone' column after the table is already created
ALTER TABLE registrations ADD COLUMN phone TEXT;

-- 4. DROP TABLE: Permanently deletes a table and ALL its data
-- (Uncomment the line below only if you want to test deleting a temporary table)
CREATE TABLE temp_test (id INTEGER);
DROP TABLE temp_test;
