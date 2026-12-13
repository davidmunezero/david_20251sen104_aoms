-- DAVID MUNEZERO, 20251SEN104, GROUP B, AOMS

/* Compare the last inspection dates of aircrafts */

SELECT i.inspector_ide, i.inspection_date, e.name as equipment, e.status, 
LAG(i.inspection_date) OVER (ORDER BY inspection_date DESC) as prev_inspection_date
FROM inspection i INNER JOIN equipment e
ON i.equipment_id = e.equipment_id
WHERE LOWER(e.category) LIKE '%aircraft%';