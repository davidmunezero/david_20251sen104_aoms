-- DAVID MUNEZERO, 20251SEN104, GROUP B, AOMS

-- 1. Check current mode
ARCHIVE LOG LIST;

-- 2. Shut down the database
SHUTDOWN IMMEDIATE;

-- 3. Start in MOUNT mode (right mode for enabling archivelog)
STARTUP MOUNT;

-- 4. Enable archive logging
ALTER DATABASE ARCHIVELOG;

-- 5. Open the database
ALTER DATABASE OPEN;

-- 6. Verify
ARCHIVE LOG LIST;

-- Why archivelog can't be enale for a single pdb?
/*
"You cannot enable or disable ARCHIVELOG mode for an individual 
Pluggable Database (PDB) because redo logs and archiving are 
managed exclusively at the Container Database" (CDB) level. (AI Overview, Dec 01, 2026)
*/