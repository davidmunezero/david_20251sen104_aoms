-- DAVID MUNEZERO, 20251SEN104, GROUP B, AOMS

SET SERVEROUTPUT ON;

-- valid id 
EXEC delete_maintenance(302); -- output: Maintenance successfully deleted

-- null id
EXEC delete_maintenance(NULL); -- output: Error: ORA-20001: Maintenance ID cannot be null

-- non-existent id
EXEC delete_maintenance(999); -- output: No maintenance record was found!