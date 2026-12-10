-- DAVID MUNEZERO, 20251SEN104, GROUP B, AOMS

-- pk violation: after inserting manager_id already
INSERT INTO manager (manager_id)
SELECT TO_NUMBER(manager_id) FROM stg_manager; 

-- fk violation: referencing an non-existent staff 
INSERT INTO manager (manager_id) 
VALUES (700);

-- uq violation: duplicate runway identifier
INSERT INTO runway (runway_id, identifier, length, width, surface_type)
VALUES (31, '14/32', 130, 230, 'Asphlt');

-- ck violation: inserting runway length, width, shape_length of 0 or negative
INSERT INTO runway (runway_id, identifier, length, width, surface_type, shape_length)
VALUES (31, '20/32', 0, -230, 'Asphlt', 0);