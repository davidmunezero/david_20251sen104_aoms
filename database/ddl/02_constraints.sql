-- DAVID MUNEZERO, 20251SEN104, GROUP B, AOMS

-- STAFF table
CONSTRAINT pk_staff PRIMARY KEY
CONSTRAINT ck_staff_works_overtime CHECK(works_overtime IN ('Yes', 'No'))
CONSTRAINT fk_supervisee_supervisor REFERENCES staff(staff_id)
CONSTRAINT ck_staff_shift CHECK(shift_start < shift_end)

-- ATC table 
CONSTRAINT pk_atc PRIMARY KEY
CONSTRAINT fk_atc_staff FOREIGN KEY (controller_id) REFERENCES staff(staff_id)

-- MANAGER table 
CONSTRAINT pk_manager PRIMARY KEY
CONSTRAINT fk_manager_staff FOREIGN KEY (manager_id) REFERENCES staff(staff_id)

-- TECHNICIAN table 
CONSTRAINT pk_technician PRIMARY KEY
CONSTRAINT fk_technician_staff FOREIGN KEY (technician_id) REFERENCES staff(staff_id)

-- RUNWAY table 
CONSTRAINT pk_runway PRIMARY KEY
CONSTRAINT uq_runway_identifier UNIQUE
CONSTRAINT ck_runway_length CHECK(length > 0)
CONSTRAINT ck_runway_width CHECK(width > 0)
CONSTRAINT ck_runway_shape_length CHECK(shape_length > 0)

-- MAINTENANCE table 
CONSTRAINT pk_maintenance PRIMARY KEY
CONSTRAINT ck_maintenance_priority CHECK(priority BETWEEN 1 AND 5)
CONSTRAINT ck_maintenance_is_completed CHECK(is_completed IN ('Yes', 'No'))
CONSTRAINT fk_maintenance_equipment REFERENCES equipment(equipment_id)
CONSTRAINT fk_maintenance_technician REFERENCES technician(technician_id)
CONSTRAINT fk_maintenance_manager REFERENCES manager(manager_id)
CONSTRAINT ck_maintenance_time CHECK(start_time < end_time)

-- EQUIPMENT table 
CONSTRAINT pk_equipment PRIMARY KEY

-- INSPECTION table 
CONSTRAINT fk_inspection_equipment REFERENCES equipment(equipment_id)
CONSTRAINT pk_inspection PRIMARY KEY(inspector_ide, inspection_date, equipment_id) 