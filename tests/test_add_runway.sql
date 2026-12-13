-- DAVID MUNEZERO, 20251SEN104, GROUP B, AOMS

-- Test 1: Valid runway (should succeed)
BEGIN
    add_runway(31, 'RWY-01', 3000, 45, 'Asphalt', 'MIRL', 3000);
END;
/

-- Test 2: Shape length must be greater than zero (should fail)
BEGIN
    add_runway(32, 'RWY-02', 3000, 45, 'Asphalt', 'MIRL', 0);
END;
/

-- Test 3: Shape length must not be negative (should fail)
BEGIN
    add_runway(33, 'RWY-03', 3000, 45, 'Asphalt', 'MIRL', -100);
END;
/

-- Test 4: Runway identifier must be unique (should fail)
BEGIN
    add_runway(1, '14/32L', 3500, 50, 'Concrete', 'MIRL', 3500);
END;
/

-- Test 5: NULL runway ID
BEGIN
    add_runway(NULL, 'RWY-03', 3000, 45, 'Asphalt', 'MIRL', 3000);
END;
/

-- Test 6: NULL identifier
BEGIN
    add_runway(3, NULL, 3000, 45, 'Asphalt', 'MIRL', 3000);
END;
/

-- Test 7: NULL length
BEGIN
    add_runway(3, 'RWY-03', NULL, 45, 'Asphalt', 'MIRL', 3000);
END;
/

-- Test 8: NULL width
BEGIN
    add_runway(3, 'RWY-03', 3000, NULL, 'Asphalt', 'MIRL', 3000);
END;
/

-- Test 9: NULL surface type
BEGIN
    add_runway(3, 'RWY-03', 3000, 45, NULL,  'MIRL', 3000);
END;
/