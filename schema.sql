-- schema.sql
-- Schema Design Assignment
--
-- Scenario chosen: [Replace this with the letter and name of your scenario]
--
-- Instructions:
--   1. Write \c to connect to your database.
--   2. Write DROP TABLE IF EXISTS statements in reverse dependency order.
--   3. Write CREATE TABLE statements in dependency order (parent tables first).
--      Use REFERENCES other_table(other_table_id) for every foreign key.
--      Use UNIQUE (col1, col2) on your association table's two foreign key columns.
--   4. Seed each table with at least 3 rows of realistic data.
--   5. Run: psql -f schema.sql  (Mac) or  sudo -u postgres psql -f schema.sql  (WSL)
--      Run it a second time to confirm it runs cleanly.

-- ============================================================
-- Step 1: Connect to your database
-- ============================================================
\c event_ticketing_db

-- ============================================================
-- Step 2: Drop tables in reverse dependency order
-- (most dependent first, so foreign key constraints aren't violated)
-- ============================================================
DROP TABLE IF EXISTS registrations;

DROP TABLE IF EXISTS events;

DROP TABLE IF EXISTS attendees;

DROP TABLE IF EXISTS venues;
-- ============================================================
-- Step 3: Create tables in dependency order
-- (parent tables first, then tables that reference them)
-- ============================================================
CREATE TABLE venues (
    venue_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    location TEXT NOT NULL,
    capacity INT
);

CREATE TABLE attendees (
    attendee_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE
);
--depends on venues
CREATE TABLE events (
    event_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    event_date DATE NOT NULL,
    venue_id INT REFERENCES venues (venue_id)
);

-- many-to-many between attendees and events

CREATE TABLE registrations (
    registration_id SERIAL PRIMARY KEY,
    attendee_id INT REFERENCES attendees (attendee_id),
    event_id INT REFERENCES events (event_id),
    registration_date DATE DEFAULT CURRENT_DATE,
    UNIQUE (attendee_id, event_id)
);
-- ============================================================
-- Step 4: Seed each table with at least 3 rows
-- ============================================================
INSERT INTO
    venues (name, location, capacity)
VALUES (
        'Madison Square Garden',
        'New York, NY',
        20000
    ),
    (
        'Brooklyn Steel',
        'Brooklyn, NY',
        1800
    ),
    (
        'Radio City Music Hall',
        'New York, NY',
        6000
    );

INSERT INTO
    attendees (name, email)
VALUES (
        'Alice Johnson',
        'alice@example.com'
    ),
    (
        'Bob Smith',
        'bob@example.com'
    ),
    (
        'Carlos Rivera',
        'carlos@example.com'
    );

INSERT INTO
    events (name, event_date, venue_id)
VALUES (
        'Summer Music Fest',
        '2026-07-15',
        1
    ),
    (
        'Tech Conference 2026',
        '2026-09-10',
        2
    ),
    (
        'Comedy Night Live',
        '2026-06-20',
        3
    );

INSERT INTO
    registrations (attendee_id, event_id)
VALUES (1, 1),
    (1, 2),
    (2, 1),
    (3, 3),
    (2, 3);