USE car_maintenance;

-- TEST 3: CONSISTENCY (nonnegative inventory)
-- Run after 01_commit.sql and 02_rollback.sql.
-- CSC 370 Lectures 22 and 23.
-- Run Part A and Part B separately in the SAME database session.

-- PART A: Execute through the UPDATE statement only.
SELECT * FROM Inventory WHERE part_id = 4;

START TRANSACTION;

-- Expected error 3819: CHECK constraint violation.
UPDATE Inventory
SET quantity_in_stock = quantity_in_stock - 10
WHERE part_id = 4;

-- PART B: Execute after the expected error, in the same session.
ROLLBACK;

-- Expected: stock = 5; recorded part quantity = 2.
SELECT * FROM Inventory WHERE part_id = 4;
SELECT * FROM JobPart WHERE service_job_id = 1 AND part_id = 4;

-- Expected: zero rows.
SELECT * FROM Inventory WHERE quantity_in_stock < 0;