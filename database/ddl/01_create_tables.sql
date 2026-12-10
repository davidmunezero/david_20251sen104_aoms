-- DAVID MUNEZERO, 20251SEN104, GROUP B, AOMS

CREATE TABLE staff (
    staff_id INT CONSTRAINT pk_staff PRIMARY KEY USING INDEX TABLESPACE aoms_idx,
    name VARCHAR2(50) NOT NULL, 
    department VARCHAR2(30),
    terminal VARCHAR2(10), 
    gate VARCHAR2(10), 
    works_overtime VARCHAR2(3) NOT NULL CONSTRAINT ck_staff_works_overtime CHECK(works_overtime IN ('Yes', 'No')),
    language VARCHAR2(20) NOT NULL, 
    hire_date DATE,
    role VARCHAR2(20) NOT NULL,
    shift_start DATE, 
    shift_end DATE, 
    supervisor_id INT CONSTRAINT fk_supervisee_supervisor REFERENCES staff(staff_id) ON DELETE SET NULL,
    CONSTRAINT ck_staff_shift CHECK(shift_start < shift_end)
);

CREATE TABLE atc (
    controller_id INT CONSTRAINT pk_atc PRIMARY KEY USING INDEX TABLESPACE aoms_idx, 
    assigned_space VARCHAR2(20) NOT NULL,
    CONSTRAINT fk_atc_staff FOREIGN KEY (controller_id) REFERENCES staff(staff_id) ON DELETE CASCADE
);


CREATE TABLE manager (
    manager_id INT CONSTRAINT pk_manager PRIMARY KEY USING INDEX TABLESPACE aoms_idx, 
    CONSTRAINT fk_manager_staff FOREIGN KEY (manager_id) REFERENCES staff(staff_id) ON DELETE CASCADE 
);

CREATE TABLE technician (
    technician_id INT CONSTRAINT pk_technician PRIMARY KEY USING INDEX TABLESPACE aoms_idx, 
    CONSTRAINT fk_technician_staff FOREIGN KEY (technician_id) REFERENCES staff(staff_id) ON DELETE CASCADE 
);

CREATE TABLE runway (
    runway_id INT CONSTRAINT pk_runway PRIMARY KEY USING INDEX TABLESPACE aoms_idx, 
    identifier VARCHAR2(20) NOT NULL CONSTRAINT uq_runway_identifier UNIQUE USING INDEX TABLESPACE aoms_idx,
    length NUMBER NOT NULL CONSTRAINT ck_runway_length CHECK(length > 0), 
    width NUMBER NOT NULL CONSTRAINT ck_runway_width CHECK(width > 0),
    surface_type VARCHAR2(20) NOT NULL,
    edge_light VARCHAR2(20), 
    shape_length NUMBER CONSTRAINT ck_runway_shape_length CHECK(shape_length > 0)
);

CREATE TABLE equipment (
    equipment_id INT CONSTRAINT pk_equipment PRIMARY KEY USING INDEX TABLESPACE aoms_idx, 
    name VARCHAR2(50) NOT NULL, 
    category VARCHAR2(20) NOT NULL, 
    location VARCHAR2(30) NOT NULL, 
    status VARCHAR2(30) NOT NULL, 
    last_inspection DATE, 
    details VARCHAR2(50)
);

CREATE TABLE maintenance (
    maintenance_id INT CONSTRAINT pk_maintenance PRIMARY KEY USING INDEX TABLESPACE aoms_idx, 
    maintenance_type VARCHAR2(20) NOT NULL, 
    start_time DATE NOT NULL, 
    end_time DATE NOT NULL, 
    priority INT NOT NULL CONSTRAINT ck_maintenance_priority CHECK(priority BETWEEN 1 AND 5),
    fault_type VARCHAR2(50) NOT NULL, 
    is_completed VARCHAR2(3) NOT NULL CONSTRAINT ck_maintenance_is_completed CHECK(is_completed IN ('Yes', 'No')),
    equipment_id INT NOT NULL CONSTRAINT fk_maintenance_equipment REFERENCES equipment(equipment_id) ON DELETE CASCADE, 
    technician_id INT NOT NULL CONSTRAINT fk_maintenance_technician REFERENCES technician(technician_id),
    approved_by INT NOT NULL CONSTRAINT fk_maintenance_manager REFERENCES manager(manager_id), 
    CONSTRAINT ck_maintenance_time CHECK(start_time < end_time)
);

CREATE TABLE inspection (
    inspector_ide VARCHAR2(20),
    inspection_date DATE, 
    equipment_id INT CONSTRAINT fk_inspection_equipment REFERENCES equipment(equipment_id) ON DELETE CASCADE,
    inspector_org VARCHAR2(30), 
    result CLOB NOT NULL,
    CONSTRAINT pk_inspection PRIMARY KEY(inspector_ide, inspection_date, equipment_id) USING INDEX TABLESPACE aoms_idx 
);