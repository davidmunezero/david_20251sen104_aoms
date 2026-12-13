-- DAVID MUNEZERO, 20251SEN104, GROUP B, AOMS

-- Test 1: Valid department update (should succeed)
BEGIN
    DBMS_OUTPUT.PUT_LINE(
        update_staff_dept(270, 'Ops')
    );
END;
/

-- Test 2: NULL department (should fail)
BEGIN
    DBMS_OUTPUT.PUT_LINE(
        update_staff_dept(270, NULL)
    );
END;
/

-- Test 3: Nonexistent staff ID (should fail)
BEGIN
    DBMS_OUTPUT.PUT_LINE(
        update_staff_dept(99999, 'Ops')
    );
END;
/

-- Test 4: NULL staff ID
BEGIN
    DBMS_OUTPUT.PUT_LINE(
        update_staff_dept(NULL, 'Finance')
    );
END;
/
