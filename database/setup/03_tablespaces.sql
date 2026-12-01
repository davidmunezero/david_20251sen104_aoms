-- DAVID MUNEZERO, 20251SEN104, GROUP B, AOMS

-- create tablespaces to store data files for my db

-- Tablespace to store table data
CREATE TABLESPACE aoms_data
DATAFILE 'C:\APP\HP\PRODUCT\21C\ORADATA\XE\TUE_20251SEN104_DAVID_AOMS_DB\DATA_TS.DBF'
SIZE 100M AUTOEXTEND ON NEXT 10M MAXSIZE 1G;

-- Tablespace to store indexes
CREATE TABLESPACE aoms_idx 
DATAFILE 'C:\APP\HP\PRODUCT\21C\ORADATA\XE\TUE_20251SEN104_DAVID_AOMS_DB\INDEX_TS.DBF'
SIZE 50M AUTOEXTEND ON NEXT 10M MAXSIZE 500M; 

-- to store temporary data during sql operations like Joins and order by
CREATE TEMPORARY TABLESPACE aoms_temp 
TEMPFILE 'C:\APP\HP\PRODUCT\21C\ORADATA\XE\TUE_20251SEN104_DAVID_AOMS_DB\TEMP_TS.DBF'
SIZE 50M AUTOEXTEND ON NEXT 10M MAXSIZE 500M;

-- Make data tablespace the default tablespace + temp tablespace
ALTER USER david_admin DEFAULT TABLESPACE aoms_data TEMPORARY TABLESPACE aoms_temp;

-- configure unlimited quota (no user limit on space used in tablespace)
ALTER USER david_admin QUOTA UNLIMITED ON aoms_data;
ALTER USER david_admin QUOTA UNLIMITED ON aoms_idx;
