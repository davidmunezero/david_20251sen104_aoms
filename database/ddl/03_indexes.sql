-- DAVID MUNEZERO, 20251SEN104, GROUP B, AOMS

-- Indexes on foreign key columns
CREATE INDEX idx_staff_supervisor_id 
ON staff(supervisor_id) TABLESPACE aoms_idx;

CREATE INDEX idx_maintenance_equipment_id 
ON maintenance(equipment_id) TABLESPACE aoms_idx;

CREATE INDEX idx_maintenance_technician_id 
ON maintenance(technician_id) TABLESPACE aoms_idx;

CREATE INDEX idx_maintenance_approved_by
ON maintenance(approved_by) TABLESPACE aoms_idx;

CREATE INDEX idx_inspection_equipment_id 
ON inspection(equipment_id) TABLESPACE aoms_idx;

-- Indexes on columns used in WHERE
CREATE INDEX idx_equipment_status
ON equipment(status) TABLESPACE aoms_idx; 

CREATE INDEX idx_staff_role 
ON staff(role) TABLESPACE aoms_idx;

CREATE INDEX idx_staff_works_overtime
ON staff(works_overtime) TABLESPACE aoms_idx;

CREATE INDEX idx_equipment_type 
ON equipment(category) TABLESPACE aoms_idx;

-- Composite index
CREATE INDEX idx_staff_id_role
ON staff(staff_id, role) TABLESPACE aoms_idx;

-- Indexes on columns used in ORDER BY 
CREATE INDEX idx_equipment_last_inspection
ON equipment(last_inspection) TABLESPACE aoms_idx;