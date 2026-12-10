-- DAVID MUNEZERO, 20251SEN104, GROUP B, AOMS

-- show staff members and their supervisors

SELECT sse.name as supervisee, ssr.name as supervisor
FROM STAFF sse INNER JOIN STAFF ssr 
ON sse.supervisor_id = ssr.staff_id;