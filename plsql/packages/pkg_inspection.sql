-- DAVID MUNEZERO, 20251SEN104, GROUP B, AOMS

-- Package specification
CREATE OR REPLACE PACKAGE pkg_inspection IS

    PROCEDURE add_inspection (
        p_inspector_ide    IN inspection.inspector_ide%TYPE,  
        p_inspection_date IN inspection.inspection_date%TYPE,
        p_equipment_id    IN inspection.equipment_id%TYPE,
        p_inspector_org   IN inspection.inspector_org%TYPE,
        p_result          IN inspection.result%TYPE
    );

END;
/
-- Package body
CREATE OR REPLACE PACKAGE BODY pkg_inspection IS 

    PROCEDURE add_inspection (
        p_inspector_ide    IN inspection.inspector_ide%TYPE,  
        p_inspection_date IN inspection.inspection_date%TYPE,
        p_equipment_id    IN inspection.equipment_id%TYPE,
        p_inspector_org   IN inspection.inspector_org%TYPE,
        p_result          IN inspection.result%TYPE
    ) AS
    v_count NUMBER; 

    BEGIN
        -- validate input
        IF p_inspector_ide IS NULL THEN
            RAISE_APPLICATION_ERROR(-20001, 'Inspector identifier cannot be null');
        END IF;
        IF p_inspection_date IS NULL THEN
            RAISE_APPLICATION_ERROR(-20002, 'Inspection date cannot be null');
        END IF;
        IF p_equipment_id IS NULL THEN
            RAISE_APPLICATION_ERROR(-20003, 'Equipment ID cannot be null');
        END IF;

        -- check inspection date
        IF p_inspection_date > SYSDATE THEN
            RAISE_APPLICATION_ERROR(-20004, 'Inspection date cannot be in the future');
        END IF; 

        -- check whether equipment exists
        SELECT COUNT(*) INTO v_count FROM equipment WHERE equipment_id = p_equipment_id;

        IF v_count = 0 THEN 
            RAISE_APPLICATION_ERROR(-20005, 'Equipment ID does not exist');
        END IF;

        -- add inspection
        INSERT INTO inspection (inspector_ide, inspection_date, equipment_id, inspector_org, result)
        VALUES (p_inspector_ide, p_inspection_date, p_equipment_id, p_inspector_org, p_result);

        DBMS_OUTPUT.PUT_LINE('Inspection record successfully added!');
        COMMIT;

    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            DBMS_OUTPUT.PUT_LINE('Combination of Inspection ID, Date, and Equipment ID already exists');
            ROLLBACK;
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
            ROLLBACK;
    END add_inspection;

END;
/