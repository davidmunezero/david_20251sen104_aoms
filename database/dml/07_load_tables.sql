-- DAVID MUNEZERO, 20251SEN104, GROUP B, AOMS

-- Load staff table 
INSERT INTO staff (
    staff_id,
    name,
    department,
    role,
    hire_date,
    shift_start,
    shift_end,
    terminal,
    gate,
    supervisor_id,
    works_overtime,
    language
)
SELECT
    TO_NUMBER(staff_id),
    "1_name",
    "2_department",
    "3_role",
    TO_DATE("4_hire_date", 'YYYY-MM-DD'),
    TO_DATE("5_shift_start", 'YYYY-MM-DD HH24:MI:SS'),
    TO_DATE("6_shift_end", 'YYYY-MM-DD HH24:MI:SS'),
    "7_terminal",
    "8_gate",
    TO_NUMBER(supervisor_id),
    "11_works_overtime",
    "14_language"
FROM stg_staff;

-- Load ATC table 
INSERT INTO ATC (controller_id, assigned_space)
SELECT TO_NUMBER(CONTROLLER_ID), assigned_airspace
FROM stg_atc;

-- Load Manager table 
INSERT INTO manager (manager_id)
SELECT TO_NUMBER(manager_id) FROM stg_manager; 

-- Load Technician table 
INSERT INTO technician (technician_id)
SELECT TO_NUMBER(technician_id) FROM stg_technician; 

-- Load Equipment table 
INSERT INTO equipment 
(equipment_id, name, category, location, status, last_inspection, details)
SELECT equipment_id, equipment, category, location, status, 
TO_DATE(last_inspection, 'YYYY-MM-DD'), details 
FROM stg_equipments; 

-- Load Runway table 
INSERT INTO runway (runway_id, identifier, length, width, surface_type, edge_light, shape_length)
SELECT 
TO_NUMBER(runway_id), runway_ide, 
TO_NUMBER(runway_len), TO_NUMBER(runway_wid), surface_ty, edge_light, 
TO_NUMBER(shape_length) FROM stg_runways;

-- Load Maintenance table 

INSERT INTO maintenance (
    maintenance_id,
    equipment_id,
    maintenance_type,
    technician_id,
    start_time,
    end_time,
    priority,
    fault_type,
    approved_by,
    is_completed
)
SELECT
    TO_NUMBER(maintenance_id),
    TO_NUMBER("1_equipment_id"),
    "3_maintenance_type",
    TO_NUMBER("4_technician_id"),
    TO_DATE("5_start_time", 'YYYY-MM-DD HH24:MI:SS'),
    TO_DATE("6_end_time", 'YYYY-MM-DD HH24:MI:SS'),
    TO_NUMBER("7_priority"),
    "9_fault_type",
    TO_NUMBER("12_approved_by"),
    "13_is_completed"
FROM stg_maintenance;

-- Load Inspections table 
INSERT INTO inspection
(inspector_ide, inspector_org, inspection_date, equipment_id, result)
SELECT inspector_ide, inspector_org, 
TO_DATE(inspection_date, 'DD/MM/YYYY'), 
TO_NUMBER(equipment_id), 
result
FROM stg_inspections;