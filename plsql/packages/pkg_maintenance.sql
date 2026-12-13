-- DAVID MUNEZERO, 20251SEN104, GROUP B, AOMS

-- Package spec
CREATE OR REPLACE PACKAGE pkg_maintenance IS 

    PROCEDURE add_maintenance (
        p_maintenance_id   IN maintenance.maintenance_id%TYPE,
        p_maintenance_type IN maintenance.maintenance_type%TYPE,
        p_start_time       IN maintenance.start_time%TYPE,
        p_end_time         IN maintenance.end_time%TYPE,
        p_priority         IN maintenance.priority%TYPE,
        p_fault_type       IN maintenance.fault_type%TYPE,
        p_is_completed     IN maintenance.is_completed%TYPE,
        p_equipment_id     IN maintenance.equipment_id%TYPE,
        p_technician_id    IN maintenance.technician_id%TYPE,
        p_approved_by      IN maintenance.approved_by%TYPE
    );

    FUNCTION update_maintenance_status (
        p_maintenance_id IN maintenance.maintenance_id%TYPE, 
        p_new_status IN maintenance.is_completed%TYPE
    ) RETURN VARCHAR2;

    PROCEDURE delete_maintenance (p_maintenance_id IN INT);

END;
/

-- Package body
CREATE OR REPLACE PACKAGE BODY pkg_maintenance IS 

    PROCEDURE add_maintenance (
        p_maintenance_id   IN maintenance.maintenance_id%TYPE,
        p_maintenance_type IN maintenance.maintenance_type%TYPE,
        p_start_time       IN maintenance.start_time%TYPE,
        p_end_time         IN maintenance.end_time%TYPE,
        p_priority         IN maintenance.priority%TYPE,
        p_fault_type       IN maintenance.fault_type%TYPE,
        p_is_completed     IN maintenance.is_completed%TYPE,
        p_equipment_id     IN maintenance.equipment_id%TYPE,
        p_technician_id    IN maintenance.technician_id%TYPE,
        p_approved_by      IN maintenance.approved_by%TYPE
    ) AS
    v_count NUMBER;

    BEGIN
        -- Validate required columns
        IF p_maintenance_id IS NULL THEN
            RAISE_APPLICATION_ERROR(-20001, 'Maintenance ID cannot be null');
        END IF;

        IF p_maintenance_type IS NULL THEN
            RAISE_APPLICATION_ERROR(-20002, 'Maintenance type cannot be null');
        END IF;

        IF p_start_time IS NULL THEN
            RAISE_APPLICATION_ERROR(-20003, 'Start time cannot be null');
        END IF;

        IF p_end_time IS NULL THEN
            RAISE_APPLICATION_ERROR(-20004, 'End time cannot be null');
        END IF;

        IF p_priority IS NULL THEN
            RAISE_APPLICATION_ERROR(-20005, 'Priority cannot be null');
        END IF;

        IF p_fault_type IS NULL THEN
            RAISE_APPLICATION_ERROR(-20006, 'Fault type cannot be null');
        END IF;

        IF p_is_completed IS NULL THEN
            RAISE_APPLICATION_ERROR(-20007, 'Completion status cannot be null');
        END IF;

        IF p_equipment_id IS NULL THEN
            RAISE_APPLICATION_ERROR(-20008, 'Equipment ID cannot be null');
        END IF;

        IF p_technician_id IS NULL THEN
            RAISE_APPLICATION_ERROR(-20009, 'Technician ID cannot be null');
        END IF;

        IF p_approved_by IS NULL THEN
            RAISE_APPLICATION_ERROR(-20010, 'Approved by cannot be null');
        END IF;

        -- Validate priority
        IF p_priority < 1 OR p_priority > 5 THEN
            RAISE_APPLICATION_ERROR(-20011, 'Priority must be between 1 and 5');
        END IF;

        -- Validate completion status
        IF LOWER(p_is_completed) NOT IN ('yes', 'no') THEN
            RAISE_APPLICATION_ERROR(-20012, 'Completion status must be ''Yes'' or ''No'' ');
        END IF;

        -- Validate maintenance time
        IF p_start_time >= p_end_time THEN
            RAISE_APPLICATION_ERROR(-20013, 'Start time must be earlier than end time');
        END IF;

        -- Validate equipment ID
        SELECT COUNT(*) INTO v_count FROM equipment WHERE equipment_id = p_equipment_id;

        IF v_count = 0 THEN
            RAISE_APPLICATION_ERROR(-20014, 'Equipment ID does not exist');
        END IF;

        -- Validate technician ID
        SELECT COUNT(*) INTO v_count FROM technician WHERE technician_id = p_technician_id;

        IF v_count = 0 THEN
            RAISE_APPLICATION_ERROR(-20015, 'Technician ID does not exist');
        END IF;

        -- Validate manager ID
        SELECT COUNT(*) INTO v_count FROM manager WHERE manager_id = p_approved_by;

        IF v_count = 0 THEN
            RAISE_APPLICATION_ERROR(-20016, 'Approving manager does not exist');
        END IF;

        -- Insert maintenance record
        INSERT INTO maintenance (
            maintenance_id,
            maintenance_type,
            start_time,
            end_time,
            priority,
            fault_type,
            is_completed,
            equipment_id,
            technician_id,
            approved_by
        )
        VALUES (
            p_maintenance_id,
            p_maintenance_type,
            p_start_time,
            p_end_time,
            p_priority,
            p_fault_type,
            p_is_completed,
            p_equipment_id,
            p_technician_id,
            p_approved_by
        );

        DBMS_OUTPUT.PUT_LINE('Maintenance record successfully added!');
        COMMIT;
        
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            DBMS_OUTPUT.PUT_LINE('Maintenance ID already exists');
            ROLLBACK;
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
            ROLLBACK;
    END add_maintenance;

    FUNCTION update_maintenance_status (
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
    END update_maintenance_status;

    PROCEDURE delete_maintenance (p_maintenance_id IN INT) AS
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
    END delete_maintenance;
END;
/