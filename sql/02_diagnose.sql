
-- =====================================================
-- STAGE 2: DIAGNOSE
-- =====================================================

-- INPUT:
-- Freshly loaded Kloud Kart database.
-- Integrity rules identified during schema inspection.

-- PRODUCES:
-- Counts of orphan records.
-- Counts of invalid stock quantities.
-- Data-quality findings and their business implications.
-- Ranked list of risks.

-- ASSERTIONS:
-- All integrity checks execute successfully.
-- Orphan order_items referencing orders are counted.
-- Orphan orders referencing customers are counted.
-- Orphan inventory_log records referencing products are counted.
-- Negative stock quantities are identified.
-- Every finding has a documented business impact.
-- Risks are ranked by danger, not by number of occurrences.

-- BASELINE FROM TOPIC 2:
-- 692 orphan order_items.
-- 210 orphan orders.
-- 120 orphan inventory_log records.
-- 14 products with negative stock.

-- PRODUCTION CONSIDERATION:
-- Do not delete or modify suspicious records without investigation.
-- Missing relationships must be understood before adding constraints.
-- Preserve diagnostic evidence before correcting data.
