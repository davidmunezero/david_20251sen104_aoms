-- DAVID MUNEZERO, 20251SEN104, GROUP B, AOMS

CREATE OR REPLACE PROCEDURE add_staff (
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
    p_supervisor_id  IN staff.supervisor_id%TYPE
) AS

v_count NUMBER;

BEGIN
    -- Validate required fields
    IF p_staff_id IS NULL THEN
        RAISE_APPLICATION_ERROR(-20001, 'Staff ID cannot be null');
    END IF;

    IF p_name IS NULL THEN
        RAISE_APPLICATION_ERROR(-20002, 'Staff name cannot be null');
    END IF;

    IF p_works_overtime IS NULL THEN
        RAISE_APPLICATION_ERROR(-20003, 'Works overtime cannot be null');
    END IF;

    IF p_language IS NULL THEN
        RAISE_APPLICATION_ERROR(-20004, 'Language cannot be null');
    END IF;

    IF p_role IS NULL THEN
        RAISE_APPLICATION_ERROR(-20005, 'Staff role cannot be null');
    END IF;

    -- Validate overtime value
    IF LOWER(p_works_overtime) NOT IN ('yes', 'no') THEN
        RAISE_APPLICATION_ERROR(-20006, 'Works overtime must be ''Yes'' or ''No'' ');
    END IF;

    -- Validate shift times
    IF (p_shift_start IS NOT NULL) AND (p_shift_end IS NOT NULL) AND (p_shift_start >= p_shift_end) THEN
        RAISE_APPLICATION_ERROR(-20007, 'Shift start must be earlier than shift end');
    END IF;

    -- Validate supervisor
    IF p_supervisor_id IS NOT NULL THEN
        SELECT COUNT(*) INTO v_count FROM staff WHERE staff_id = p_supervisor_id;
        IF v_count = 0 THEN
            RAISE_APPLICATION_ERROR(-20008, 'Supervisor ID does not exist');
        END IF;
    END IF;

    -- After input validation, insert staff
    INSERT INTO staff (
        staff_id,
        name,
        department, 
        terminal, 
        gate,
        works_overtime,
        language,
        hire_date,
        role,
        shift_start,
        shift_end,
        supervisor_id
    )
    VALUES (
        p_staff_id,
        p_name,
        p_department,
        p_terminal,
        p_gate,
        p_works_overtime,
        p_language,
        p_hire_date,
        p_role,
        p_shift_start,
        p_shift_end,
        p_supervisor_id
    );
    -- check role 
    CASE LOWER(p_role)
    WHEN 'manager' THEN 
        -- add to manager table 
        INSERT INTO manager (manager_id) VALUES (p_staff_id);
    WHEN 'technician' THEN 
        -- add to technician table
        INSERT INTO technician (technician_id) VALUES (p_staff_id);
    ELSE 
        NULL; -- do nothing
    END CASE;
    DBMS_OUTPUT.PUT_LINE('Staff member successfully added!');
    COMMIT;

EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        DBMS_OUTPUT.PUT_LINE('Staff ID already exists');
        RAISE; -- for caller such as atc to see error occurred
    WHEN OTHERS THEN
        RAISE;
END;
/