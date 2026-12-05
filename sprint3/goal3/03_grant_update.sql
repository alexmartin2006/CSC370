USE car_maintenance;

-- TEST 3: Grant an additional permission.

GRANT UPDATE ON car_maintenance.Inventory
TO 'receptionist'@'localhost';

SHOW GRANTS FOR 'receptionist'@'localhost';