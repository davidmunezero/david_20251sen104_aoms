-- DAVID MUNEZERO, 20251SEN104, GROUP B, AOMS

-- Test 1: Valid equipment ID and new status (should succeed)
BEGIN
    DBMS_OUTPUT.PUT_LINE(
        update_equipment_status(2, 'Serviceable')
    );
    -- Output: Equipment status was successfully updated | status went from 'active' to 'Serviceable'
END;
/

-- Test 2: NULL new status (should return error message)
BEGIN
    DBMS_OUTPUT.PUT_LINE(
        update_equipment_status(1, NULL)
    );
    -- Output: New Status Cannot Be Null
END;
/

-- Test 3: Nonexistent equipment ID (should return error message)
BEGIN
    DBMS_OUTPUT.PUT_LINE(
        update_equipment_status(99999, 'Unserviceable')
    );
    -- Output: Equipment Id does not exist
END;
/