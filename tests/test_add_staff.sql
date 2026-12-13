-- DAVID MUNEZERO, 20251SEN104, GROUP B, AOMS

-- TEST 1: Valid staff insertion
BEGIN
    add_staff(900, 'John Doe', 'Ops', 'Terminal 1', 'A1',
        'Yes', 'English', DATE '2026-01-15', 'Staff',
        DATE '2026-12-12', DATE '2026-12-12' + INTERVAL '8' HOUR,
        NULL);
END;
/
-- Output: Staff member successfully added!

-- TEST 2: NULL staff ID
BEGIN
    add_staff(NULL, 'John Doe', 'Ops', 'Terminal 1', 'A1',
        'Yes', 'English', DATE '2026-01-15', 'Staff',
        NULL, NULL, NULL);
END;
/
-- Output: Staff ID cannot be null

-- TEST 3: NULL name
BEGIN
    add_staff(9002, NULL, 'Ops', 'Terminal 1', 'A1',
        'Yes', 'English', DATE '2026-01-15', 'Staff',
        NULL, NULL, NULL);
END;
/
-- Output: Staff name cannot be null

-- TEST 4: NULL works overtime
BEGIN
    add_staff(9002, 'John Doe', 'Ops', 'Terminal 1', 'A1',
        NULL, 'English', DATE '2026-01-15', 'Staff',
        NULL, NULL, NULL);
END;
/
-- Output: Works overtime cannot be null

-- TEST 5: NULL language
BEGIN
    add_staff(9002, 'John Doe', 'Ops', 'Terminal 1', 'A1',
        'Yes', NULL, DATE '2026-01-15', 'Staff',
        NULL, NULL, NULL);
END;
/
-- Output: Language cannot be null

-- TEST 6: NULL role
BEGIN
    add_staff(9002, 'John Doe', 'Ops', 'Terminal 1', 'A1',
        'Yes', 'English', DATE '2026-01-15', NULL,
        NULL, NULL, NULL);
END;
/
-- Output: Staff role cannot be null

-- TEST 7: Invalid overtime value
BEGIN
    add_staff(9002, 'John Doe', 'Ops', 'Terminal 1', 'A1',
        'Sometimes', 'English', DATE '2026-01-15', 'Staff',
        NULL, NULL, NULL);
END;
/
-- Output: Works overtime must be 'Yes' or 'No'

-- TEST 8: Shift start later than shift end
BEGIN
    add_staff(9002, 'John Doe', 'Ops', 'Terminal 1', 'A1',
        'Yes', 'English', DATE '2026-01-15', 'Staff',
        DATE '2026-12-12' + INTERVAL '16' HOUR,
        DATE '2026-12-12' + INTERVAL '8' HOUR,
        NULL);
END;
/
-- Output: Shift start must be earlier than shift end

-- TEST 9: Nonexistent supervisor ID
BEGIN
    add_staff(9002, 'John Doe', 'Ops', 'Terminal 1', 'A1',
        'Yes', 'English', DATE '2026-01-15', 'Staff',
        NULL, NULL, 9999);
END;
/
-- Output: Supervisor ID does not exist

-- TEST 10: Duplicate staff ID
BEGIN
    add_staff(270, 'Jane Doe', 'Ops', 'Terminal 1', 'A2',
        'No', 'French', DATE '2026-02-01', 'Staff',
        NULL, NULL, NULL);
END;
/
-- Output: Staff ID already exists