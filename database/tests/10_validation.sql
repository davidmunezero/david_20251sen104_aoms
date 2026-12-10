-- DAVID MUNEZERO, 20251SEN104, GROUP B, AOMS

-- ensure all constraints are ENABLE and validated 
SELECT
    table_name,
    constraint_name,
    constraint_type,
    status,
    validated
FROM user_constraints
-- A sys constraint was create for view table recent staff (had to ignore it in this test)
WHERE constraint_name NOT LIKE 'SYS%'
ORDER BY table_name, constraint_name;