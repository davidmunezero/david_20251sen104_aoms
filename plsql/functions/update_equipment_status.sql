-- DAVID MUNEZERO, 20251SEN104, GROUP B, AOMS

CREATE OR REPLACE FUNCTION update_equipment_status (
    p_equipment_id IN equipment.equipment_id%TYPE, 
    p_new_status IN equipment.status%TYPE
) RETURN VARCHAR2 AS 

BEGIN
    IF p_new_status IS NULL THEN
        RETURN 'New Status Cannot Be Null';
    END IF;

    UPDATE equipment SET status = p_new_status
    WHERE equipment_id = p_equipment_id;

    IF SQL%NOTFOUND THEN 
        RETURN 'Equipment Id does not exist';
    ELSE 
        RETURN 'Equipment status was successfully updated';
        COMMIT;
    END IF;
END;
/