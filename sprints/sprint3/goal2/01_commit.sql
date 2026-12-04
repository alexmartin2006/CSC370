USE car_maintenance;

-- TEST 1: COMMIT (atomicity)
-- Run once using the original Sprint 2 sample data.
-- Expected: stock 7 -> 5; new JobPart quantity = 2.
-- CSC 370 Lectures 22 and 23.

SELECT * FROM Inventory WHERE part_id = 4;
SELECT * FROM JobPart WHERE service_job_id = 1;

START TRANSACTION;

INSERT INTO JobPart (service_job_id, part_id, quantity, unit_cost)
VALUES (1, 4, 2, 80.00);

UPDATE Inventory
SET quantity_in_stock = quantity_in_stock - 2
WHERE part_id = 4;

-- Commit only if both statements succeeded; otherwise ROLLBACK.
COMMIT;

SELECT * FROM Inventory WHERE part_id = 4;
SELECT * FROM JobPart WHERE service_job_id = 1;