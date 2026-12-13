-- DAVID MUNEZERO, 20251SEN104, GROUP B, AOMS

SET SERVEROUTPUT ON;
-- valid id 
EXEC delete_staff(1); -- output: Staff successfully deleted

-- null id
EXEC delete_staff(NULL); -- output: Error: ORA-2001: Staff ID cannot be NULL

-- non-existent id
EXEC delete_staff(999); -- output: No staff record was found!