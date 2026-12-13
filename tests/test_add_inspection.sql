-- DAVID MUNEZERO, 20251SEN104, GROUP B, AOMS

-- Test 1: Valid inspection (should succeed)
BEGIN
    add_inspection('AOX', SYSDATE - 5, 2, 'RCAA', 'Passed');
END;
/

-- Test 2: NULL inspector identifier (should fail)
BEGIN
    add_inspection(NULL, SYSDATE - 2, 2, 'RCAA', 'Passed');
END;
/

-- Test 3: NULL inspection date (should fail)
BEGIN
    add_inspection('AOX', NULL, 2, 'RCAA', 'Passed');
END;
/

-- Test 4: NULL equipment ID (should fail)
BEGIN
    add_inspection('AOX', SYSDATE - 2, NULL, 'RCAA', 'Passed');
END;
/

-- Test 5: Future inspection date (should fail)
BEGIN
    add_inspection('AOX', SYSDATE + 5, 2, 'RCAA', 'Passed');
END;
/

-- Test 6: Nonexistent equipment ID (should fail)
BEGIN
    add_inspection('AOX', SYSDATE - 2, 99999, 'RCAA', 'Passed');
END;
/

-- Test 7: Duplicate inspection (should trigger DUP_VAL_ON_INDEX)
BEGIN
    add_inspection('AOX', SYSDATE - 5, 2, 'RCAA', 'Test Passed');
END;
/

-- Test 8: NULL result (should fail since result cannot be null)
BEGIN
    add_inspection('AOX', SYSDATE - 2, 2, 'RCAA', NULL);
END;
/