USE car_maintenance;

-- TEST 2: Verify restricted user permissions.

-- Confirm which user is executing the queries.
SELECT CURRENT_USER();

-- Expected: SELECT succeeds.
SELECT * FROM Inventory;

-- Expected: UPDATE is rejected.
UPDATE Inventory
SET quantity_in_stock = quantity_in_stock
WHERE part_id = 4;