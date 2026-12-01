-- DAVID MUNEZERO, 20251SEN104, GROUP B, AOMS

-- create user for pdb 
CREATE USER david_admin IDENTIFIED by david;
GRANT DBA to david_admin; 

-- connect this user to pdb
CONNECT david_admin/david@localhost:1521/TUE_20251SEN104_DAVID_AOMS_DB;