
-- =====================================================
-- STAGE 4: MONDAY CUSTOMER SPENDING REPORT
-- =====================================================

-- INPUT:
-- Diagnosed Kloud Kart database.
-- Orders and customer records.

-- PRODUCES:
-- Customer total spending.
-- Number of orders per customer.
-- Monthly spending for the trailing 12 months.
-- Running spending totals per customer.
-- Top 100 customers ranked by spending.

-- ASSERTIONS:
-- Customer spending reconciles with eligible order totals.
-- Order counts are accurate.
-- Trailing 12-month calculations use the correct date range.
-- Running totals follow chronological order.
-- Top 100 ranking is correct.
-- Report execution time meets the agreed seconds-level target.

-- TECHNICAL DECISION:
-- Evaluate window functions, CTEs and materialized views.
-- Document the reporting refresh strategy.

-- PRODUCTION CONSIDERATION:
-- Define how recently the report data must be refreshed.
-- Ensure the report does not silently exclude unresolved records.
-- Avoid unnecessary repeated calculations.
