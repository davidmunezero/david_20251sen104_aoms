-- DAVID MUNEZERO, 20251SEN104, GROUP B, AOMS

SET SERVEROUTPUT ON;
-- valid id 
EXEC delete_equipment(1); -- output: Equipment successfully deleted

-- null id
EXEC delete_equipment(NULL); -- output: Error: ORA-2001: Equipment ID cannot be NULL

-- non-existent id
EXEC delete_equipment(999); -- output: NO equipment record was found!