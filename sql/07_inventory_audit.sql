
-- =====================================================
-- STAGE 7: INVENTORY MOVEMENT AUDIT
-- =====================================================

-- INPUT:
-- Kloud Kart products and inventory records.
-- Checkout and stock-adjustment operations.
-- Existing inventory_log records.

-- PRODUCES:
-- Reliable inventory movement records.
-- Audit trail for sales, restocks and corrections.
-- Inventory reconciliation results.

-- ASSERTIONS:
-- Every successful stock movement is recorded.
-- Sales have corresponding negative stock movements.
-- Restocks have corresponding positive stock movements.
-- Corrections are traceable and explainable.
-- Inventory movements can be linked to their source transactions.
-- Audit records reconcile with stock quantity changes.

-- TECHNICAL DECISION:
-- Evaluate triggers versus explicit logging in database routines.
-- Define how each type of stock movement is recorded.
-- Document how historical inconsistencies are handled.

-- PRODUCTION CONSIDERATION:
-- Audit records must not be silently overwritten or deleted.
-- Restrict permissions for modifying audit history.
-- Ensure failed transactions do not leave misleading audit records.
