USE car_maintenance;

-- TEST 4: Remove the additional permission.

REVOKE UPDATE ON car_maintenance.Inventory
FROM 'receptionist'@'localhost';

SHOW GRANTS FOR 'receptionist'@'localhost';