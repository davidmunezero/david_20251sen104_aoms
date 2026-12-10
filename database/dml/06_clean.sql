-- DAVID MUNEZERO, 20251SEN104, GROUP B, AOMS

-- 1. Clean staff staging table

-- removing shift_hours column
ALTER TABLE stg_staff DROP COLUMN "10_shift_hours";

-- make staff_id a surrogate key
ALTER TABLE stg_staff DROP COLUMN "0_staff_id";
ALTER TABLE stg_staff ADD staff_id INT GENERATED ALWAYS AS IDENTITY;

-- vary staff departments, roles, and works_overtime
UPDATE stg_staff
SET "2_department" =
    CASE TRUNC(DBMS_RANDOM.VALUE(1, 3))
        WHEN 1 THEN 'Ops'
        WHEN 2 THEN 'Finance'
    END;
    
UPDATE stg_staff
SET "3_role" =
    CASE TRUNC(DBMS_RANDOM.VALUE(1, 6))
        WHEN 1 THEN 'Staff'
        WHEN 2 THEN 'Manager'
        WHEN 3 THEN 'ATC'
        WHEN 4 THEN 'Technician'
        WHEN 5 THEN 'Volunteer'
    END;

UPDATE stg_staff
SET "11_works_overtime" =
    CASE TRUNC(DBMS_RANDOM.VALUE(1, 3))
        WHEN 1 THEN 'Yes'
        WHEN 2 THEN 'No'
    END;

-- Change supervisor id to correspond to manager & volunteer employees
ALTER TABLE stg_staff DROP COLUMN "9_supervisor_id";
ALTER TABLE stg_staff ADD supervisor_id INT;
BEGIN
    -- Loop through employees who are neither Managers nor Volunteers.
    FOR emp IN (
        SELECT ROWID AS rid
        FROM stg_staff
        WHERE "3_role" NOT IN ('Manager', 'Volunteer')
    )
    LOOP
        -- Update the current employee's supervisor ID.
        UPDATE stg_staff
        SET supervisor_id = (
            -- Select only one staff ID from the randomized result.
            SELECT staff_id
            FROM (
                -- Randomly shuffle Managers and Volunteers.
                SELECT staff_id
                FROM stg_staff
                WHERE "3_role" IN ('Manager', 'Volunteer')
                ORDER BY DBMS_RANDOM.VALUE
            )
            -- Return only the first randomly selected employee.
            WHERE ROWNUM = 1
        )
        -- Identify the employee currently being processed.
        WHERE ROWID = emp.rid;
    END LOOP;
END;
/
-- swap shift_start and shift_end, so the former comes for the latter
UPDATE stg_staff
SET "5_shift_start" = "6_shift_end",
    "6_shift_end"   = "5_shift_start"
WHERE "5_shift_start" > "6_shift_end";
COMMIT;

-- 2. Clean subclasses of staff

-- Insert staff IDs of Managers into stg_manager.
INSERT INTO stg_manager (manager_id)
SELECT staff_id
FROM stg_staff
WHERE "3_role" = 'Manager';

-- Insert staff IDs of ATC employees into stg_atc.
INSERT INTO stg_atc (controller_id, assigned_airspace)
SELECT
    staff_id,
    -- converts the number into its corresponding ASCII character: A, B, C, D, or E.
    CHR(TRUNC(DBMS_RANDOM.VALUE(65, 70)))
FROM stg_staff
WHERE "3_role" = 'ATC';

-- Insert staff IDs of Technicians into stg_technician.
INSERT INTO stg_technician (technician_id)
SELECT staff_id
FROM stg_staff
WHERE "3_role" = 'Technician';

-- 3. Clean equipment staging table
ALTER TABLE stg_equipments DROP COLUMN next_due;
ALTER TABLE stg_equipments DROP COLUMN notes;
ALTER TABLE stg_equipments DROP COLUMN technician;

ALTER TABLE stg_equipments DROP COLUMN asset_id;
ALTER TABLE stg_equipments ADD equipment_id INT GENERATED ALWAYS AS IDENTITY;

-- trim longest category length 
UPDATE stg_equipments 
SET category = 'GSE'
WHERE LOWER(category) = 'ground support equipment';

