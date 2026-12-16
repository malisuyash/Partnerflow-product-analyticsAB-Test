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
DROP VIEW IF EXISTS events_dedup;

-- STEP 1: removing double-click duplicates:
CREATE VIEW events_deduplicate AS
SELECT DISTINCT ON (event_id) * from partner_events
ORDER BY event_id;
--

