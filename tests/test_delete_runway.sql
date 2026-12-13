-- DAVID MUNEZERO, 20251SEN104, GROUP B, AOMS

SET SERVEROUTPUT ON;
-- valid id 
EXEC delete_runway(1); -- output: Runway successfully deleted

-- null id
EXEC delete_runway(NULL); -- output: Error: ORA-2001: Runway ID cannot be NULL

-- non-existent id
EXEC delete_runway(999); -- output: No runway record was found!