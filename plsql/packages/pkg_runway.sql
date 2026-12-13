-- DAVID MUNEZERO, 20251SEN104, GROUP B, AOMS

-- Package spec
CREATE OR REPLACE PACKAGE pkg_runway IS 

    PROCEDURE add_runway (
        p_runway_id    IN runway.runway_id%TYPE,
        p_identifier   IN runway.identifier%TYPE,
        p_length       IN runway.length%TYPE,
        p_width        IN runway.width%TYPE,
        p_surface_type IN runway.surface_type%TYPE,
        p_edge_light   IN runway.edge_light%TYPE,
        p_shape_length IN runway.shape_length%TYPE
    );

    FUNCTION update_runway_identifier (
        p_runway_id IN runway.runway_id%TYPE, 
        p_new_identifier IN runway.identifier%TYPE
    ) RETURN VARCHAR2;

    PROCEDURE delete_runway (p_runway_id IN INT);
END;
/

-- Package body
CREATE OR REPLACE PACKAGE BODY pkg_runway IS 

    PROCEDURE add_runway (
        p_runway_id    IN runway.runway_id%TYPE,
        p_identifier   IN runway.identifier%TYPE,
        p_length       IN runway.length%TYPE,
        p_width        IN runway.width%TYPE,
        p_surface_type IN runway.surface_type%TYPE,
        p_edge_light   IN runway.edge_light%TYPE,
        p_shape_length IN runway.shape_length%TYPE
    ) AS
    v_count NUMBER;
    BEGIN
        -- validate input 
        IF p_runway_id IS NULL THEN
            RAISE_APPLICATION_ERROR(-20001, 'Runway ID cannot be null');
        END IF;

        IF p_identifier IS NULL THEN
            RAISE_APPLICATION_ERROR(-20002, 'Runway identifier cannot be null');
        END IF;

        IF p_length IS NULL THEN
            RAISE_APPLICATION_ERROR(-20003, 'Runway length cannot be null');
        END IF;

        IF p_width IS NULL THEN
            RAISE_APPLICATION_ERROR(-20004, 'Runway width cannot be null');
        END IF;

        IF p_surface_type IS NULL THEN
            RAISE_APPLICATION_ERROR(-20005, 'Runway surface type cannot be null');
        END IF;

        -- Validate runway dimensions
        IF p_length <= 0 THEN
            RAISE_APPLICATION_ERROR(-20006, 'Runway length must be greater than zero');
        END IF;

        IF p_width <= 0 THEN
            RAISE_APPLICATION_ERROR(-20007, 'Runway width must be greater than zero');
        END IF;

        IF p_shape_length <= 0 THEN 
            RAISE_APPLICATION_ERROR(-20008, 'Runway shape length must be greater than zero');
        END IF;

        -- validate runway identifier uniqueness 
        SELECT COUNT(*) INTO v_count FROM runway WHERE identifier = p_identifier;

        -- if identifier is not unique
        IF v_count > 0 THEN 
            RAISE_APPLICATION_ERROR(-20009, 'Runway identifier must be unique');
        END IF; 

        -- after validation, insert runway
        INSERT INTO runway (
            runway_id,
            identifier,
            length,
            width,
            surface_type, 
            edge_light,
            shape_length
        )
        VALUES (
            p_runway_id,
            p_identifier,
            p_length,
            p_width,
            p_surface_type, 
            p_edge_light,
            p_shape_length
        );

        COMMIT;
        DBMS_OUTPUT.PUT_LINE('Runway successfully added!');

    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            DBMS_OUTPUT.PUT_LINE('Runway ID already exists');
            ROLLBACK;
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
            ROLLBACK;
    END add_runway;

    FUNCTION update_runway_identifier (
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
    END update_runway_identifier;

    PROCEDURE delete_runway (p_runway_id IN INT) AS
    BEGIN
        IF p_runway_id IS NULL THEN 
            RAISE_APPLICATION_ERROR(-20001, 'Runway ID cannot be null');
        END IF;

        DELETE FROM runway WHERE runway_id = p_runway_id;

        IF SQL%FOUND THEN 
            DBMS_OUTPUT.PUT_LINE('Runway successfully deleted');
            COMMIT;
        ELSE 
            RAISE NO_DATA_FOUND;
        END IF;
        
    EXCEPTION
        WHEN NO_DATA_FOUND THEN 
            DBMS_OUTPUT.PUT_LINE('No runway record was found!');
            ROLLBACK;

        WHEN OTHERS THEN 
            DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
            ROLLBACK;
    END delete_runway;

END;
/