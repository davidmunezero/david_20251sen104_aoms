-- DAVID MUNEZERO, 20251SEN104, GROUP B, AOMS

CREATE OR REPLACE FUNCTION update_maintenance_status (
    p_maintenance_id IN maintenance.maintenance_id%TYPE, 
    p_new_status IN maintenance.is_completed%TYPE
) RETURN VARCHAR2 AS 

BEGIN
    IF p_new_status IS NULL THEN
        RETURN 'New maintenance status cannot be Null';
    END IF;

    IF LOWER(p_new_status) NOT IN ('yes', 'no') THEN 
        RETURN 'Is completed status can only be ''Yes'' or ''No'' ';
    END IF; 

    UPDATE maintenance SET is_completed = p_new_status
    WHERE maintenance_id = p_maintenance_id;

    IF SQL%NOTFOUND THEN 
        RETURN 'Maintenance Id does not exist';
    ELSE 
        RETURN 'Maintenance status was successfully updated';
        COMMIT;
    END IF;
END;
/