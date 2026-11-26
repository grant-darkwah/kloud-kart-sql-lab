
-- =====================================================
-- STAGE 3: STOP THE OVERSELLING
-- =====================================================

-- INPUT:
-- Diagnosed Kloud Kart database.
-- Products and inventory data.
-- Supplied race_test.py concurrency test.

-- PRODUCES:
-- Concurrency-safe checkout routine.
-- Stock reservation and decrement logic.
-- Order and order-item insertion.
-- Inventory movement recording.

-- ASSERTIONS:
-- Two customers cannot successfully purchase the same last unit.
-- Insufficient stock causes checkout rejection.
-- Failed checkout leaves no partial database changes.
-- Every successful checkout records an inventory movement.
-- All four supplied race_test.py tests pass.
-- Flash-sale workload is evaluated against the 400 orders
-- within 10 seconds target.

-- TECHNICAL DECISION:
-- Evaluate row-level locking and transaction boundaries.
-- Explain why a trigger alone cannot prevent overselling.
-- Document the chosen concurrency-control strategy.

-- PRODUCTION CONSIDERATION:
-- All stock-changing operations must follow the chosen
-- concurrency-control strategy.
-- Handle transaction failures and retryable errors safely.
-- Test under realistic concurrent workloads.
