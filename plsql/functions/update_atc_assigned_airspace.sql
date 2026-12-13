-- DAVID MUNEZERO, 20251SEN104, GROUP B, AOMS

CREATE OR REPLACE FUNCTION update_atc_assigned_airspace (
    p_controller_id IN atc.controller_id%TYPE, 
    p_new_airspace IN atc.assigned_space%TYPE
) RETURN VARCHAR2 AS 

BEGIN
    IF p_new_airspace IS NULL THEN
        RETURN 'New controller assigned airspace cannot be Null';
    END IF;

    UPDATE atc SET assigned_space = p_new_airspace
    WHERE controller_id = p_controller_id;

    IF SQL%NOTFOUND THEN 
        RETURN 'Controller Id does not exist';
    ELSE 
        RETURN 'Assigned airspace was successfully updated';
        COMMIT;
    END IF;
END;
/