-- DAVID MUNEZERO, 20251SEN104, GROUP B, AOMS

-- Test 1: Valid maintenance record
BEGIN
    add_maintenance(501, 'Repair', SYSDATE, SYSDATE + 1,
                    3, 'Engine fault', 'No', 2, 106, 6);
END;
/
-- Test 2: NULL maintenance ID
BEGIN
    add_maintenance(NULL, 'Repair', SYSDATE, SYSDATE + 1,
                    3, 'Engine fault', 'No', 2, 106, 6);
END;
/

-- Test 3: NULL maintenance type
BEGIN
    add_maintenance(502, NULL, SYSDATE, SYSDATE + 1,
                    3, 'Engine fault', 'No', 2, 106, 6);
END;
/

-- Test 4: NULL start time
BEGIN
    add_maintenance(503, 'Repair', NULL, SYSDATE + 1,
                    3, 'Engine fault', 'No', 2, 106, 6);
END;
/

-- Test 5: NULL end time
BEGIN
    add_maintenance(504, 'Repair', SYSDATE, NULL,
                    3, 'Engine fault', 'No', 2, 106, 6);
END;
/

-- Test 6: NULL priority
BEGIN
    add_maintenance(505, 'Repair', SYSDATE, SYSDATE + 1,
                    NULL, 'Engine fault', 'No', 2, 106, 6);
END;
/

-- Test 7: NULL fault type
BEGIN
    add_maintenance(506, 'Repair', SYSDATE, SYSDATE + 1,
                    3, NULL, 'No', 2, 106, 6);
END;
/

-- Test 8: NULL completion status
BEGIN
    add_maintenance(507, 'Repair', SYSDATE, SYSDATE + 1,
                    3, 'Engine fault', NULL, 2, 106, 6);
END;
/

-- Test 9: NULL equipment ID
BEGIN
    add_maintenance(508, 'Repair', SYSDATE, SYSDATE + 1,
                    3, 'Engine fault', 'No', NULL, 106, 6);
END;
/

-- Test 10: NULL technician ID
BEGIN
    add_maintenance(509, 'Repair', SYSDATE, SYSDATE + 1,
                    3, 'Engine fault', 'No', 2, NULL, 6);
END;
/

-- Test 11: NULL approving manager
BEGIN
    add_maintenance(510, 'Repair', SYSDATE, SYSDATE + 1,
                    3, 'Engine fault', 'No', 2, 106, NULL);
END;
/

-- Test 12: Priority below minimum
BEGIN
    add_maintenance(511, 'Repair', SYSDATE, SYSDATE + 1,
                    0, 'Engine fault', 'No', 2, 106, 6);
END;
/

-- Test 13: Priority above maximum
BEGIN
    add_maintenance(512, 'Repair', SYSDATE, SYSDATE + 1,
                    6, 'Engine fault', 'No', 2, 106, 6);
END;
/

-- Test 14: Invalid completion status
BEGIN
    add_maintenance(513, 'Repair', SYSDATE, SYSDATE + 1,
                    3, 'Engine fault', 'Pending', 2, 106, 6);
END;
/

-- Test 15: Nonexistent equipment ID
BEGIN
    add_maintenance(514, 'Repair', SYSDATE, SYSDATE + 1,
                    3, 'Engine fault', 'No', 99999, 106, 6);
END;
/

-- Test 16: Nonexistent technician ID
BEGIN
    add_maintenance(515, 'Repair', SYSDATE, SYSDATE + 1,
                    3, 'Engine fault', 'No', 2, 99999, 6);
END;
/

-- Test 17: Nonexistent approving manager
BEGIN
    add_maintenance(516, 'Repair', SYSDATE, SYSDATE + 1,
                    3, 'Engine fault', 'No', 2, 106, 99999);
END;
/

-- Test 18: Start time equals end time
BEGIN
    add_maintenance(517, 'Repair', SYSDATE, SYSDATE,
                    3, 'Engine fault', 'No', 2, 106, 6);
END;
/

-- Test 19: Start time later than end time
BEGIN
    add_maintenance(518, 'Repair', SYSDATE + 2, SYSDATE + 1,
                    3, 'Engine fault', 'No', 2, 106, 6);
END;
/

-- Test 20: Duplicate maintenance ID
BEGIN
    add_maintenance(501, 'Inspection', SYSDATE, SYSDATE + 1,
                    2, 'Routine inspection', 'No', 2, 106, 6);
END;
/