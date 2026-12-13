-- DAVID MUNEZERO, 20251SEN104, GROUP B, AOMS

CREATE OR REPLACE PROCEDURE add_runway (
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
END;
/