-- DAVID MUNEZERO, 20251SEN104, GROUP B, AOMS

-- Package specification
CREATE OR REPLACE PACKAGE pkg_equipment IS 

    PROCEDURE add_equipment (
        p_equipment_id IN equipment.equipment_id%TYPE,
        p_name IN equipment.name%TYPE, 
        p_category IN equipment.category%TYPE, 
        p_location IN equipment.location%TYPE, 
        p_status IN equipment.status%TYPE, 
        p_last_inspection IN equipment.last_inspection%TYPE, 
        p_details IN equipment.details%TYPE
    );

    PROCEDURE delete_equipment (p_equipment_id IN INT);

    FUNCTION update_equipment_status (
        p_equipment_id IN equipment.equipment_id%TYPE, 
        p_new_status IN equipment.status%TYPE
    ) RETURN VARCHAR2;

END pkg_equipment;
/

-- Package body
CREATE OR REPLACE PACKAGE BODY pkg_equipment IS

    PROCEDURE add_equipment (
        p_equipment_id IN equipment.equipment_id%TYPE,
        p_name IN equipment.name%TYPE, 
        p_category IN equipment.category%TYPE, 
        p_location IN equipment.location%TYPE, 
        p_status IN equipment.status%TYPE, 
        p_last_inspection IN equipment.last_inspection%TYPE, 
        p_details IN equipment.details%TYPE
    ) AS 
    BEGIN 
        -- perform input validation
        IF p_equipment_id IS NULL THEN
            RAISE_APPLICATION_ERROR(-20001, 'Equipment ID cannot be null');
        END IF;

        IF p_name IS NULL THEN 
            RAISE_APPLICATION_ERROR(-20002, 'Equipment name cannot be null');
        END IF; 

        IF p_category IS NULL THEN 
            RAISE_APPLICATION_ERROR(-20003, 'Equipment category cannot be null');
        END IF; 

        IF p_location IS NULL THEN 
            RAISE_APPLICATION_ERROR(-20004, 'Equipment location cannot be null');
        END IF;     

        IF p_status IS NULL THEN 
            RAISE_APPLICATION_ERROR(-20005, 'Equipment status cannot be null');
        END IF; 

        IF p_last_inspection > SYSDATE THEN 
            RAISE_APPLICATION_ERROR(-20006, 'Last inspection cannot be in the future');
        END IF; 

        -- add equipment
        INSERT INTO equipment (equipment_id, name, category, location, status, last_inspection, details)
        VALUES (p_equipment_id, p_name, p_category, p_location, p_status, p_last_inspection, p_details);
        DBMS_OUTPUT.PUT_LINE('Equipment successfully added!');
        COMMIT;

    EXCEPTION 
        WHEN DUP_VAL_ON_INDEX THEN
            DBMS_OUTPUT.PUT_LINE('Equipment ID already exists');
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
            ROLLBACK;

    END add_equipment; 

    PROCEDURE delete_equipment (p_equipment_id IN INT) AS
        BEGIN
            IF p_equipment_id IS NULL THEN 
                RAISE_APPLICATION_ERROR(-20001, 'Equipment ID cannot be null');
            END IF;

            DELETE FROM equipment WHERE equipment_id = p_equipment_id;

            IF SQL%FOUND THEN 
                DBMS_OUTPUT.PUT_LINE('Equipment successfully deleted');
                COMMIT;
            ELSE 
                RAISE NO_DATA_FOUND;
            END IF;
        
        EXCEPTION
            WHEN NO_DATA_FOUND THEN 
                DBMS_OUTPUT.PUT_LINE('No equipment record was found!');
                ROLLBACK;

            WHEN OTHERS THEN 
                DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
                ROLLBACK;
        END delete_equipment;

    FUNCTION update_equipment_status (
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
        END update_equipment_status;

END pkg_equipment;
/