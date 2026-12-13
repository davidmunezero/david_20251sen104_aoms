-- DAVID MUNEZERO, 20251SEN104, GROUP B, AOMS

CREATE OR REPLACE PROCEDURE calculate_pay AS 

    v_count NUMBER;
    v_pay NUMBER;
    
-- define explicit cursor 
    CURSOR staff_cursor IS 
        SELECT staff_id, name, role, works_overtime FROM staff;
BEGIN 
    FOR staff_rec IN staff_cursor LOOP
        v_count := v_count + 1;

        -- base pay
        v_pay := 40000;

        CASE LOWER(staff_rec.role)
        WHEN 'manager' THEN 
            -- 18% increase
            v_pay := (v_pay * 1.18);
        WHEN 'technician' THEN 
            -- 15% increase
            v_pay := (v_pay * 1.15);
        WHEN 'atc' THEN 
            -- 12% increase
            v_pay := (v_pay * 1.12);
        ELSE 
            -- no increase
            NULL; 
        END CASE;
         
        IF LOWER(staff_rec.works_overtime) = 'yes' THEN 
            -- overtime bonus: 10%
            v_pay := v_pay * 1.10;
        END IF; 

        -- display pay for the current staff member
        DBMS_OUTPUT.PUT_LINE(staff_rec.role || ' ' || staff_rec.name || ' gets paid ' || v_pay);
    END LOOP;
    
    IF v_count = 0 THEN 
        RAISE NO_DATA_FOUND;
    END IF; 

EXCEPTION 
    WHEN NO_DATA_FOUND THEN 
        DBMS_OUTPUT.PUT_LINE('No rows from staff table were fetched');

END;
/