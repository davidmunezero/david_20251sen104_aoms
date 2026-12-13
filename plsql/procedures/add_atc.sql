-- DAVID MUNEZERO, 20251SEN104, GROUP B, AOMS

CREATE OR REPLACE PROCEDURE add_atc (
    p_staff_id       IN staff.staff_id%TYPE,
    p_name           IN staff.name%TYPE,
    p_department     IN staff.department%TYPE,
    p_terminal       IN staff.terminal%TYPE,
    p_gate           IN staff.gate%TYPE,
    p_works_overtime IN staff.works_overtime%TYPE,
    p_language       IN staff.language%TYPE,
    p_hire_date      IN staff.hire_date%TYPE,
    p_role           IN staff.role%TYPE,
    p_shift_start    IN staff.shift_start%TYPE,
    p_shift_end      IN staff.shift_end%TYPE,
    p_supervisor_id  IN staff.supervisor_id%TYPE,
    p_assigned_airspace IN atc.assigned_space%TYPE
) AS
BEGIN
    -- perform input validation
    IF p_assigned_airspace IS NULL THEN
        RAISE_APPLICATION_ERROR(-20001, 'Assigned airspace cannot be null');
    END IF;
    
    add_staff(p_staff_id, p_name, p_department, p_terminal,
             p_gate, p_works_overtime, p_language, p_hire_date, 
             p_role, p_shift_start, p_shift_end, p_supervisor_id);

    -- add controller to atc table
    INSERT INTO atc (controller_id, assigned_space)
    VALUES (p_staff_id, p_assigned_airspace);
    COMMIT;

EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        DBMS_OUTPUT.PUT_LINE('Staff ID already exists');
        ROLLBACK;

    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
        ROLLBACK;
END;
/