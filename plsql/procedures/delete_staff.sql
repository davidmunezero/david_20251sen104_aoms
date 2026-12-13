-- DAVID MUNEZERO, 20251SEN104, GROUP B, AOMS

CREATE OR REPLACE PROCEDURE delete_staff (p_staff_id IN INT) AS
BEGIN
    IF p_staff_id IS NULL THEN 
        RAISE_APPLICATION_ERROR(-20001, 'Staff ID cannot be null');
    END IF;

    DELETE FROM staff WHERE staff_id = p_staff_id;

    IF SQL%FOUND THEN 
        DBMS_OUTPUT.PUT_LINE('Staff successfully deleted');
        COMMIT;
    ELSE 
        RAISE NO_DATA_FOUND;
    END IF;
    
EXCEPTION
    WHEN NO_DATA_FOUND THEN 
        DBMS_OUTPUT.PUT_LINE('No staff record was found!');
        ROLLBACK;

    WHEN OTHERS THEN 
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
        ROLLBACK;
END;
/