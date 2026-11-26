
-- =====================================================
-- STAGE 6: PERFORMANCE TESTING AND OPTIMISATION
-- =====================================================

-- INPUT:
-- Diagnosed and improved Kloud Kart database.
-- Monday customer spending report.
-- Low-stock category rollup.
-- Flash-sale concurrency requirements.

-- PRODUCES:
-- Query execution plans.
-- Baseline and optimised query timings.
-- Index usage evidence.
-- Performance bottleneck analysis.
-- Documented optimisation decisions.

-- ASSERTIONS:
-- Monday report completes within the agreed time target.
-- Flash-sale workload is evaluated against 400 orders
-- within 10 seconds.
-- Query plans are inspected using EXPLAIN ANALYZE.
-- Indexes are justified by measured query performance.
-- Performance improvements are measured, not assumed.
-- Data-quality problems affecting performance are reported.

-- TECHNICAL DECISION:
-- Identify expensive query operations.
-- Evaluate indexing and materialized views.
-- Compare performance before and after optimisation.
-- Explain whether additional hardware is necessary.

-- PRODUCTION CONSIDERATION:
-- Avoid unnecessary indexes and their write overhead.
-- Consider database resource utilisation.
-- Do not optimise without representative workloads.
-- Preserve correctness while improving performance.
