-- DAVID MUNEZERO, 20251SEN104, GROUP B, AOMS

-- valid equipment
BEGIN
    add_equipment(179,
        'Aircraft Tug',
        'GSE',
        'Hangar A',
        'Serviceable',
        DATE '2026-12-01',
        'Used for aircraft towing'
    );
END;
/
-- Output: Equipment successfully added!

-- Invalid: NULL equipment ID
BEGIN 
    add_equipment(NULL,
        'Aircraft Tug',
        'GSE',
        'Hangar A',
        'Serviceable',
        DATE '2026-12-01',
        'Test'
    );
END;
/
-- Output: Error: ORA-20001: Equipment ID cannot be null

-- Invalid: NULL equipment name

BEGIN
    add_equipment(180,
        NULL,
        'GSE',
        'Hangar A',
        'Serviceable',
        DATE '2026-12-01',
        'Test'
    );
END;
/
-- Output: Error: ORA-20002: Equipment name cannot be null

-- Invalid: NULL equipment category
BEGIN
    add_equipment(180,
        'Aircraft Tug',
        NULL,
        'Hangar A',
        'Serviceable',
        DATE '2026-12-01',
        'Test'
    );
END;
/
-- Output: Error: ORA-20003: Equipment category cannot be null

-- Invalid: NULL equipment location

BEGIN 
     add_equipment(180,
        'Aircraft Tug',
        'GSE',
        NULL,
        'Serviceable',
        DATE '2026-12-01',
        'Test'
    );
END;
/
-- Output: Error: ORA-20004: Equipment location cannot be null

-- Invalid: NULL equipment status
BEGIN
    add_equipment(180,
        'Aircraft Tug',
        'GSE',
        'Hangar A',
        NULL,
        DATE '2026-12-01',
        'Test'
    );
END;
/
-- Output: Error: ORA-20005: Equipment status cannot be null
 
-- Invalid: Future equipment last_inspection date
BEGIN 
     add_equipment(180,
        'Aircraft Tug',
        'GSE',
        'Hangar A',
        'Serviceable',
        SYSDATE + INTERVAL '5' DAY,
        'Test'
    );
END;
/
-- Output: Error: ORA-20006: Last inspection cannot be in the future

-- Invalid: Duplicate equipment ID
BEGIN 
     add_equipment(2,
        'Another Aircraft Tug',
        'GSE',
        'Hangar B',
        'Serviceable',
        DATE '2026-12-01',
        'Duplicate ID test'
    );
END;
/
-- Output: Equipment ID already exists