-- fix last_inspection date column
UPDATE stg_equipments
SET last_inspection =
    CASE
        -- 1. Format: YYYY-MM-DD
        WHEN REGEXP_LIKE(last_inspection, '^\d{4}-\d{2}-\d{2}$')
        THEN TO_CHAR(
            TO_DATE(last_inspection, 'YYYY-MM-DD'),
            'YYYY-MM-DD'
        )
        -- 2. Format: YYYYMMDD
        WHEN REGEXP_LIKE(last_inspection, '^\d{8}$')
        THEN TO_CHAR(
            TO_DATE(last_inspection, 'YYYYMMDD'),
            'YYYY-MM-DD'
        )
        -- 3. Format: MM-DD-YY
        WHEN REGEXP_LIKE(last_inspection, '^\d{2}-\d{2}-\d{2}$')
        THEN TO_CHAR(
            TO_DATE(last_inspection, 'MM-DD-RR'),
            'YYYY-MM-DD'
        )
        -- 4. Format: DD/MM/YYYY
        WHEN REGEXP_LIKE(last_inspection, '^\d{2}/\d{2}/\d{4}$')
        THEN TO_CHAR(
            TO_DATE(last_inspection, 'DD/MM/YYYY'),
            'YYYY-MM-DD'
        )
        -- 5. Format: Mon DD, YYYY
        WHEN REGEXP_LIKE(last_inspection, '^[A-Za-z]{3} \d{2}, \d{4}$')
        THEN TO_CHAR(
            TO_DATE(
                last_inspection,
                'Mon DD, YYYY',
                'NLS_DATE_LANGUAGE=English'
            ),
            'YYYY-MM-DD'
        )
        ELSE last_inspection
    END;

-- standardize status column 
UPDATE stg_equipments
SET status =
    CASE
        WHEN LOWER(TRIM(status)) IN
            ('ok', 'airworthy', 'serviceable', 'operational')
            THEN 'serviceable'

        WHEN LOWER(TRIM(status)) IN
            ('in service', 'active')
            THEN 'active'

        WHEN LOWER(TRIM(status)) IN
            ('decommissioned', 'out of service')
            THEN 'decommissioned'

        WHEN LOWER(TRIM(status)) IN
            ('maint.', 'pending repair',
             'in maintenance (c-check)', 'under maintenance')
            THEN 'under maintenance'

        WHEN LOWER(TRIM(status)) IN
            ('grounded', 'aog', 'faulty', 'u/s')
            THEN 'unserviceable'

        ELSE status
    END;

-- 4. Clean runways staging table
ALTER TABLE stg_runways DROP COLUMN airport_id;
ALTER TABLE stg_runways RENAME COLUMN objectid TO runway_id;

-- replace none with NULL 
UPDATE stg_runways
SET edge_light = NULL 
WHERE edge_light = 'None';

-- set runway lengths, width of 0 len to 0.001 to avoid violating check constraint when loading
UPDATE stg_runways 
SET runway_len = 0.01
WHERE runway_len = 0;

UPDATE stg_runways 
SET runway_wid = 0.01
WHERE runway_wid = 0;

-- 5. Clean maintenance staging table 

-- change char-based pk to a surrogate key
ALTER TABLE stg_maintenance DROP COLUMN "0_maintenance_id";
ALTER TABLE stg_maintenance ADD maintenance_id INT GENERATED ALWAYS AS IDENTITY;

-- alter equipment_id to reflect int pk in equipments staging table 
-- repeating sequence from 1 to 177 across all 400 records.
-- the equipment table: 1-30 and 32-178 (177 IDs, 31 does not exist).
UPDATE stg_maintenance m
SET "1_equipment_id" = (
    SELECT TO_CHAR(
             -- MOD(rn - 1, 177) + 1 gives a repeating position from 1 to 177
             -- Positions 1-30 map directly to IDs 1-30
             -- Positions 31-177 are shifted up by 1 to skip the missing ID 31,
             -- so they map to IDs 32-178
             CASE WHEN MOD(rn - 1, 177) + 1 >= 31
                  THEN MOD(rn - 1, 177) + 2
                  ELSE MOD(rn - 1, 177) + 1
             END)
    FROM (
        -- Give every maintenance row a sequential number (1, 2, 3, ...)
        -- based on its physical row order
        SELECT ROWID AS rid,
               ROW_NUMBER() OVER (ORDER BY ROWID) AS rn
        FROM stg_maintenance
    ) numbered
    -- Match each row being updated to its own row number via ROWID
    WHERE numbered.rid = m.ROWID
);

-- Randomly assign maintenance types.
UPDATE stg_maintenance
SET "3_maintenance_type" =
    CASE TRUNC(DBMS_RANDOM.VALUE(1, 4))
        WHEN 1 THEN 'Repair'
        WHEN 2 THEN 'Maintenance'
        WHEN 3 THEN 'Inspection'
    END;

-- Randomly assign priority levels from 2 to 5.
UPDATE stg_maintenance
SET "7_priority" = TO_CHAR(TRUNC(DBMS_RANDOM.VALUE(2, 6)));

-- Randomly assign common aircraft and ground-support equipment faults.
UPDATE stg_maintenance
SET "9_fault_type" =
    CASE TRUNC(DBMS_RANDOM.VALUE(1, 15))
        WHEN 1  THEN 'Hydraulic Leak'
        WHEN 2  THEN 'Electrical Wiring Fault'
        WHEN 3  THEN 'Engine Overheating'
        WHEN 4  THEN 'Wear and Tear'
        WHEN 5  THEN 'Brake System Fault'
        WHEN 6  THEN 'Corrosion'
        WHEN 7  THEN 'Structural Crack or Damage'
        WHEN 8  THEN 'Avionics Malfunction'
        WHEN 9  THEN 'Battery Failure'
        WHEN 10 THEN 'Fuel or Oil Leak'
        WHEN 11 THEN 'Steering System Fault'
        WHEN 12 THEN 'GPU Power Output Fault'
        WHEN 13 THEN 'Conveyor Belt Malfunction'
        WHEN 14 THEN 'Transmission/Engine Fault'
    END;

