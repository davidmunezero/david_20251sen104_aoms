-- DAVID MUNEZERO, 20251SEN104, GROUP B, AOMS

-- Package spec
CREATE OR REPLACE PACKAGE pkg_staff IS 

    PROCEDURE add_staff (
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
    );

    PROCEDURE add_atc (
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
    );

    PROCEDURE delete_staff (p_staff_id IN INT);
    PROCEDURE calculate_pay;
    FUNCTION update_staff_dept (
        p_staff_id IN staff.staff_id%TYPE, 
        p_new_dept IN staff.department%TYPE
    ) RETURN VARCHAR2;

    FUNCTION update_atc_assigned_airspace (
        p_controller_id IN atc.controller_id%TYPE, 
        p_new_airspace IN atc.assigned_space%TYPE
    ) RETURN VARCHAR2;

END;
/

-- Package body
CREATE OR REPLACE PACKAGE BODY pkg_staff IS 

    PROCEDURE add_staff (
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
    END add_staff;

    PROCEDURE add_atc (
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
    END add_atc;

    PROCEDURE delete_staff (p_staff_id IN INT) AS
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
    END delete_staff;

    PROCEDURE calculate_pay AS 
    v_count NUMBER;
    v_pay NUMBER;
    -- define explicit cursor 
        CURSOR staff_cursor IS 
            SELECT staff_id, name, role, works_overtime FROM staff;
    BEGIN 
        FOR staff_rec IN staff_cursor LOOP
            v_count := v_count + 1;

            -- base pay
            v_pay := 40000;

            CASE LOWER(staff_rec.role)
            WHEN 'manager' THEN 
                -- 18% increase
                v_pay := (v_pay * 1.18);
            WHEN 'technician' THEN 
                -- 15% increase
                v_pay := (v_pay * 1.15);
            WHEN 'atc' THEN 
                -- 12% increase
                v_pay := (v_pay * 1.12);
            ELSE 
                -- no increase
                NULL; 
            END CASE;
            
            IF LOWER(staff_rec.works_overtime) = 'yes' THEN 
                -- overtime bonus: 10%
                v_pay := v_pay * 1.10;
            END IF; 

            -- display pay for the current staff member
            DBMS_OUTPUT.PUT_LINE(staff_rec.role || ' ' || staff_rec.name || ' gets paid ' || v_pay);
        END LOOP;
        
        IF v_count = 0 THEN 
            RAISE NO_DATA_FOUND;
        END IF; 

    EXCEPTION 
        WHEN NO_DATA_FOUND THEN 
            DBMS_OUTPUT.PUT_LINE('No rows from staff table were fetched');

    END calculate_pay;

    FUNCTION update_staff_dept (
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
    END update_staff_dept;

    FUNCTION update_atc_assigned_airspace (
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
    END update_atc_assigned_airspace;
END;
/