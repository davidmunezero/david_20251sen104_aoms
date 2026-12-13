-- DAVID MUNEZERO, 20251SEN104, GROUP B, AOMS

CREATE OR REPLACE FUNCTION update_staff_dept (
    p_staff_id IN staff.staff_id%TYPE, 
    p_new_dept IN staff.department%TYPE
) RETURN VARCHAR2 AS 

BEGIN
    IF p_new_dept IS NULL THEN
        RETURN 'New staff department cannot be Null';
    END IF;

    UPDATE staff SET department = p_new_dept
    WHERE staff_id = p_staff_id;

    IF SQL%NOTFOUND THEN 
        RETURN 'Staff Id does not exist';
    ELSE 
        RETURN 'Staff department was successfully updated';
        COMMIT;
    END IF;
END;
/