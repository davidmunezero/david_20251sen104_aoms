-- DAVID MUNEZERO, 20251SEN104, GROUP B, AOMS

-- create pdb from seed
CREATE PLUGGABLE DATABASE tue_20251sen104_david_aoms_db
-- create dummy user for now (required when cloning seed)
ADMIN USER user_name IDENTIFIED BY user_password
-- instruct Oracle where to store the pdbseed's data files (copying template)
FILE_NAME_CONVERT=
('C:\APP\HP\PRODUCT\21C\ORADATA\XE\PDBSEED\',
 'C:\APP\HP\PRODUCT\21C\ORADATA\XE\tue_20251sen104_david_aoms_db\');

-- open pdb and save state
ALTER PLUGGABLE DATABASE tue_20251sen104_david_aoms_db OPEN;
ALTER PLUGGABLE DATABASE tue_20251sen104_david_aoms_db SAVE STATE;

-- Drop dummy user
-- switch into pdb
ALTER SESSION SET CONTAINER = tue_20251sen104_david_aoms_db;

-- connect as system to drop user
CONNECT system/admin@localhost:1521/tue_20251sen104_david_aoms_db;
DROP USER user_name;