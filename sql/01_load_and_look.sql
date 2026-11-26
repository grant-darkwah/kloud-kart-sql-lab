
-- =====================================================
-- STAGE 1: LOAD AND LOOK
-- =====================================================

-- INPUT:
-- Original Kloud Kart CSV extracts.
-- Original schema.sql and load.sql files.
-- A clean PostgreSQL database.

-- PRODUCES:
-- Loaded Kloud Kart database.
-- Initial table and schema inspection results.
-- Baseline row counts for all six tables.

-- ASSERTIONS:
-- All six expected tables exist.
-- CSV loading completes successfully.
-- Actual row counts are recorded.
-- Schema constraints and defaults are documented.
-- No unexpected schema changes are present.

-- PRODUCTION CONSIDERATION:
-- Never reload production tables blindly.
-- Verify the target database and backup before loading.
