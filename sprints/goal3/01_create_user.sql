USE car_maintenance;
DROP USER IF EXISTS 'receptionist'@'localhost';
-- GOAL 3: DATABASE SECURITY
-- TEST 1: Create a restricted database user.
-- CSC 370 Lecture 26: User Authorisation.

-- Replace the example password locally before executing.
CREATE USER 'receptionist'@'localhost'
IDENTIFIED BY 'password';

-- Allow the user to read database tables.
GRANT SELECT ON car_maintenance.*
TO 'receptionist'@'localhost';

-- Verify the user's permissions.
SHOW GRANTS FOR 'receptionist'@'localhost';