-- Randomly assign completion status.
UPDATE stg_maintenance
SET "13_is_completed" =
    CASE TRUNC(DBMS_RANDOM.VALUE(1, 3))
        WHEN 1 THEN 'Yes'
        WHEN 2 THEN 'No'
    END;

-- change the technician_id to reflect the int pk in technician staging table 
UPDATE stg_maintenance m
SET "4_technician_id" = (
    SELECT t.technician_id
    FROM (
        -- Assign a sequence number to each maintenance record.
        SELECT ROWID AS rid,
               ROW_NUMBER() OVER (ORDER BY ROWID) AS rn
        FROM stg_maintenance
    ) r
    JOIN (
        -- Store the 107 technician IDs and number them.
        SELECT ROWNUM AS seq,
               column_value AS technician_id
        -- list of numbers
        FROM TABLE(SYS.ODCINUMBERLIST(
            10, 16, 29, 33, 42, 49, 52, 54, 57, 61,
            65, 80, 94, 96, 97, 98, 106, 111, 113, 127,
            130, 134, 143, 150, 155, 163, 164, 165, 167, 172,
            181, 186, 192, 193, 197, 204, 205, 209, 210, 212,
            216, 233, 245, 253, 271, 279, 283, 292, 303, 308,
            323, 327, 329, 331, 335, 337, 342, 344, 345, 347,
            349, 361, 368, 375, 380, 387, 389, 393, 404, 407,
            410, 418, 427, 431, 438, 442, 449, 454, 455, 457,
            459, 464, 470, 472, 479, 482, 483, 485, 491, 494,
            498, 503, 507, 529, 536, 542, 556, 557, 562, 568,
            571, 573, 576, 584, 591, 595, 596
        ))
    ) t
    ON t.seq = MOD(r.rn - 1, 107) + 1
    WHERE r.rid = m.ROWID
);

-- change the approved_by to reflect the int pk in managers staging table
UPDATE stg_maintenance m
SET "12_approved_by" = (
    SELECT TO_CHAR(t.manager_id)
    FROM (
        -- Number each maintenance record.
        SELECT ROWID AS rid,
               ROW_NUMBER() OVER (ORDER BY ROWID) AS rn
        FROM stg_maintenance
    ) r
    JOIN (
        -- Store and number the 50 manager IDs.
        SELECT ROWNUM AS seq,
               column_value AS manager_id
        FROM TABLE(SYS.ODCINUMBERLIST(
            6, 7, 8, 9, 15, 20, 22, 43, 44, 45,
            50, 51, 53, 67, 70, 73, 82, 99, 100, 107,
            109, 112, 118, 122, 129, 132, 139, 142, 144, 159,
            171, 178, 183, 189, 203, 206, 211, 215, 218, 222,
            226, 227, 228, 234, 239, 244, 247, 249, 251, 252
        ))
    ) t
    ON t.seq = MOD(r.rn - 1, 50) + 1
    WHERE r.rid = m.ROWID
);

-- swap maintenance start_time and end_time to avoid violating check constraint
UPDATE stg_maintenance 
SET "5_start_time" = "6_end_time",
    "6_end_time"   = "5_start_time"
WHERE "5_start_time" > "6_end_time";
COMMIT;

-- 6. Clean inspections staging

-- rename columns
ALTER TABLE stg_inspections RENAME COLUMN OperatorControlNumber TO inspector_ide;
ALTER TABLE stg_inspections RENAME COLUMN SubmitterDesignator TO inspector_org;
ALTER TABLE stg_inspections RENAME COLUMN DifficultyDate TO inspection_date;
ALTER TABLE stg_inspections RENAME COLUMN AircraftSerialNumber TO equipment_id; 
ALTER TABLE stg_inspections RENAME COLUMN Discrepancy TO result;

-- change equipment_id to reflect actual equipment pk present in equipment table 
-- add 1-178 (skipping 31), repeating as needed
UPDATE stg_inspections i
SET equipment_id = (
    SELECT TO_CHAR(
        CASE
            WHEN MOD(rn - 1, 177) + 1 <= 30
            THEN MOD(rn - 1, 177) + 1
            ELSE MOD(rn - 1, 177) + 2
        END
    )
    FROM (
        SELECT ROWID rid,
               ROW_NUMBER() OVER (ORDER BY ROWID) rn
        FROM stg_inspections
    ) r
    WHERE r.rid = i.ROWID
);

