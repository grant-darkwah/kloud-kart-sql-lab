
-- =====================================================
-- STAGE 5: LOW-STOCK CATEGORY ROLLUP
-- =====================================================

-- INPUT:
-- Diagnosed Kloud Kart database.
-- Categories and product inventory records.
-- Agreed low-stock threshold.

-- PRODUCES:
-- Low-stock product counts by category.
-- Aggregated stock quantities across parent categories.
-- Hierarchical category rollup.

-- ASSERTIONS:
-- Categories at every hierarchy depth are supported.
-- No fixed category depth is hardcoded.
-- Products are not double-counted in parent totals.
-- Orphaned categories are identified and accounted for.
-- Circular category relationships cannot cause infinite recursion.
-- Rollup totals reconcile with eligible low-stock products.

-- TECHNICAL DECISION:
-- Use recursive CTEs to traverse the category hierarchy.
-- Document how orphaned and circular relationships are handled.
-- Define the low-stock threshold.

-- PRODUCTION CONSIDERATION:
-- Category hierarchy changes must not silently invalidate reports.
-- Recursive queries must terminate safely.
-- Validate hierarchy integrity before calculating rollups.
