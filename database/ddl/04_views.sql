-- DAVID MUNEZERO, 20251SEN104, GROUP B, AOMS

-- reporting view: most recently inspected equipment (last 3 weeks)
CREATE VIEW recent_inspections AS 
SELECT e.name as equipment_name, e.category as equipment_category, i.inspection_date, i.result as inspection_result
FROM equipment e INNER JOIN inspection i 
ON i.equipment_id = e.equipment_id 
WHERE i.inspection_date >= SYSDATE - INTERVAL '21' DAY
ORDER BY i.inspection_date DESC;

-- summary view: shows no of uncompleted maintenance by type
CREATE VIEW incomplete_maintenance AS 
SELECT maintenance_type, COUNT(*) as count 
FROM maintenance
WHERE is_completed = 'No'
GROUP BY maintenance_type;

-- protected view: show recently hired staff  (within a month)
CREATE VIEW recent_staff AS 
SELECT name, department, role, works_overtime, hire_date
FROM staff WHERE hire_date >= SYSDATE - INTERVAL '30' DAY
ORDER BY hire_date DESC 
-- No intent of changing directly the view records
WITH READ ONLY;  