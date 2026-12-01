-- DAVID MUNEZERO, 20251SEN104, GROUP B, AOMS

-- 1. Verify pdb exists and is open
SHOW PDBS;

-- 2. Check admin user's default and temporary tablespaces
SELECT USERNAME, DEFAULT_TABLESPACE, TEMPORARY_TABLESPACE 
FROM DBA_USERS WHERE USERNAME = 'DAVID_ADMIN';

-- 3. Checking each tablespace with its size, autoextend setting and maximum size.
SELECT
    TABLESPACE_NAME,
    FILE_NAME,
    -- convert from byte to mb
    ROUND(BYTES / 1024 / 1024, 2) AS SIZE_MB,
    AUTOEXTENSIBLE,
    ROUND(MAXBYTES / 1024 / 1024, 2) AS MAX_SIZE_MB
FROM DBA_DATA_FILES WHERE TABLESPACE_NAME LIKE 'AOMS%';

SELECT
    TABLESPACE_NAME,
    FILE_NAME,
    ROUND(BYTES / 1024 / 1024, 2) AS SIZE_MB,
    AUTOEXTENSIBLE,
    ROUND(MAXBYTES / 1024 / 1024, 2) AS MAX_SIZE_MB
FROM DBA_TEMP_FILES WHERE TABLESPACE_NAME LIKE 'AOMS%';

-- 4. Check archive log
ARCHIVE LOG LIST;