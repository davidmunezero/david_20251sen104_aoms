-- DAVID MUNEZERO, 20251SEN104, GROUP B, AOMS

CREATE OR REPLACE PROCEDURE add_equipment (
    p_equipment_id IN equipment.equipment_id%TYPE,
    p_name IN equipment.name%TYPE, 
    p_category IN equipment.category%TYPE, 
    p_location IN equipment.location%TYPE, 
    p_status IN equipment.status%TYPE, 
    p_last_inspection IN equipment.last_inspection%TYPE, 
    p_details IN equipment.details%TYPE
) AS 
BEGIN 
    -- perform input validation
    IF p_equipment_id IS NULL THEN
        RAISE_APPLICATION_ERROR(-20001, 'Equipment ID cannot be null');
    END IF;

    IF p_name IS NULL THEN 
        RAISE_APPLICATION_ERROR(-20002, 'Equipment name cannot be null');
    END IF; 

    IF p_category IS NULL THEN 
        RAISE_APPLICATION_ERROR(-20003, 'Equipment category cannot be null');
    END IF; 

    IF p_location IS NULL THEN 
        RAISE_APPLICATION_ERROR(-20004, 'Equipment location cannot be null');
    END IF;     

    IF p_status IS NULL THEN 
        RAISE_APPLICATION_ERROR(-20005, 'Equipment status cannot be null');
    END IF; 

    IF p_last_inspection > SYSDATE THEN 
        RAISE_APPLICATION_ERROR(-20006, 'Last inspection cannot be in the future');
    END IF; 

    -- add equipment
    INSERT INTO equipment (equipment_id, name, category, location, status, last_inspection, details)
    VALUES (p_equipment_id, p_name, p_category, p_location, p_status, p_last_inspection, p_details);
    DBMS_OUTPUT.PUT_LINE('Equipment successfully added!');
    COMMIT;

EXCEPTION 
    WHEN DUP_VAL_ON_INDEX THEN
        DBMS_OUTPUT.PUT_LINE('Equipment ID already exists');
        ROLLBACK;
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
        ROLLBACK;

END; 
/