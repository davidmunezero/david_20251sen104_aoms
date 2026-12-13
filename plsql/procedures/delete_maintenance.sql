-- DAVID MUNEZERO, 20251SEN104, GROUP B, AOMS

CREATE OR REPLACE PROCEDURE delete_maintenance (p_maintenance_id IN INT) AS
BEGIN
    IF p_maintenance_id IS NULL THEN 
        RAISE_APPLICATION_ERROR(-20001, 'Maintenance ID cannot be null');
    END IF;

    DELETE FROM maintenance WHERE maintenance_id = p_maintenance_id;

    IF SQL%FOUND THEN 
        DBMS_OUTPUT.PUT_LINE('Maintenance successfully deleted');
        COMMIT;
    ELSE 
        RAISE NO_DATA_FOUND;
    END IF;
    
EXCEPTION
    WHEN NO_DATA_FOUND THEN 
        DBMS_OUTPUT.PUT_LINE('No maintenance record was found!');
        ROLLBACK;

    WHEN OTHERS THEN 
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
        ROLLBACK;
END;
/
