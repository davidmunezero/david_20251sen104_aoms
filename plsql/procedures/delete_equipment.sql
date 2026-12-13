-- DAVID MUNEZERO, 20251SEN104, GROUP B, AOMS

CREATE OR REPLACE PROCEDURE delete_equipment (p_equipment_id IN INT) AS
BEGIN
    IF p_equipment_id IS NULL THEN 
        RAISE_APPLICATION_ERROR(-20001, 'Equipment ID cannot be null');
    END IF;

    DELETE FROM equipment WHERE equipment_id = p_equipment_id;

    IF SQL%FOUND THEN 
        DBMS_OUTPUT.PUT_LINE('Equipment successfully deleted');
        COMMIT;
    ELSE 
        RAISE NO_DATA_FOUND;
    END IF;
    
EXCEPTION
    WHEN NO_DATA_FOUND THEN 
        DBMS_OUTPUT.PUT_LINE('No equipment record was found!');
        ROLLBACK;

    WHEN OTHERS THEN 
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
        ROLLBACK;
END;
/
