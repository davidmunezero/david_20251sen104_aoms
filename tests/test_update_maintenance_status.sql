-- DAVID MUNEZERO, 20251SEN104, GROUP B, AOMS

-- Test 1: Valid update to Yes (should succeed)
BEGIN
    DBMS_OUTPUT.PUT_LINE(
        update_maintenance_status(501, 'Yes')
    );
END;
/

-- Test 2: Valid update to No (should succeed)
BEGIN
    DBMS_OUTPUT.PUT_LINE(
        update_maintenance_status(501, 'No')
    );
END;
/

-- Test 3: NULL maintenance status (should fail)
BEGIN
    DBMS_OUTPUT.PUT_LINE(
        update_maintenance_status(501, NULL)
    );
END;
/

-- Test 4: Invalid maintenance status (should fail)
BEGIN
    DBMS_OUTPUT.PUT_LINE(
        update_maintenance_status(501, 'Pending')
    );
END;
/

-- Test 5: Invalid maintenance status (should fail)
BEGIN
    DBMS_OUTPUT.PUT_LINE(
        update_maintenance_status(501, 'Completed')
    );
END;
/

-- Test 6: Nonexistent maintenance ID (should fail)
BEGIN
    DBMS_OUTPUT.PUT_LINE(
        update_maintenance_status(99999, 'Yes')
    );
END;
/

-- Test 7: NULL maintenance ID
BEGIN
    DBMS_OUTPUT.PUT_LINE(
        update_maintenance_status(NULL, 'Yes')
    );
END;
/