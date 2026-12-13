-- DAVID MUNEZERO, 20251SEN104, GROUP B, AOMS

CREATE OR REPLACE PROCEDURE delete_runway (p_runway_id IN INT) AS
BEGIN
    IF p_runway_id IS NULL THEN 
        RAISE_APPLICATION_ERROR(-20001, 'Runway ID cannot be null');
    END IF;

    DELETE FROM runway WHERE runway_id = p_runway_id;

    IF SQL%FOUND THEN 
        DBMS_OUTPUT.PUT_LINE('Runway successfully deleted');
        COMMIT;
    ELSE 
        RAISE NO_DATA_FOUND;
    END IF;
    
EXCEPTION
    WHEN NO_DATA_FOUND THEN 
        DBMS_OUTPUT.PUT_LINE('No runway record was found!');
        ROLLBACK;

    WHEN OTHERS THEN 
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
        ROLLBACK;
END;
/
