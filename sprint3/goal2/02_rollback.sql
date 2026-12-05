USE car_maintenance;

-- TEST 2: ROLLBACK (atomicity)
-- Run after 01_commit.sql.
-- Expected: stock 5 -> 4 -> 5; part quantity 2 -> 3 -> 2.
-- CSC 370 Lectures 22 and 23.

SELECT * FROM Inventory WHERE part_id = 4;
SELECT * FROM JobPart WHERE service_job_id = 1;

START TRANSACTION;

UPDATE JobPart
SET quantity = quantity + 1
WHERE service_job_id = 1 AND part_id = 4;

UPDATE Inventory
SET quantity_in_stock = quantity_in_stock - 1
WHERE part_id = 4;

-- Inspect temporary changes.
SELECT * FROM Inventory WHERE part_id = 4;
SELECT * FROM JobPart WHERE service_job_id = 1;

ROLLBACK;

-- Verify both changes were reversed.
SELECT * FROM Inventory WHERE part_id = 4;
SELECT * FROM JobPart WHERE service_job_id = 1;