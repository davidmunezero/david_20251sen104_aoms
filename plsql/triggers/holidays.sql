-- DAVID MUNEZERO, 20251SEN104, GROUP B, AOMS

-- create holidays table
CREATE TABLE holidays (
    holiday_id INT, 
    holiday_name VARCHAR2(50) NOT NULL UNIQUE, 
    holiday_date DATE NOT NULL, 
    CONSTRAINT pk_holidays PRIMARY KEY (holiday_id) USING INDEX TABLESPACE aoms_idx
);

-- populate table with next month's holidays
INSERT INTO holidays (holiday_id, holiday_name, holiday_date)
VALUES (1, 'New Year''s Day', DATE '2027-01-01');

INSERT INTO holidays (holiday_id, holiday_name, holiday_date)
VALUES (2, 'Day after New Year''s Day', DATE '2027-01-02');
