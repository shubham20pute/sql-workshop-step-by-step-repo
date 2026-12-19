-- ============================================================================
-- STEP 3: DML (DATA MANIPULATION LANGUAGE) - INSERT, UPDATE, DELETE
-- Goal: Add, edit, and delete rows (simulating HTML form submissions).
-- Prerequisite: Run Step 2 first so the tables exist.
-- ============================================================================

-- 1. INSERT INTO: Add events to the 'events' table
INSERT INTO events (event_name, category, entry_fee) VALUES
('CodeSprint Hackathon', 'Coding', 500),
('RoboWars', 'Robotics', 800),
('Valorant Showdown', 'Gaming', 300),
('UI/UX Design Jam', 'Design', 200);

-- 2. INSERT INTO: Add student registrations
INSERT INTO registrations (full_name, email, college, event_id, phone) VALUES
('Aarav Patel', 'aarav@example.com', 'KK Wagh College', 1, '9876543210'),
('Sneha Kulkarni', 'sneha@example.com', 'MET Bhujbal', 2, '9876543211'),
('Rohan Deshmukh', 'rohan@example.com', 'KK Wagh College', 1, '9876543212'),
('Priya Sharma', 'priya@example.com', 'Sandip Foundation', 3, '9876543213'),
('Vikram Joshi', 'vikram@example.com', 'MET Bhujbal', 2, '9876543214'),
('Ananya Nair', 'ananya@example.com', 'KK Wagh College', 1, '9876543215');

-- 3. UPDATE: Modify an existing record (ALWAYS include a WHERE clause!)
-- Scenario: Rohan (reg_id = 3) switches from Hackathon (1) to RoboWars (2)
UPDATE registrations
SET event_id = 2
WHERE reg_id = 3;

-- 4. DELETE: Remove a specific record (ALWAYS include a WHERE clause!)
-- Scenario: Priya (reg_id = 4) cancels her registration
DELETE FROM registrations
WHERE reg_id = 4;

-- Check the updated table
SELECT * FROM registrations;
