-- DAVID MUNEZERO, 20251SEN104, GROUP B, AOMS

-- Test 1: Valid identifier update (should succeed)
BEGIN
    DBMS_OUTPUT.PUT_LINE(
        update_runway_identifier(10, 'RWY-03')
    );
END;
/

-- Test 2: NULL new identifier (should fail)
BEGIN
    DBMS_OUTPUT.PUT_LINE(
        update_runway_identifier(10, NULL)
    );
END;
/

-- Test 3: Duplicate runway identifier (should fail)
BEGIN
    DBMS_OUTPUT.PUT_LINE(
        update_runway_identifier(10, '14/32L')
    );
END;
/

-- Test 4: Nonexistent runway ID (should fail)
BEGIN
    DBMS_OUTPUT.PUT_LINE(
        update_runway_identifier(99999, 'RWY-99')
    );
END;
/

-- Test 5: NULL runway ID
BEGIN
    DBMS_OUTPUT.PUT_LINE(
        update_runway_identifier(NULL, 'RWY-99')
    );
END;
/