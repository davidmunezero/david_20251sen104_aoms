-- DAVID MUNEZERO, 20251SEN104, GROUP B, AOMS

-- Test 1: Valid controller
BEGIN
    add_atc(905, 'Rolex Friedman', 'Ops', 'Terminal 1', 'A1',
        'Yes', 'English', DATE '2026-01-15', 'ATC',
        DATE '2026-12-12', DATE '2026-12-12' + INTERVAL '8' HOUR,
        NULL, 'Class Golf');
END;
/
-- Output: 

-- Test 2: Null assigned airspace
BEGIN
    add_atc(906, 'Rolex Friedman', 'Ops', 'Terminal 1', 'A1',
        'Yes', 'English', DATE '2026-01-15', 'Staff',
        DATE '2026-12-12', DATE '2026-12-12' + INTERVAL '8' HOUR,
        NULL, NULL);
END;
/
-- Output: 