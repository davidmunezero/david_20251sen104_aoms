-- Test 1: Valid airspace update (should succeed)
BEGIN
    DBMS_OUTPUT.PUT_LINE(
        update_atc_assigned_airspace(2, 'G')
    );
END;
/

-- Test 2: NULL assigned airspace (should fail)
BEGIN
    DBMS_OUTPUT.PUT_LINE(
        update_atc_assigned_airspace(2, NULL)
    );
END;
/

-- Test 3: Nonexistent controller ID (should fail)
BEGIN
    DBMS_OUTPUT.PUT_LINE(
        update_atc_assigned_airspace(99999, 'B')
    );
END;
/

-- Test 4: NULL controller ID (should fail)
BEGIN
    DBMS_OUTPUT.PUT_LINE(
        update_atc_assigned_airspace(NULL, 'C')
    );
END;
/
