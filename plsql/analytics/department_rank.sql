-- DAVID MUNEZERO, 20251SEN104, GROUP B, AOMS

/* Display all departments, the no of employees it has, 
and a ranking column based on the employees count */

SELECT department, COUNT(*) as staff_count, 
DENSE_RANK() OVER (ORDER BY COUNT(*) DESC) as rank
FROM staff 
GROUP BY department;
