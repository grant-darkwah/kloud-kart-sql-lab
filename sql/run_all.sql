-- =====================================================
-- KLOUD KART: COMPLETE LAB EXECUTION
-- =====================================================

\set ON_ERROR_STOP on

\echo 'Stage 1: Load and look'
\i 01_load_and_look.sql

\echo 'Stage 2: Diagnose'
\i 02_diagnose.sql

\echo 'Stage 3: Stop overselling'
\i 03_stop_overselling.sql

\echo 'Stage 4: Monday report'
\i 04_monday_report.sql

\echo 'Stage 5: Category rollup'
\i 05_category_rollup.sql

\echo 'Stage 6: Performance'
\i 06_performance.sql

\echo 'Stage 7: Inventory audit'
\i 07_inventory_audit.sql

\echo 'Stage 8: Final write-up'
\i 08_write_up.sql

\echo 'All stages completed.'