-- DAVID MUNEZERO, 20251SEN104, GROUP B, AOMS

/* Restrict INSERT, UPDATE, DELETE on maintenance table on weekday or holiday */

-- Procedure ensures audits are logged and committed regardless if there is a denied operation
CREATE OR REPLACE PROCEDURE log_audit (
  p_operation IN VARCHAR2,
  p_result    IN VARCHAR2
) IS
  -- run this procedure as an independent transaction
  PRAGMA AUTONOMOUS_TRANSACTION;
BEGIN
  INSERT INTO audit_logs (operation, result)
  VALUES (p_operation, p_result);
  COMMIT;
END;
/

CREATE OR REPLACE TRIGGER trg_maintenance_dml
BEFORE INSERT OR UPDATE OR DELETE ON maintenance
DECLARE
    v_operation VARCHAR2(10);
    is_forbidden_day BOOLEAN;
BEGIN
    IF INSERTING THEN v_operation := 'INSERT';
    ELSIF UPDATING THEN v_operation := 'UPDATE';
    ELSE v_operation := 'DELETE';
    END IF;

    is_forbidden_day := check_today(TRUNC(SYSDATE));
    IF is_forbidden_day THEN
        log_audit(v_operation, 'DENIED');
        RAISE_APPLICATION_ERROR(-20001,
        'Cannot insert, update, or delete maintenance records on this day');
    END IF;
    log_audit(v_operation, 'ALLOWED');
END;
/