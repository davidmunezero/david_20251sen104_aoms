-- DAVID MUNEZERO, 20251SEN104, GROUP B, AOMS

CREATE OR REPLACE FUNCTION update_runway_identifier (
    p_runway_id IN runway.runway_id%TYPE, 
    p_new_identifier IN runway.identifier%TYPE
) RETURN VARCHAR2 AS 

v_count NUMBER;

BEGIN
    IF p_new_identifier IS NULL THEN
        RETURN 'New identifier Cannot Be Null';
    END IF;

    -- if identifier is not unique
    SELECT COUNT(*) INTO v_count FROM runway WHERE identifier = p_new_identifier;

    IF v_count > 0 THEN 
        RETURN 'Runway identifier must be unique';
    END IF; 

    UPDATE runway SET identifier = p_new_identifier
    WHERE runway_id = p_runway_id;

    IF SQL%NOTFOUND THEN 
        RETURN 'Runway Id does not exist';
    ELSE 
        RETURN 'Runway identifier was successfully updated';
        COMMIT;
    END IF;
END;
/