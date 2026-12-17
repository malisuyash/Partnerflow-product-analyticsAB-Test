-- =====================================================================
-- 02_cleaning_views.sql
-- Purpose : clean raw event data and build one row per restaurant
-- Inputs  : partner_events, partners, experiment_assignments
-- Output  : partner_outcomes (one row per restaurant, with activation flag)
-- Run     : after 01_create_tables.sql and the data load
-- More of Staging Step as DBT
-- =====================================================================

-- Drop in reverse order so the script can be re-run safely
DROP VIEW IF EXISTS partner_outcomes;
DROP VIEW IF EXISTS partner_funnel;
DROP VIEW IF EXISTS events_clean;
DROP VIEW IF EXISTS events_stitched;
DROP VIEW IF EXISTS identity_map;
DROP VIEW IF EXISTS events_deduplicate;

-- STEP 1: removing double-click duplicates:
CREATE VIEW events_deduplicate AS
SELECT DISTINCT ON (event_id) * from partner_events
ORDER BY event_id;

-- STEP 2: identity stitching (anonymous_id -> partner_id)
CREATE VIEW identity_map AS
SELECT anonymous_id, MAX(partner_id) AS partner_id   -- MAX ignores NULLs
FROM events_deduplicate
GROUP BY anonymous_id;

-- SELECT * FROM identity_map

CREATE VIEW events_stitched AS
SELECT e.event_id, e.anonymous_id, m.partner_id,
       e.event_name, e.event_ts, e.country, e.device_type, e.partner_type
FROM events_deduplicate e
JOIN identity_map m USING (anonymous_id);

-- STEP 3: removing test accounts (this was only possible after stitching)
CREATE VIEW events_clean AS
SELECT s.*
FROM events_stitched s
WHERE s.partner_id IS NULL
   OR s.partner_id NOT IN (SELECT partner_id FROM partners
                           WHERE business_name = 'TEST Restaurant');

