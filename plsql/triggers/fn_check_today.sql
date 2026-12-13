-- DAVID MUNEZERO, 20251SEN104, GROUP B, AOMS

-- function that checks whether today (Mon-Fri) is a weekday or a holiday
CREATE OR REPLACE FUNCTION check_today (p_today IN DATE) RETURN BOOLEAN IS 

v_holiday holidays.holiday_name%TYPE;

BEGIN 
    IF p_today IS NULL THEN
        DBMS_OUTPUT.PUT_LINE('Today''s date cannot be null');
        RETURN FALSE;
    END IF; 

    -- check if today is a weekday (Monday of that week - p_today)
    IF TRUNC(p_today) - TRUNC(p_today, 'IW') < 5 THEN 
        RETURN TRUE;
    END IF;

    -- check if today is a holiday
    SELECT holiday_name INTO v_holiday
    FROM holidays WHERE holiday_date = p_today;

    RETURN TRUE;

EXCEPTION 
    WHEN NO_DATA_FOUND THEN 
        RETURN FALSE;
    
END;
/

