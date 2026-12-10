-- DAVID MUNEZERO, 20251SEN104, GROUP B, AOMS

-- creating staging tables
CREATE TABLE stg_staff (
    "0_staff_id"          VARCHAR2(100),
    "1_name"              VARCHAR2(100),
    "2_department"        VARCHAR2(100),
    "3_role"              VARCHAR2(100),
    "4_hire_date"         VARCHAR2(100),
    "5_shift_start"       VARCHAR2(100),
    "6_shift_end"         VARCHAR2(100),
    "7_terminal"          VARCHAR2(100),
    "8_gate"              VARCHAR2(100),
    "9_supervisor_id"     VARCHAR2(100),
    "10_shift_hours"      VARCHAR2(100),
    "11_works_overtime"   VARCHAR2(100),
    "14_language"         VARCHAR2(100)
);

CREATE TABLE stg_atc (
    Controller_ID       VARCHAR2(100),
    Assigned_Airspace   VARCHAR2(100)
);

CREATE TABLE stg_manager (
    manager_id VARCHAR2(100)
);

CREATE TABLE stg_technician (
    technician_id VARCHAR2(100)
);

CREATE TABLE stg_equipments (
  asset_id        VARCHAR2(100),
  equipment       VARCHAR2(200),
  category        VARCHAR2(200),
  location        VARCHAR2(200),
  status          VARCHAR2(100),
  last_inspection VARCHAR2(100),
  next_due        VARCHAR2(100),
  details         VARCHAR2(200),
  notes           VARCHAR2(200),
  technician      VARCHAR2(200)
);

CREATE TABLE stg_runways (
    OBJECTID       VARCHAR2(100),
    RUNWAY_IDE     VARCHAR2(100),
    RUNWAY_LEN     VARCHAR2(100),
    RUNWAY_WID     VARCHAR2(100),
    AIRPORT_ID     VARCHAR2(100),
    SURFACE_TY     VARCHAR2(100),
    EDGE_LIGHT     VARCHAR2(100),
    Shape_Length  VARCHAR2(100)
);

CREATE TABLE stg_maintenance (
    "0_maintenance_id"    VARCHAR2(100),
    "1_equipment_id"      VARCHAR2(100),
    "3_maintenance_type"  VARCHAR2(100),
    "4_technician_id"     VARCHAR2(100),
    "5_start_time"        VARCHAR2(100),
    "6_end_time"          VARCHAR2(100),
    "7_priority"          VARCHAR2(100),
    "9_fault_type"        VARCHAR2(100),
    "12_approved_by"      VARCHAR2(100),
    "13_is_completed"     VARCHAR2(100)
);

CREATE TABLE stg_inspections (
    OperatorControlNumber  VARCHAR2(100),
    SubmitterDesignator    VARCHAR2(100),
    DifficultyDate        VARCHAR2(100),
    AircraftSerialNumber  VARCHAR2(100),
    Discrepancy            VARCHAR2(4500)
);

-- Loading data into staff staging table
INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-UGHFA', 'Gavin Sastry', 'Ops', 'Agent', '2024-12-29', '2024-12-12 04:52:42', '2024-10-19 14:08:02', 'T3', 'B12', 'OPS-AUNOS', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-FAALU', 'Gaurav Sandal', 'Ops', 'Agent', '2024-10-11', '2024-10-07 11:45:01', '2024-10-26 21:36:24', 'T3', 'B12', 'RET-958NY', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-DEE2V', 'Upasna D’Alia', 'Ops', 'Agent', '2024-10-16', '2024-11-30 15:09:34', '2024-11-13 10:41:25', 'T3', 'B12', 'RET-EXRE9', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-QO7VG', 'Yuvraj Wadhwa', 'Ops', 'Agent', '2024-10-10', '2024-11-08 19:25:10', '2024-11-09 07:06:57', 'T3', 'B12', 'RET-LNR53', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-5W8IK', 'Watika Deep', 'Ops', 'Agent', '2024-10-01', '2024-12-21 17:11:15', '2024-11-14 07:29:53', 'T3', 'B12', 'OPS-NIX6M', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-QMJ3N', 'Krisha Sarma', 'Ops', 'Agent', '2024-11-19', '2024-10-05 17:05:24', '2024-12-18 20:00:15', 'T3', 'B12', 'OPS-LNBQF', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-R3NQB', 'Advik Chakraborty', 'Ops', 'Agent', '2024-11-13', '2024-11-18 22:48:18', '2024-11-12 21:46:18', 'T3', 'B12', 'RET-VY5SM', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-ER3TG', 'Ayush Kashyap', 'Ops', 'Agent', '2024-12-20', '2024-10-22 19:59:08', '2024-11-19 11:54:36', 'T3', 'B12', 'CC-TTUIF', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-J8LZI', 'Anita Narang', 'Ops', 'Agent', '2024-11-29', '2024-10-17 19:21:25', '2024-12-15 13:38:09', 'T3', 'B12', 'OPS-3G3GU', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-SE3Z5', 'Vaishnavi Balakrishnan', 'Ops', 'Agent', '2024-11-05', '2024-12-28 20:21:32', '2024-12-14 11:10:41', 'T3', 'B12', 'MTC-04CO9', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-4Q1LI', 'Ishaan Warrior', 'Ops', 'Agent', '2024-10-13', '2024-12-12 12:26:22', '2024-12-26 05:54:50', 'T3', 'B12', 'OPS-N1CBM', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-JF7VJ', 'Sanya Saraf', 'Ops', 'Agent', '2024-12-07', '2024-10-12 20:35:19', '2024-10-26 12:57:31', 'T3', 'B12', 'CC-8M53M', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-L1NK1', 'Nitesh Gupta', 'Ops', 'Agent', '2024-12-15', '2024-11-11 15:44:27', '2024-11-10 20:57:10', 'T3', 'B12', 'GH-96R3Y', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-LSH8U', 'Yatan Malhotra', 'Ops', 'Agent', '2024-10-12', '2024-12-03 10:12:35', '2024-12-23 05:50:54', 'T3', 'B12', 'MTC-5F6I1', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-I3DV2', 'Yochana Desai', 'Ops', 'Agent', '2024-10-29', '2024-10-31 10:14:34', '2024-11-18 03:49:28', 'T3', 'B12', 'SEC-LYHG0', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-BK60G', 'Naveen Chatterjee', 'Ops', 'Agent', '2024-11-10', '2024-12-07 12:34:23', '2024-12-15 01:24:52', 'T3', 'B12', 'OPS-GZYGZ', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-UIJG3', 'Dalbir Sule', 'Ops', 'Agent', '2024-10-31', '2024-10-29 17:28:48', '2024-11-20 08:10:14', 'T3', 'B12', 'RET-SVHJX', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-8QAHP', 'Nakul Anand', 'Ops', 'Agent', '2024-10-22', '2024-10-30 04:44:55', '2024-11-11 01:05:09', 'T3', 'B12', 'GH-DOXHR', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-MUAX9', 'Christopher Banik', 'Ops', 'Agent', '2024-10-09', '2024-11-06 04:21:19', '2024-11-21 18:48:10', 'T3', 'B12', 'MTC-6HOUX', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-AWPPJ', 'Samarth Shan', 'Ops', 'Agent', '2024-12-13', '2024-12-10 21:58:47', '2024-12-15 07:40:03', 'T3', 'B12', 'OPS-NBJGZ', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-4GBU0', 'Aradhana Narayan', 'Ops', 'Agent', '2024-10-12', '2024-12-06 19:47:28', '2024-12-19 04:53:00', 'T3', 'B12', 'CC-VSJ9W', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-CRB0F', 'Balveer Badal', 'Ops', 'Agent', '2024-11-19', '2024-10-06 04:31:16', '2024-12-04 08:47:05', 'T3', 'B12', 'SEC-E1YWG', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-1UYB5', 'Bishakha Chaudhary', 'Ops', 'Agent', '2024-10-31', '2024-10-26 04:52:22', '2024-10-05 22:42:04', 'T3', 'B12', 'RET-3FEBV', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-UH83N', 'Hemangini Menon', 'Ops', 'Agent', '2024-11-07', '2024-10-16 00:49:49', '2024-11-09 10:48:56', 'T3', 'B12', 'SEC-19GTQ', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-Y4FI8', 'Yashoda Tata', 'Ops', 'Agent', '2024-10-26', '2024-12-11 09:35:44', '2024-11-16 16:20:27', 'T3', 'B12', 'GH-WXFDD', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-D0VJA', 'Azad Tata', 'Ops', 'Agent', '2024-10-30', '2024-11-14 23:54:27', '2024-10-24 09:06:12', 'T3', 'B12', 'CC-LN9QU', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-4UA77', 'Nathan Basak', 'Ops', 'Agent', '2024-12-26', '2024-12-29 08:54:23', '2024-11-14 00:51:37', 'T3', 'B12', 'RET-8AAVL', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-4SFOX', 'Champak Soman', 'Ops', 'Agent', '2024-11-19', '2024-12-20 06:48:54', '2024-12-10 22:20:29', 'T3', 'B12', 'GH-1DUWZ', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-7B2SC', 'Parth Manne', 'Ops', 'Agent', '2024-12-19', '2024-10-13 18:52:20', '2024-11-28 16:58:32', 'T3', 'B12', 'GH-23BOJ', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-XWYEG', 'Nikita Bhatti', 'Ops', 'Agent', '2024-10-06', '2024-11-02 23:16:26', '2024-10-01 03:12:06', 'T3', 'B12', 'SEC-AE1UN', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-BHIV1', 'Yoshita Issac', 'Ops', 'Agent', '2024-11-18', '2024-11-13 07:03:06', '2024-11-08 21:26:22', 'T3', 'B12', 'RET-XH931', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-DIMTA', 'Mohini Khurana', 'Ops', 'Agent', '2024-10-31', '2024-12-19 18:08:31', '2024-12-15 14:50:30', 'T3', 'B12', 'GH-ISZLL', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-AELWV', 'Qasim Sankaran', 'Ops', 'Agent', '2024-10-27', '2024-12-02 15:46:13', '2024-12-22 04:43:17', 'T3', 'B12', 'SEC-CPIG0', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-HJIVJ', 'Bhavani Bir', 'Ops', 'Agent', '2024-10-28', '2024-10-31 17:46:28', '2024-11-03 08:33:38', 'T3', 'B12', 'MTC-3TO8Y', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-VGM81', 'Nidhi Raman', 'Ops', 'Agent', '2024-12-08', '2024-10-27 00:58:26', '2024-12-22 19:09:16', 'T3', 'B12', 'CC-YWNRW', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-8S4EA', 'Mugdha Venkatesh', 'Ops', 'Agent', '2024-10-18', '2024-11-03 11:28:16', '2024-10-21 04:19:37', 'T3', 'B12', 'SEC-G091A', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-7XZ29', 'Hema Trivedi', 'Ops', 'Agent', '2024-10-17', '2024-10-13 03:18:35', '2024-10-18 04:20:06', 'T3', 'B12', 'SEC-SVD49', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-ETB3K', 'Netra Salvi', 'Ops', 'Agent', '2024-11-29', '2024-11-09 18:59:17', '2024-11-10 20:12:18', 'T3', 'B12', 'CC-SPMNP', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-RZM4K', 'Joshua Kadakia', 'Ops', 'Agent', '2024-11-14', '2024-12-26 09:28:35', '2024-11-04 22:07:57', 'T3', 'B12', 'CC-2ZA3E', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-BH9UH', 'Orinder Tank', 'Ops', 'Agent', '2024-10-12', '2024-10-28 22:31:48', '2024-10-04 13:09:50', 'T3', 'B12', 'MTC-D6BTI', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-0262S', 'Matthew Krishnamurthy', 'Ops', 'Agent', '2024-10-30', '2024-12-29 03:12:08', '2024-11-02 16:50:05', 'T3', 'B12', 'RET-5Z3P0', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-22BCL', 'Simon Chandra', 'Ops', 'Agent', '2024-10-02', '2024-10-03 04:16:35', '2024-12-01 07:27:21', 'T3', 'B12', 'MTC-VA511', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-VWCMA', 'Patrick Garg', 'Ops', 'Agent', '2024-11-02', '2024-12-11 03:26:34', '2024-10-04 09:36:58', 'T3', 'B12', 'CC-T4RNC', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-MMYZR', 'Yadavi Luthra', 'Ops', 'Agent', '2024-11-16', '2024-12-26 10:03:25', '2024-10-26 16:09:49', 'T3', 'B12', 'MTC-0NV7K', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-VGXWZ', 'Amrita Barman', 'Ops', 'Agent', '2024-12-01', '2024-11-14 08:03:20', '2024-10-13 22:22:36', 'T3', 'B12', 'RET-VAU81', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-8ZEJ6', 'Jeevika Warrior', 'Ops', 'Agent', '2024-11-22', '2024-11-21 05:05:47', '2024-11-09 09:09:45', 'T3', 'B12', 'GH-T8NJV', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-M6WKX', 'Lucky Pal', 'Ops', 'Agent', '2024-12-05', '2024-10-26 00:31:51', '2024-11-24 06:23:26', 'T3', 'B12', 'OPS-TMLOR', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-JXX26', 'Kiaan Sarin', 'Ops', 'Agent', '2024-10-14', '2024-11-28 17:07:38', '2024-12-05 22:55:31', 'T3', 'B12', 'RET-POTH5', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-1G2HT', 'Lajita Pillay', 'Ops', 'Agent', '2024-12-01', '2024-12-16 17:58:18', '2024-11-12 02:47:52', 'T3', 'B12', 'OPS-D8NCH', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-LA1SY', 'Balhaar Soman', 'Ops', 'Agent', '2024-11-20', '2024-12-25 09:03:41', '2024-12-24 21:35:58', 'T3', 'B12', 'OPS-MEJG6', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-5P1QT', 'Laban Kulkarni', 'Ops', 'Agent', '2024-12-10', '2024-11-16 11:53:40', '2024-11-20 10:05:45', 'T3', 'B12', 'MTC-HAFA3', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-RNVLX', 'Sanya Chacko', 'Ops', 'Agent', '2024-11-28', '2024-10-26 12:44:16', '2024-12-06 21:26:48', 'T3', 'B12', 'GH-DE5E6', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-LO81K', 'Naksh Sinha', 'Ops', 'Agent', '2024-12-26', '2024-12-04 06:52:39', '2024-11-07 23:31:11', 'T3', 'B12', 'SEC-JCRE1', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-1UD39', 'Aarush Dada', 'Ops', 'Agent', '2024-12-07', '2024-11-19 04:31:09', '2024-12-04 00:47:29', 'T3', 'B12', 'RET-0OPXV', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-JJQ54', 'Dalaja Chaudhari', 'Ops', 'Agent', '2024-12-28', '2024-12-20 09:49:48', '2024-10-20 16:44:03', 'T3', 'B12', 'GH-Q7JF4', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-RR7YA', 'Abhimanyu Sem', 'Ops', 'Agent', '2024-10-20', '2024-12-20 07:03:40', '2024-11-25 21:03:20', 'T3', 'B12', 'CC-GZQOJ', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-QSU5F', 'Qadim Kibe', 'Ops', 'Agent', '2024-12-25', '2024-11-09 12:46:40', '2024-11-08 21:01:33', 'T3', 'B12', 'MTC-279H4', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-4LL78', 'Vaishnavi Yohannan', 'Ops', 'Agent', '2024-12-02', '2024-11-05 21:31:05', '2024-12-21 22:02:25', 'T3', 'B12', 'CC-BQ4J2', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-QSNS4', 'Sarthak Garg', 'Ops', 'Agent', '2024-12-11', '2024-10-03 16:13:06', '2024-12-30 14:08:11', 'T3', 'B12', 'CC-W17QR', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-78ZPH', 'Jalsa Raj', 'Ops', 'Agent', '2024-10-12', '2024-10-02 20:54:37', '2024-12-16 22:58:30', 'T3', 'B12', 'GH-U2296', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-9D56Y', 'Kabir Nanda', 'Ops', 'Agent', '2024-10-31', '2024-12-23 08:39:52', '2024-10-20 22:20:39', 'T3', 'B12', 'CC-GIIK3', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-H6HII', 'Nandini Radhakrishnan', 'Ops', 'Agent', '2024-11-04', '2024-10-23 21:36:55', '2024-10-25 05:46:58', 'T3', 'B12', 'OPS-KT500', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-BFAYO', 'Nandini Tara', 'Ops', 'Agent', '2024-10-23', '2024-12-08 14:45:44', '2024-10-12 23:11:58', 'T3', 'B12', 'OPS-89LZI', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-J5IML', 'Vasana Setty', 'Ops', 'Agent', '2024-11-20', '2024-11-19 17:30:31', '2024-12-26 22:34:14', 'T3', 'B12', 'MTC-DSO2E', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-06Q39', 'Peter Dalal', 'Ops', 'Agent', '2024-10-20', '2024-10-20 03:40:57', '2024-10-08 05:02:19', 'T3', 'B12', 'CC-Z2Y4W', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-P3CBZ', 'Daksh Sagar', 'Ops', 'Agent', '2024-10-18', '2024-12-26 12:31:59', '2024-10-03 20:39:56', 'T3', 'B12', 'MTC-RH2ON', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-FEN43', 'Priya Tara', 'Ops', 'Agent', '2024-11-09', '2024-12-16 01:01:25', '2024-10-12 02:25:31', 'T3', 'B12', 'CC-H1C5C', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-WVPCS', 'Siddharth Brahmbhatt', 'Ops', 'Agent', '2024-10-13', '2024-11-08 16:03:38', '2024-10-12 13:16:22', 'T3', 'B12', 'CC-7CLNL', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-BDOZ4', 'Kiaan Solanki', 'Ops', 'Agent', '2024-10-08', '2024-12-10 03:48:35', '2024-11-02 03:24:01', 'T3', 'B12', 'OPS-2WYSZ', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-VYARG', 'Unnati Kalita', 'Ops', 'Agent', '2024-10-05', '2024-11-01 05:10:27', '2024-12-20 08:51:52', 'T3', 'B12', 'SEC-K0S3U', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-2VTV7', 'Garima Bhagat', 'Ops', 'Agent', '2024-12-20', '2024-11-05 01:30:31', '2024-11-14 02:40:06', 'T3', 'B12', 'RET-TPP4T', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-Y9FL6', 'Charita Mital', 'Ops', 'Agent', '2024-11-13', '2024-10-19 02:08:09', '2024-11-27 10:22:48', 'T3', 'B12', 'MTC-CSOXD', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-L0M8W', 'Chandani Kunda', 'Ops', 'Agent', '2024-11-01', '2024-11-19 10:06:15', '2024-12-26 05:29:14', 'T3', 'B12', 'RET-93Y8B', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-C3HFH', 'Unnati Agrawal', 'Ops', 'Agent', '2024-10-17', '2024-10-26 23:24:47', '2024-12-27 19:08:48', 'T3', 'B12', 'RET-EQHJE', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-CBGQ9', 'Deepa Aggarwal', 'Ops', 'Agent', '2024-12-25', '2024-12-12 07:09:57', '2024-12-16 02:50:10', 'T3', 'B12', 'CC-49PS8', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-T1ODU', 'Rudra Gupta', 'Ops', 'Agent', '2024-11-03', '2024-10-22 16:15:48', '2024-10-26 22:46:51', 'T3', 'B12', 'RET-OBZUA', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-LVK2R', 'Leela Raju', 'Ops', 'Agent', '2024-10-16', '2024-11-28 15:32:48', '2024-10-27 18:29:41', 'T3', 'B12', 'GH-FS5WV', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-ZEI68', 'Sai Bera', 'Ops', 'Agent', '2024-12-25', '2024-10-17 07:51:10', '2024-12-10 03:06:53', 'T3', 'B12', 'OPS-VABKE', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-KSIEX', 'Ubika Chokshi', 'Ops', 'Agent', '2024-10-11', '2024-12-30 10:57:27', '2024-11-24 11:27:15', 'T3', 'B12', 'GH-475A9', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-U3MDI', 'Oscar Sama', 'Ops', 'Agent', '2024-11-28', '2024-10-10 13:08:42', '2024-12-16 13:31:43', 'T3', 'B12', 'RET-TFMY1', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-CEKUT', 'Sudiksha Ramesh', 'Ops', 'Agent', '2024-11-13', '2024-10-11 20:44:40', '2024-11-05 16:49:02', 'T3', 'B12', 'RET-WAYS6', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-4EC10', 'Ryan Wable', 'Ops', 'Agent', '2024-12-14', '2024-11-19 00:17:04', '2024-12-05 10:14:28', 'T3', 'B12', 'CC-WP6P2', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-3OACO', 'Nidra Bora', 'Ops', 'Agent', '2024-12-12', '2024-10-22 10:00:11', '2024-10-13 08:03:32', 'T3', 'B12', 'SEC-FQFE0', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-5618K', 'Samaksh Tandon', 'Ops', 'Agent', '2024-11-10', '2024-12-12 12:16:26', '2024-11-06 05:42:45', 'T3', 'B12', 'CC-6VX3R', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-IVDLU', 'Champak Kanda', 'Ops', 'Agent', '2024-11-09', '2024-12-11 01:37:15', '2024-12-16 16:34:40', 'T3', 'B12', 'GH-39BDN', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-R9WIK', 'Onveer Johal', 'Ops', 'Agent', '2024-12-05', '2024-12-07 02:16:07', '2024-10-19 02:49:28', 'T3', 'B12', 'RET-GZLT5', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-KBU1X', 'Ekta Thaker', 'Ops', 'Agent', '2024-10-01', '2024-10-06 23:41:21', '2024-10-09 00:32:47', 'T3', 'B12', 'RET-UPW45', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-IKUEL', 'Jalsa Salvi', 'Ops', 'Agent', '2024-12-17', '2024-12-21 13:43:30', '2024-11-13 12:08:45', 'T3', 'B12', 'OPS-UNSYT', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-H7U7E', 'Krish Bahri', 'Ops', 'Agent', '2024-12-20', '2024-11-28 21:17:02', '2024-11-02 02:00:05', 'T3', 'B12', 'MTC-VDFQN', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-2SEQH', 'Tanveer Rajan', 'Ops', 'Agent', '2024-10-03', '2024-10-26 16:05:47', '2024-10-09 05:57:12', 'T3', 'B12', 'SEC-TSVCF', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-TWQS1', 'Yatan Aurora', 'Ops', 'Agent', '2024-12-18', '2024-12-04 19:52:10', '2024-11-17 05:05:31', 'T3', 'B12', 'GH-D2T2O', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-CW1Q2', 'Krishna Kota', 'Ops', 'Agent', '2024-11-25', '2024-12-19 10:27:31', '2024-11-30 01:15:39', 'T3', 'B12', 'GH-GPVZ6', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-HSANR', 'Edhitha Char', 'Ops', 'Agent', '2024-11-28', '2024-12-01 20:04:14', '2024-12-17 04:49:59', 'T3', 'B12', 'MTC-71E4X', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-NX9A8', 'Zayyan Patla', 'Ops', 'Agent', '2024-10-27', '2024-10-19 18:14:40', '2024-11-03 23:13:12', 'T3', 'B12', 'GH-XR0HT', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-TZTCC', 'Oscar Vasa', 'Ops', 'Agent', '2024-11-06', '2024-12-11 07:55:23', '2024-11-07 21:44:52', 'T3', 'B12', 'CC-91AXP', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-VLO4Q', 'Yagnesh Bhardwaj', 'Ops', 'Agent', '2024-12-08', '2024-10-26 15:27:23', '2024-12-28 20:37:16', 'T3', 'B12', 'SEC-JHBJW', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-GANYZ', 'Wakeeta Mammen', 'Ops', 'Agent', '2024-10-23', '2024-11-11 04:13:53', '2024-11-26 08:51:57', 'T3', 'B12', 'RET-QMD0N', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-GN21S', 'Gagan Dugal', 'Ops', 'Agent', '2024-12-18', '2024-10-19 10:16:37', '2024-10-21 04:44:33', 'T3', 'B12', 'RET-QYJ6P', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-4VMZG', 'Bhanumati Krishna', 'Ops', 'Agent', '2024-10-09', '2024-12-04 00:20:09', '2024-11-29 07:18:27', 'T3', 'B12', 'GH-79D6W', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-57K6P', 'Warda Vyas', 'Ops', 'Agent', '2024-11-11', '2024-11-23 03:13:34', '2024-11-05 08:13:03', 'T3', 'B12', 'SEC-O0WGU', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-NG7H4', 'Anusha Vohra', 'Ops', 'Agent', '2024-10-18', '2024-10-03 18:34:31', '2024-12-18 09:40:23', 'T3', 'B12', 'OPS-2HCSA', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-T8I58', 'Chandran Bajwa', 'Ops', 'Agent', '2024-10-06', '2024-12-29 20:07:06', '2024-10-11 16:41:40', 'T3', 'B12', 'SEC-FHCZN', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-1YHJ5', 'Leena Dass', 'Ops', 'Agent', '2024-10-26', '2024-11-03 06:52:47', '2024-11-12 16:37:48', 'T3', 'B12', 'RET-NIUQ7', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-FZ8XB', 'Benjamin Mander', 'Ops', 'Agent', '2024-11-22', '2024-10-31 11:50:05', '2024-12-03 01:54:30', 'T3', 'B12', 'GH-ZTWCO', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-JDW8F', 'Faris Khalsa', 'Ops', 'Agent', '2024-12-11', '2024-11-10 00:21:43', '2024-12-04 17:52:51', 'T3', 'B12', 'CC-A81I3', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-ZX3KB', 'Chakrika Tripathi', 'Ops', 'Agent', '2024-11-19', '2024-11-26 19:17:24', '2024-10-20 13:07:58', 'T3', 'B12', 'OPS-SDV6K', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-PQIE3', 'Osha Mangat', 'Ops', 'Agent', '2024-11-16', '2024-10-08 06:55:52', '2024-12-01 05:29:20', 'T3', 'B12', 'RET-DX51C', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-MQ7NK', 'Zilmil Rau', 'Ops', 'Agent', '2024-12-13', '2024-10-29 07:43:00', '2024-10-12 11:03:41', 'T3', 'B12', 'RET-827IC', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-YACKU', 'Falan Khalsa', 'Ops', 'Agent', '2024-11-12', '2024-10-29 12:47:01', '2024-12-11 03:38:44', 'T3', 'B12', 'SEC-2EMW4', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-GD1PG', 'Lavanya Walla', 'Ops', 'Agent', '2024-10-03', '2024-12-03 11:02:30', '2024-11-15 05:45:27', 'T3', 'B12', 'GH-BVI48', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-2JFW7', 'Aahana Dey', 'Ops', 'Agent', '2024-12-09', '2024-11-01 01:05:24', '2024-10-07 16:45:42', 'T3', 'B12', 'CC-H4W6Z', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-L2EY5', 'Max Bhatia', 'Ops', 'Agent', '2024-11-13', '2024-12-06 06:48:16', '2024-11-24 00:07:17', 'T3', 'B12', 'SEC-ZME9C', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-R042H', 'Ganga Mannan', 'Ops', 'Agent', '2024-10-10', '2024-11-29 10:36:00', '2024-12-11 23:01:11', 'T3', 'B12', 'MTC-93M54', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-AFJ3Z', 'Charvi Sahota', 'Ops', 'Agent', '2024-11-16', '2024-12-17 06:47:28', '2024-12-20 17:57:15', 'T3', 'B12', 'SEC-JHHEE', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-LS41M', 'Raghav Varkey', 'Ops', 'Agent', '2024-10-17', '2024-11-24 22:51:33', '2024-12-12 16:39:19', 'T3', 'B12', 'RET-1ZYPA', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-61ZW4', 'Jonathan Dubey', 'Ops', 'Agent', '2024-10-11', '2024-12-12 19:12:45', '2024-12-21 14:31:52', 'T3', 'B12', 'CC-Q418V', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-P3M5K', 'Dayamai Dutta', 'Ops', 'Agent', '2024-12-17', '2024-12-15 16:33:21', '2024-10-26 10:50:37', 'T3', 'B12', 'GH-IOUKV', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-8Q0VI', 'Matthew Sachar', 'Ops', 'Agent', '2024-10-27', '2024-12-27 03:03:12', '2024-11-09 05:56:18', 'T3', 'B12', 'CC-891M3', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-87S35', 'Daksh Mane', 'Ops', 'Agent', '2024-12-07', '2024-12-23 14:15:59', '2024-11-12 22:40:43', 'T3', 'B12', 'GH-R6K1H', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-1K4RA', 'Raagini Rattan', 'Ops', 'Agent', '2024-11-12', '2024-12-09 23:57:37', '2024-12-21 23:57:47', 'T3', 'B12', 'CC-YQ08R', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-EJ1B9', 'Shivani Handa', 'Ops', 'Agent', '2024-12-23', '2024-12-27 01:06:49', '2024-11-18 13:08:59', 'T3', 'B12', 'GH-BJ3IQ', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-TRS10', 'Anvi Wali', 'Ops', 'Agent', '2024-11-03', '2024-10-01 18:01:26', '2024-10-20 22:50:28', 'T3', 'B12', 'CC-UL44K', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-C8I3R', 'Gayathri Dara', 'Ops', 'Agent', '2024-10-14', '2024-12-02 11:03:29', '2024-11-04 03:20:22', 'T3', 'B12', 'MTC-RNVUT', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-UX92U', 'Luke Kota', 'Ops', 'Agent', '2024-12-20', '2024-10-25 04:08:07', '2024-12-07 11:43:45', 'T3', 'B12', 'CC-U1Y3H', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-KC7CI', 'Vritti Ravel', 'Ops', 'Agent', '2024-11-22', '2024-10-16 00:07:10', '2024-10-14 01:14:31', 'T3', 'B12', 'CC-GEFZS', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-N71IM', 'Krishna Vala', 'Ops', 'Agent', '2024-11-23', '2024-10-16 00:29:19', '2024-12-16 06:32:13', 'T3', 'B12', 'RET-SCVQD', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-NEFGH', 'Michael Borah', 'Ops', 'Agent', '2024-12-13', '2024-12-09 03:27:47', '2024-11-10 11:10:32', 'T3', 'B12', 'RET-WWPT8', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-7IW14', 'Pavani Saxena', 'Ops', 'Agent', '2024-12-27', '2024-10-12 18:12:21', '2024-11-05 08:50:11', 'T3', 'B12', 'CC-DZ9QT', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-RRWP4', 'Suhani Yogi', 'Ops', 'Agent', '2024-12-06', '2024-12-09 02:41:18', '2024-12-14 10:28:43', 'T3', 'B12', 'GH-9MRUH', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-W5SM8', 'Ucchal Karan', 'Ops', 'Agent', '2024-11-18', '2024-10-07 19:32:36', '2024-11-16 21:00:14', 'T3', 'B12', 'CC-ZWM7C', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-M0KMG', 'Isaac Nath', 'Ops', 'Agent', '2024-11-10', '2024-10-21 06:22:52', '2024-10-10 10:08:12', 'T3', 'B12', 'CC-302KW', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-ZXA5U', 'Charles Doshi', 'Ops', 'Agent', '2024-11-28', '2024-11-30 14:41:25', '2024-12-09 17:33:04', 'T3', 'B12', 'SEC-LQMZ8', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-M2TTQ', 'Sneha Chauhan', 'Ops', 'Agent', '2024-12-09', '2024-12-18 10:45:31', '2024-12-08 06:50:11', 'T3', 'B12', 'SEC-GIJFQ', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-253GM', 'Mason Ranganathan', 'Ops', 'Agent', '2024-10-06', '2024-11-12 11:58:07', '2024-10-30 04:30:33', 'T3', 'B12', 'MTC-YUHS9', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-LJE09', 'Yashasvi Mitra', 'Ops', 'Agent', '2024-12-21', '2024-10-23 14:42:55', '2024-10-10 09:56:14', 'T3', 'B12', 'OPS-5ZBK9', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-DQ0OZ', 'Vivaan Kota', 'Ops', 'Agent', '2024-11-08', '2024-10-01 13:05:06', '2024-11-08 22:13:19', 'T3', 'B12', 'OPS-K7D5Y', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-KHDPA', 'Anusha Krishnamurthy', 'Ops', 'Agent', '2024-10-02', '2024-11-17 20:43:58', '2024-10-08 04:29:56', 'T3', 'B12', 'SEC-WGK4J', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-1PIWQ', 'Yashvi Koshy', 'Ops', 'Agent', '2024-10-21', '2024-11-28 15:09:52', '2024-11-01 14:25:12', 'T3', 'B12', 'OPS-UPDHG', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-Z9UMT', 'Girish Kunda', 'Ops', 'Agent', '2024-12-30', '2024-12-24 15:12:12', '2024-10-31 14:32:09', 'T3', 'B12', 'SEC-3MFA3', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-A40NW', 'Zinal Date', 'Ops', 'Agent', '2024-12-02', '2024-11-20 21:53:28', '2024-12-11 18:16:48', 'T3', 'B12', 'GH-ZV6B2', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-XZT50', 'Naveen Pau', 'Ops', 'Agent', '2024-10-28', '2024-10-08 22:13:10', '2024-10-10 09:11:07', 'T3', 'B12', 'GH-2WNXY', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-O1B54', 'Chandani Rajan', 'Ops', 'Agent', '2024-12-25', '2024-10-15 21:39:08', '2024-12-19 09:12:45', 'T3', 'B12', 'SEC-RD7OH', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-MX5ID', 'Xavier Soni', 'Ops', 'Agent', '2024-11-30', '2024-11-24 00:01:03', '2024-12-27 11:25:33', 'T3', 'B12', 'MTC-Y7TNI', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-GV1QW', 'Ekbal Pai', 'Ops', 'Agent', '2024-12-04', '2024-11-03 12:59:34', '2024-11-15 13:12:25', 'T3', 'B12', 'MTC-IHDXU', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-CEZNR', 'Anjali Dada', 'Ops', 'Agent', '2024-11-05', '2024-11-25 22:14:55', '2024-11-10 20:27:42', 'T3', 'B12', 'GH-RBXZ7', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-33FUE', 'Kavya Goel', 'Ops', 'Agent', '2024-11-20', '2024-12-18 08:29:00', '2024-10-07 10:40:59', 'T3', 'B12', 'MTC-RVQBK', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-7RXIQ', 'Manbir Mitter', 'Ops', 'Agent', '2024-10-18', '2024-10-17 10:25:31', '2024-11-06 21:24:34', 'T3', 'B12', 'RET-EEKM3', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-AZ0VC', 'Mason Vala', 'Ops', 'Agent', '2024-10-28', '2024-11-26 23:41:11', '2024-11-22 14:15:27', 'T3', 'B12', 'CC-ZEXPD', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-W4CW8', 'Vivaan Khatri', 'Ops', 'Agent', '2024-12-25', '2024-11-02 23:40:34', '2024-12-02 07:52:31', 'T3', 'B12', 'MTC-7Q4N7', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-PQ306', 'Ronith Roy', 'Ops', 'Agent', '2024-11-01', '2024-10-16 08:59:16', '2024-12-01 01:52:31', 'T3', 'B12', 'CC-139ML', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-ADT8F', 'Tejas Chakraborty', 'Ops', 'Agent', '2024-11-09', '2024-10-11 23:11:37', '2024-10-08 18:18:42', 'T3', 'B12', 'SEC-P829H', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-555VJ', 'Januja Gaba', 'Ops', 'Agent', '2024-11-09', '2024-12-28 21:23:14', '2024-10-01 05:45:37', 'T3', 'B12', 'SEC-5PYTN', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-DDJLM', 'Ronith Aggarwal', 'Ops', 'Agent', '2024-10-12', '2024-12-03 17:29:22', '2024-11-08 09:40:20', 'T3', 'B12', 'CC-7H7FZ', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-HKGZF', 'Indira Butala', 'Ops', 'Agent', '2024-11-12', '2024-10-21 07:44:03', '2024-11-30 15:09:53', 'T3', 'B12', 'OPS-U6Q5Z', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-VGCLR', 'Anusha Solanki', 'Ops', 'Agent', '2024-12-10', '2024-11-25 13:22:07', '2024-10-29 23:46:42', 'T3', 'B12', 'OPS-0WW4B', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-KKOTV', 'Ria Maharaj', 'Ops', 'Agent', '2024-11-25', '2024-12-15 15:57:21', '2024-11-23 03:06:49', 'T3', 'B12', 'GH-4GPTY', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-RCXH3', 'Priya Karnik', 'Ops', 'Agent', '2024-10-29', '2024-12-07 16:15:00', '2024-11-09 06:04:52', 'T3', 'B12', 'SEC-HHDHJ', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-QB2VZ', 'Tristan Atwal', 'Ops', 'Agent', '2024-10-06', '2024-11-02 01:21:59', '2024-11-19 22:46:24', 'T3', 'B12', 'MTC-EN6AB', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-80U2X', 'Tripti Yohannan', 'Ops', 'Agent', '2024-10-15', '2024-10-12 03:42:20', '2024-10-18 12:24:11', 'T3', 'B12', 'MTC-0ARLM', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-IK6KH', 'Zarna Ramanathan', 'Ops', 'Agent', '2024-12-08', '2024-12-12 19:56:33', '2024-12-25 23:00:30', 'T3', 'B12', 'RET-D3JDW', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-XBECJ', 'Nathan Dada', 'Ops', 'Agent', '2024-11-04', '2024-12-23 11:33:00', '2024-12-02 05:06:04', 'T3', 'B12', 'CC-0CRWE', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-71NPV', 'Nidhi Ganesh', 'Ops', 'Agent', '2024-11-02', '2024-12-17 00:51:09', '2024-10-04 11:30:37', 'T3', 'B12', 'RET-7RH8B', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-IS302', 'Wishi Rattan', 'Ops', 'Agent', '2024-12-30', '2024-11-12 18:24:03', '2024-11-20 09:46:45', 'T3', 'B12', 'SEC-05EBN', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-0C9Z3', 'Siddharth Bera', 'Ops', 'Agent', '2024-12-26', '2024-11-19 07:08:43', '2024-12-14 22:17:04', 'T3', 'B12', 'SEC-KIB5I', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-49CZP', 'Hardik Zacharia', 'Ops', 'Agent', '2024-11-18', '2024-10-07 13:52:22', '2024-11-08 08:57:05', 'T3', 'B12', 'CC-DRBHJ', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-NESK0', 'Nilima Chaudhry', 'Ops', 'Agent', '2024-10-19', '2024-10-20 07:24:50', '2024-10-08 23:12:00', 'T3', 'B12', 'SEC-9DR3F', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-BQF3F', 'Samesh Kakar', 'Ops', 'Agent', '2024-10-08', '2024-10-28 02:40:11', '2024-10-23 04:35:54', 'T3', 'B12', 'CC-3YLLP', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-HUXZ2', 'Fariq Narayan', 'Ops', 'Agent', '2024-10-09', '2024-12-04 14:04:09', '2024-12-21 16:18:49', 'T3', 'B12', 'OPS-FKS6D', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-Q7VZC', 'Suhani Bajwa', 'Ops', 'Agent', '2024-10-26', '2024-11-30 22:40:34', '2024-12-11 18:04:46', 'T3', 'B12', 'RET-D0U3O', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-8YDW8', 'Chakradev Sem', 'Ops', 'Agent', '2024-11-13', '2024-11-15 20:23:10', '2024-10-05 21:55:31', 'T3', 'B12', 'GH-452UF', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-C338G', 'Aradhana Kala', 'Ops', 'Agent', '2024-11-19', '2024-12-17 18:06:16', '2024-10-30 15:22:12', 'T3', 'B12', 'OPS-RD48B', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-SV1QV', 'Ekansh Karpe', 'Ops', 'Agent', '2024-11-19', '2024-12-05 13:00:07', '2024-10-11 10:29:02', 'T3', 'B12', 'SEC-EY5CB', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-9HY3J', 'Aditya Sane', 'Ops', 'Agent', '2024-10-07', '2024-12-12 22:49:44', '2024-12-05 16:13:09', 'T3', 'B12', 'CC-LRLMW', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-9Z84G', 'Ekbal Mandal', 'Ops', 'Agent', '2024-11-28', '2024-10-11 04:46:28', '2024-10-07 16:10:34', 'T3', 'B12', 'RET-6UUNM', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-J8GCU', 'Riya Chander', 'Ops', 'Agent', '2024-11-07', '2024-10-20 15:07:49', '2024-11-06 09:52:31', 'T3', 'B12', 'OPS-64RKF', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-R7Y2S', 'Oni Raju', 'Ops', 'Agent', '2024-12-17', '2024-12-24 17:20:33', '2024-12-10 15:46:11', 'T3', 'B12', 'GH-7WBPA', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-EMWH1', 'Yashodhara Lata', 'Ops', 'Agent', '2024-11-09', '2024-11-26 03:04:47', '2024-12-22 17:17:59', 'T3', 'B12', 'MTC-ILQKS', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-E1HP3', 'Jack Sant', 'Ops', 'Agent', '2024-12-28', '2024-11-26 20:36:25', '2024-11-06 21:45:36', 'T3', 'B12', 'OPS-LZG1N', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-B2ORP', 'Avi Hayer', 'Ops', 'Agent', '2024-11-24', '2024-10-09 12:26:19', '2024-12-11 18:46:07', 'T3', 'B12', 'CC-0U9OF', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-2EU72', 'Ranbir Raval', 'Ops', 'Agent', '2024-10-26', '2024-11-27 05:14:55', '2024-10-11 12:36:54', 'T3', 'B12', 'GH-DA3RS', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-7YX93', 'Abhimanyu Mandal', 'Ops', 'Agent', '2024-12-13', '2024-10-22 05:45:10', '2024-12-18 11:52:32', 'T3', 'B12', 'OPS-ZYXDG', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-LMOI2', 'Netra Tiwari', 'Ops', 'Agent', '2024-12-26', '2024-12-17 06:10:14', '2024-12-10 05:19:58', 'T3', 'B12', 'GH-KJXM0', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-N9JF8', 'Robert Nagi', 'Ops', 'Agent', '2024-11-05', '2024-12-17 00:17:08', '2024-10-25 03:19:35', 'T3', 'B12', 'RET-89WZT', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-OOYJO', 'Abhiram Lad', 'Ops', 'Agent', '2024-10-23', '2024-10-09 20:20:01', '2024-12-05 15:10:42', 'T3', 'B12', 'CC-L6GIU', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-8ZWQ6', 'Zehaan Bail', 'Ops', 'Agent', '2024-11-01', '2024-10-28 00:35:30', '2024-11-28 14:13:54', 'T3', 'B12', 'MTC-1FU4L', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-57YSY', 'Parth Hayer', 'Ops', 'Agent', '2024-12-29', '2024-10-31 10:07:28', '2024-12-12 18:53:26', 'T3', 'B12', 'MTC-4NHSH', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-11HE7', 'Warda Sharma', 'Ops', 'Agent', '2024-11-07', '2024-10-28 07:39:17', '2024-10-04 17:56:49', 'T3', 'B12', 'MTC-430R3', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-2W0IV', 'Hardik Chaudhari', 'Ops', 'Agent', '2024-11-10', '2024-10-19 15:44:34', '2024-10-10 18:58:12', 'T3', 'B12', 'GH-BJZQE', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-AGONX', 'Deepa Subramaniam', 'Ops', 'Agent', '2024-12-15', '2024-12-25 19:09:44', '2024-10-15 23:31:31', 'T3', 'B12', 'SEC-I5F08', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-KS52R', 'Vaishnavi Sule', 'Ops', 'Agent', '2024-11-20', '2024-12-03 00:17:25', '2024-10-29 22:00:03', 'T3', 'B12', 'MTC-0JKVX', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-B97HP', 'Warinder Ramesh', 'Ops', 'Agent', '2024-10-30', '2024-10-16 16:31:50', '2024-11-03 13:21:28', 'T3', 'B12', 'RET-8LXSM', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-BXCEY', 'Chandresh Chanda', 'Ops', 'Agent', '2024-10-10', '2024-11-01 15:21:12', '2024-12-17 08:55:14', 'T3', 'B12', 'SEC-Z0E1O', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-M4H2X', 'Jasmit Baria', 'Ops', 'Agent', '2024-10-03', '2024-10-14 07:15:43', '2024-12-12 05:26:11', 'T3', 'B12', 'SEC-9R98M', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-ENMQM', 'Charita Mital', 'Ops', 'Agent', '2024-11-01', '2024-11-23 08:06:51', '2024-11-25 05:50:30', 'T3', 'B12', 'GH-QS6EG', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-KGY9I', 'Nirja Puri', 'Ops', 'Agent', '2024-12-07', '2024-10-12 22:07:55', '2024-11-23 03:36:34', 'T3', 'B12', 'MTC-3TI14', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-ZX1I2', 'Yauvani Bera', 'Ops', 'Agent', '2024-10-31', '2024-12-08 14:28:00', '2024-10-25 01:52:04', 'T3', 'B12', 'MTC-QIXQT', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-6H8J0', 'Upkaar Batta', 'Ops', 'Agent', '2024-10-19', '2024-10-04 13:35:56', '2024-12-20 14:01:29', 'T3', 'B12', 'RET-1DAEG', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-0N9UB', 'Yachana Contractor', 'Ops', 'Agent', '2024-10-30', '2024-11-03 12:43:53', '2024-12-21 17:02:06', 'T3', 'B12', 'MTC-3HMLR', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-5QVPH', 'Mason Sawhney', 'Ops', 'Agent', '2024-10-14', '2024-10-22 15:37:25', '2024-10-22 14:32:02', 'T3', 'B12', 'MTC-R5269', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-JW5XY', 'Ishaan Sachdeva', 'Ops', 'Agent', '2024-11-19', '2024-10-15 07:42:21', '2024-12-28 22:14:08', 'T3', 'B12', 'RET-0NPLO', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-0FBZM', 'Mason Sethi', 'Ops', 'Agent', '2024-11-14', '2024-11-04 07:17:30', '2024-12-09 06:13:21', 'T3', 'B12', 'CC-FCDR7', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-3H9OZ', 'Avi Tara', 'Ops', 'Agent', '2024-12-16', '2024-10-12 01:49:15', '2024-10-22 12:26:39', 'T3', 'B12', 'RET-1FL31', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-5E6WI', 'Rehaan Golla', 'Ops', 'Agent', '2024-10-12', '2024-12-25 12:04:02', '2024-10-07 08:05:35', 'T3', 'B12', 'MTC-QKXYE', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-QWE7U', 'Vanya Goswami', 'Ops', 'Agent', '2024-11-14', '2024-12-15 01:31:39', '2024-12-23 12:11:25', 'T3', 'B12', 'GH-2ANEV', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-3CEKX', 'Saumya Date', 'Ops', 'Agent', '2024-10-17', '2024-10-19 09:59:59', '2024-10-21 12:52:16', 'T3', 'B12', 'SEC-L9F9E', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-E2UBS', 'Pooja Dhingra', 'Ops', 'Agent', '2024-12-26', '2024-11-02 18:58:39', '2024-12-12 17:11:48', 'T3', 'B12', 'MTC-4TDTG', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-SI5MN', 'Mohini Varkey', 'Ops', 'Agent', '2024-12-10', '2024-12-23 09:28:31', '2024-10-30 04:38:39', 'T3', 'B12', 'OPS-J1ESM', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-K668L', 'Harshil Bhalla', 'Ops', 'Agent', '2024-12-19', '2024-10-25 06:03:27', '2024-11-21 21:26:10', 'T3', 'B12', 'RET-9X4VF', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-NQFZP', 'Avi Kari', 'Ops', 'Agent', '2024-10-10', '2024-12-16 02:14:02', '2024-10-18 08:49:52', 'T3', 'B12', 'CC-7Z3I8', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-4DSF4', 'Vasana Soman', 'Ops', 'Agent', '2024-12-19', '2024-10-01 19:07:46', '2024-10-17 22:25:32', 'T3', 'B12', 'GH-M9KGL', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-7L645', 'Wishi Naidu', 'Ops', 'Agent', '2024-10-21', '2024-10-18 22:44:52', '2024-10-14 13:28:37', 'T3', 'B12', 'CC-O4ASX', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-DZVFF', 'Tara Madan', 'Ops', 'Agent', '2024-11-10', '2024-12-09 12:16:14', '2024-10-29 16:06:35', 'T3', 'B12', 'GH-T8N8V', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-DBYND', 'Upadhriti Doctor', 'Ops', 'Agent', '2024-10-21', '2024-10-20 04:09:24', '2024-10-02 19:16:04', 'T3', 'B12', 'CC-EVC4D', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-R5WLW', 'Bishakha Menon', 'Ops', 'Agent', '2024-11-22', '2024-10-30 04:22:11', '2024-12-22 22:14:47', 'T3', 'B12', 'MTC-5C8H3', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-2R0IG', 'Manan Walla', 'Ops', 'Agent', '2024-11-21', '2024-10-30 05:59:59', '2024-10-28 11:12:31', 'T3', 'B12', 'OPS-A2J0Z', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-3FKXP', 'Balvan Ganesan', 'Ops', 'Agent', '2024-10-05', '2024-11-17 00:17:38', '2024-12-23 08:57:12', 'T3', 'B12', 'SEC-PY0WS', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-XTVUA', 'Owen Tella', 'Ops', 'Agent', '2024-10-19', '2024-11-03 14:05:16', '2024-10-30 03:46:52', 'T3', 'B12', 'GH-ILRJN', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-PHVPQ', 'Gopal Zacharia', 'Ops', 'Agent', '2024-12-21', '2024-12-28 16:06:36', '2024-11-24 17:24:10', 'T3', 'B12', 'SEC-2NWWD', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-AR8FU', 'Ikbal Bail', 'Ops', 'Agent', '2024-10-16', '2024-12-21 08:15:17', '2024-10-29 20:17:22', 'T3', 'B12', 'GH-CDNZ6', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-YOBI2', 'Adya Datta', 'Ops', 'Agent', '2024-10-24', '2024-10-27 22:58:10', '2024-11-04 13:56:39', 'T3', 'B12', 'OPS-VNL4C', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-DFJVX', 'Brijesh Chaudhary', 'Ops', 'Agent', '2024-10-05', '2024-11-25 18:38:17', '2024-10-21 04:58:13', 'T3', 'B12', 'OPS-8YWK5', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-KKTY8', 'Udarsh Guha', 'Ops', 'Agent', '2024-10-19', '2024-10-05 11:22:51', '2024-11-01 10:07:57', 'T3', 'B12', 'CC-VYBFE', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-2LNWA', 'Gaurangi Manne', 'Ops', 'Agent', '2024-12-01', '2024-11-22 02:31:13', '2024-11-21 06:31:13', 'T3', 'B12', 'MTC-F5VE3', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-021JH', 'Girish Arya', 'Ops', 'Agent', '2024-11-28', '2024-12-23 01:34:09', '2024-10-19 14:04:27', 'T3', 'B12', 'GH-P07DZ', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-Y158N', 'Veer Sachdev', 'Ops', 'Agent', '2024-12-09', '2024-12-12 11:23:57', '2024-11-18 04:59:32', 'T3', 'B12', 'CC-VUNMX', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-69S21', 'Samarth Butala', 'Ops', 'Agent', '2024-12-06', '2024-10-09 09:25:54', '2024-11-07 07:42:17', 'T3', 'B12', 'GH-HODVL', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-IAAE4', 'Janaki Loyal', 'Ops', 'Agent', '2024-11-05', '2024-12-25 22:31:45', '2024-12-09 05:41:10', 'T3', 'B12', 'CC-6DJKF', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-OWB05', 'Manthan Naidu', 'Ops', 'Agent', '2024-11-22', '2024-11-12 06:44:22', '2024-11-15 11:39:02', 'T3', 'B12', 'OPS-TKJEK', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-8PJ9C', 'Simon Barman', 'Ops', 'Agent', '2024-11-05', '2024-10-20 04:23:42', '2024-11-07 21:04:52', 'T3', 'B12', 'GH-AVBXN', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-SPQQQ', 'Saanvi Prabhakar', 'Ops', 'Agent', '2024-11-26', '2024-10-14 21:22:24', '2024-11-16 09:30:53', 'T3', 'B12', 'SEC-Z6Z3T', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-L6576', 'Rohan Menon', 'Ops', 'Agent', '2024-12-05', '2024-12-22 05:13:11', '2024-10-18 18:14:08', 'T3', 'B12', 'MTC-G6J1K', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-LDS45', 'Vasana D’Alia', 'Ops', 'Agent', '2024-10-15', '2024-11-30 22:32:07', '2024-11-22 19:56:47', 'T3', 'B12', 'SEC-1GAFN', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-GT24H', 'Janani Kata', 'Ops', 'Agent', '2024-12-09', '2024-11-13 06:49:41', '2024-12-24 07:56:51', 'T3', 'B12', 'GH-ENAWI', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-RG6L2', 'Vyanjana Vasa', 'Ops', 'Agent', '2024-10-03', '2024-12-27 21:29:25', '2024-10-24 01:13:24', 'T3', 'B12', 'OPS-EW4R7', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-ZTC88', 'Balhaar Dey', 'Ops', 'Agent', '2024-11-10', '2024-12-13 08:07:23', '2024-10-23 08:23:07', 'T3', 'B12', 'CC-1R01L', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-LW99L', 'Gayathri Ganesh', 'Ops', 'Agent', '2024-11-04', '2024-12-04 08:10:29', '2024-10-12 17:20:12', 'T3', 'B12', 'OPS-EOJ5A', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-JFQ4Y', 'Zayyan Kuruvilla', 'Ops', 'Agent', '2024-11-21', '2024-10-10 19:32:41', '2024-11-26 23:59:14', 'T3', 'B12', 'MTC-ZSVD0', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-DO2TY', 'Lopa Virk', 'Ops', 'Agent', '2024-10-03', '2024-10-17 18:20:37', '2024-12-30 04:44:37', 'T3', 'B12', 'OPS-HA3TK', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-QMKWS', 'Eesha Bhattacharyya', 'Ops', 'Agent', '2024-10-17', '2024-10-29 06:15:20', '2024-10-11 02:26:05', 'T3', 'B12', 'SEC-RZEOS', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-PLFKN', 'Unnati Bassi', 'Ops', 'Agent', '2024-11-06', '2024-11-24 08:52:55', '2024-10-28 05:33:38', 'T3', 'B12', 'GH-5JRIQ', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-TL2RJ', 'Saanvi Khanna', 'Ops', 'Agent', '2024-10-26', '2024-11-13 16:57:57', '2024-11-17 19:45:41', 'T3', 'B12', 'MTC-UEA1Q', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-0NV95', 'Matthew Kashyap', 'Ops', 'Agent', '2024-12-13', '2024-11-30 09:49:07', '2024-11-25 08:18:58', 'T3', 'B12', 'RET-EAU7G', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-CRN11', 'Gaurang Bala', 'Ops', 'Agent', '2024-12-11', '2024-12-09 11:28:17', '2024-10-15 17:30:07', 'T3', 'B12', 'GH-CREQ4', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-2PAXX', 'Damini Chada', 'Ops', 'Agent', '2024-11-19', '2024-10-31 14:08:26', '2024-12-30 21:50:50', 'T3', 'B12', 'OPS-FG2IK', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-MZO9P', 'Kiaan Mani', 'Ops', 'Agent', '2024-10-11', '2024-12-19 05:15:35', '2024-10-08 14:22:00', 'T3', 'B12', 'OPS-83CWI', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-78LPH', 'Azaan Chaudry', 'Ops', 'Agent', '2024-12-09', '2024-12-23 08:01:23', '2024-12-01 01:39:55', 'T3', 'B12', 'CC-B85YV', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-3L2BX', 'Lekha Ghose', 'Ops', 'Agent', '2024-10-05', '2024-11-23 23:19:54', '2024-12-22 21:34:46', 'T3', 'B12', 'CC-OYL5B', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-6W9HD', 'Balveer Dada', 'Ops', 'Agent', '2024-10-25', '2024-11-14 05:58:10', '2024-10-30 19:59:10', 'T3', 'B12', 'OPS-2GW9E', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-DPYYC', 'Robert Chaudhuri', 'Ops', 'Agent', '2024-11-06', '2024-12-24 15:24:21', '2024-12-06 06:42:49', 'T3', 'B12', 'CC-47AMY', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-E89H1', 'Yutika Ravi', 'Ops', 'Agent', '2024-10-11', '2024-10-24 14:33:10', '2024-11-17 19:56:21', 'T3', 'B12', 'CC-ZLW1Y', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-GZ7VC', 'Janaki Sibal', 'Ops', 'Agent', '2024-10-06', '2024-12-30 03:31:49', '2024-10-31 06:42:26', 'T3', 'B12', 'RET-4DUXH', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-1JZWT', 'Simon Saha', 'Ops', 'Agent', '2024-12-02', '2024-11-05 16:14:32', '2024-12-30 17:40:07', 'T3', 'B12', 'RET-RPI3K', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-GD3QY', 'Vihaan Chaudhary', 'Ops', 'Agent', '2024-11-02', '2024-10-15 18:30:46', '2024-12-18 01:40:02', 'T3', 'B12', 'OPS-MG43O', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-C17KE', 'Yashasvi Cherian', 'Ops', 'Agent', '2024-11-13', '2024-11-21 08:55:16', '2024-10-20 22:57:55', 'T3', 'B12', 'GH-YHPG9', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-LUSF3', 'Bhavya Subramanian', 'Ops', 'Agent', '2024-12-08', '2024-12-15 22:35:03', '2024-12-02 22:19:02', 'T3', 'B12', 'CC-IL85F', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-TMJC9', 'Ethan Chad', 'Ops', 'Agent', '2024-10-12', '2024-11-26 00:13:12', '2024-11-02 03:04:42', 'T3', 'B12', 'MTC-64R0D', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-6QMHC', 'Isaiah Boase', 'Ops', 'Agent', '2024-12-27', '2024-12-13 20:12:37', '2024-10-21 20:09:06', 'T3', 'B12', 'GH-4CKAY', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-ZUQQP', 'Jyoti Trivedi', 'Ops', 'Agent', '2024-12-22', '2024-11-06 17:47:09', '2024-10-21 23:25:08', 'T3', 'B12', 'RET-16C2D', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-17EV2', 'Parth Shere', 'Ops', 'Agent', '2024-10-19', '2024-11-17 22:15:01', '2024-10-06 03:22:13', 'T3', 'B12', 'RET-09F70', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-VRWB0', 'Abdul Walia', 'Ops', 'Agent', '2024-11-26', '2024-10-06 11:15:59', '2024-12-12 04:19:12', 'T3', 'B12', 'MTC-1QC0B', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-Y93HZ', 'Rachita Suri', 'Ops', 'Agent', '2024-11-16', '2024-12-04 16:57:35', '2024-10-25 23:12:00', 'T3', 'B12', 'OPS-41DS0', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-UX7UM', 'Bahadurjit Nadig', 'Ops', 'Agent', '2024-12-30', '2024-12-23 18:21:29', '2024-10-03 21:11:06', 'T3', 'B12', 'CC-1L4RW', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-ZV6U7', 'Ekta Subramanian', 'Ops', 'Agent', '2024-12-26', '2024-10-03 10:09:16', '2024-11-11 11:33:44', 'T3', 'B12', 'CC-Q4GP9', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-D1A36', 'Finn Pai', 'Ops', 'Agent', '2024-10-17', '2024-11-27 16:42:27', '2024-11-09 22:33:11', 'T3', 'B12', 'RET-F9XEA', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-DZ1BC', 'Vanya Ram', 'Ops', 'Agent', '2024-10-21', '2024-11-06 01:25:16', '2024-11-19 13:19:20', 'T3', 'B12', 'RET-RC42R', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-YTAGW', 'Tamanna Prabhakar', 'Ops', 'Agent', '2024-12-30', '2024-12-05 12:41:37', '2024-12-19 20:16:08', 'T3', 'B12', 'RET-2KUD0', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-QBD71', 'Triya Parmer', 'Ops', 'Agent', '2024-10-26', '2024-10-21 03:32:03', '2024-11-10 07:16:31', 'T3', 'B12', 'GH-KAKM2', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-M2KG0', 'Anika Balay', 'Ops', 'Agent', '2024-12-05', '2024-10-12 12:33:33', '2024-12-14 13:17:00', 'T3', 'B12', 'CC-5PAKI', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-255TS', 'Gayathri Munshi', 'Ops', 'Agent', '2024-12-01', '2024-12-27 16:40:10', '2024-11-10 08:54:02', 'T3', 'B12', 'SEC-JHZX6', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-4F6OF', 'Dipta Upadhyay', 'Ops', 'Agent', '2024-10-11', '2024-10-04 03:04:03', '2024-11-07 20:59:30', 'T3', 'B12', 'RET-IDYF6', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-G9KAA', 'Chaaya Tank', 'Ops', 'Agent', '2024-10-24', '2024-11-25 21:56:54', '2024-12-14 18:51:38', 'T3', 'B12', 'SEC-8TUE7', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-7ZE1H', 'Shivani Mangal', 'Ops', 'Agent', '2024-10-13', '2024-10-16 16:52:18', '2024-10-10 09:06:42', 'T3', 'B12', 'SEC-GWDDQ', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-GVWVB', 'Gopal Sarma', 'Ops', 'Agent', '2024-10-31', '2024-10-16 02:12:38', '2024-11-27 20:51:41', 'T3', 'B12', 'GH-CVK5C', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-VLGP2', 'Leena Johal', 'Ops', 'Agent', '2024-10-08', '2024-12-13 19:39:53', '2024-11-19 17:47:45', 'T3', 'B12', 'RET-W9QAX', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-NLYZH', 'Anay Borde', 'Ops', 'Agent', '2024-12-02', '2024-10-15 08:16:30', '2024-10-24 20:02:59', 'T3', 'B12', 'RET-161II', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-F3N6Q', 'Isaac Munshi', 'Ops', 'Agent', '2024-12-05', '2024-12-13 12:30:52', '2024-10-29 13:12:18', 'T3', 'B12', 'MTC-2D4VD', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-SERWD', 'Nilima Ganguly', 'Ops', 'Agent', '2024-10-02', '2024-10-10 00:56:43', '2024-11-13 20:10:40', 'T3', 'B12', 'OPS-EMTTA', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-RAMKC', 'Gauri Golla', 'Ops', 'Agent', '2024-12-15', '2024-12-26 18:45:30', '2024-10-31 06:49:29', 'T3', 'B12', 'SEC-KNJBH', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-E8EX5', 'Unnati Ramachandran', 'Ops', 'Agent', '2024-10-19', '2024-12-05 01:15:02', '2024-12-15 22:49:26', 'T3', 'B12', 'CC-4S0XJ', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-9EJ9X', 'Leena Pau', 'Ops', 'Agent', '2024-12-30', '2024-10-27 20:00:51', '2024-11-17 01:12:04', 'T3', 'B12', 'SEC-DTEFK', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-O6N1W', 'Oni Panchal', 'Ops', 'Agent', '2024-10-31', '2024-12-08 20:41:55', '2024-12-15 12:00:12', 'T3', 'B12', 'CC-3HU5V', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-GOADU', 'Harinakshi Borra', 'Ops', 'Agent', '2024-12-16', '2024-12-21 05:07:44', '2024-11-03 11:33:49', 'T3', 'B12', 'MTC-FWFS0', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-FL67F', 'Upma Kumer', 'Ops', 'Agent', '2024-11-07', '2024-11-30 11:14:03', '2024-12-20 14:33:48', 'T3', 'B12', 'SEC-AY34R', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-FRUWA', 'Hemang Varma', 'Ops', 'Agent', '2024-11-27', '2024-10-17 17:14:46', '2024-12-05 22:37:01', 'T3', 'B12', 'MTC-0KMOA', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-SJR1G', 'Lakshit Mukherjee', 'Ops', 'Agent', '2024-11-06', '2024-10-06 00:49:16', '2024-10-16 13:40:09', 'T3', 'B12', 'GH-QZM3I', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-U89NP', 'Widisha Ahluwalia', 'Ops', 'Agent', '2024-12-28', '2024-11-28 06:40:34', '2024-12-27 18:16:58', 'T3', 'B12', 'GH-5KGP7', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-84O0J', 'Veda Samra', 'Ops', 'Agent', '2024-10-27', '2024-11-02 15:10:48', '2024-10-08 16:33:02', 'T3', 'B12', 'SEC-B6QP3', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-TRBSK', 'Tanveer Loke', 'Ops', 'Agent', '2024-11-07', '2024-10-15 20:57:43', '2024-11-18 01:39:15', 'T3', 'B12', 'GH-R2SHW', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-3YM6V', 'Harsh Loke', 'Ops', 'Agent', '2024-10-12', '2024-12-12 11:34:57', '2024-10-21 04:46:40', 'T3', 'B12', 'CC-V15OZ', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-JCTDA', 'Unni Issac', 'Ops', 'Agent', '2024-10-12', '2024-11-06 03:53:50', '2024-12-16 23:05:37', 'T3', 'B12', 'OPS-V0XJI', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-LVG3T', 'Daksha Sanghvi', 'Ops', 'Agent', '2024-12-18', '2024-12-21 14:24:16', '2024-10-27 18:02:34', 'T3', 'B12', 'RET-N74PW', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-YJYSD', 'Saksham Viswanathan', 'Ops', 'Agent', '2024-12-20', '2024-11-30 19:53:26', '2024-10-09 04:48:11', 'T3', 'B12', 'MTC-C0VQB', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-VI0RZ', 'Oeshi Chokshi', 'Ops', 'Agent', '2024-12-08', '2024-11-23 07:13:22', '2024-12-28 00:25:05', 'T3', 'B12', 'GH-L76AN', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-22JY6', 'Faras Bir', 'Ops', 'Agent', '2024-11-22', '2024-12-30 22:13:07', '2024-12-23 03:57:29', 'T3', 'B12', 'MTC-VWGYG', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-RAI6P', 'Warjas Ghosh', 'Ops', 'Agent', '2024-11-06', '2024-12-09 19:20:47', '2024-11-20 03:04:35', 'T3', 'B12', 'GH-J0613', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-KHUYS', 'Ekaja Patel', 'Ops', 'Agent', '2024-10-09', '2024-11-07 06:47:01', '2024-10-05 15:34:26', 'T3', 'B12', 'CC-B35KI', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-3T4J0', 'Anay Sathe', 'Ops', 'Agent', '2024-10-11', '2024-12-14 03:08:59', '2024-10-17 02:01:44', 'T3', 'B12', 'RET-16A12', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-8U1U3', 'Nimrat Chandran', 'Ops', 'Agent', '2024-11-05', '2024-11-21 21:17:04', '2024-10-06 19:25:03', 'T3', 'B12', 'OPS-KUROR', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-WR3M1', 'Netra Balakrishnan', 'Ops', 'Agent', '2024-12-23', '2024-10-26 08:57:15', '2024-12-13 07:37:41', 'T3', 'B12', 'SEC-489MX', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-1CC34', 'Tanveer Anne', 'Ops', 'Agent', '2024-10-13', '2024-11-06 08:15:16', '2024-11-18 12:06:54', 'T3', 'B12', 'MTC-ADMZ4', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-PXZ8M', 'Lucky Chaudhry', 'Ops', 'Agent', '2024-11-22', '2024-12-29 09:03:37', '2024-12-06 22:23:58', 'T3', 'B12', 'SEC-MILJ2', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-ZK16H', 'Manthan Mody', 'Ops', 'Agent', '2024-10-22', '2024-12-05 01:39:52', '2024-12-07 20:18:13', 'T3', 'B12', 'MTC-GBUL3', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-EPEM6', 'Meghana Chadha', 'Ops', 'Agent', '2024-12-30', '2024-10-09 09:14:24', '2024-11-06 18:20:38', 'T3', 'B12', 'GH-G0NL1', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-ZD1BW', 'Tanveer Bava', 'Ops', 'Agent', '2024-10-20', '2024-11-05 05:59:54', '2024-10-01 04:01:33', 'T3', 'B12', 'MTC-59X69', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-Z0521', 'Bimala Suresh', 'Ops', 'Agent', '2024-10-13', '2024-10-05 04:00:47', '2024-10-11 10:32:10', 'T3', 'B12', 'SEC-5GP9N', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-WKU3F', 'Rachita Brahmbhatt', 'Ops', 'Agent', '2024-12-16', '2024-11-11 19:02:09', '2024-10-24 19:31:06', 'T3', 'B12', 'RET-GAGJ2', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-2MQ2P', 'Hemani Nagarajan', 'Ops', 'Agent', '2024-10-26', '2024-10-09 22:20:28', '2024-12-05 01:26:37', 'T3', 'B12', 'RET-D28Z9', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-CVMJQ', 'Anita Bhatia', 'Ops', 'Agent', '2024-10-11', '2024-11-21 16:06:27', '2024-11-12 11:23:30', 'T3', 'B12', 'MTC-KJHJ5', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-2DL9P', 'Bishakha Parekh', 'Ops', 'Agent', '2024-11-01', '2024-10-08 10:19:33', '2024-11-10 22:27:01', 'T3', 'B12', 'RET-D2V59', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-XIU3Y', 'Rishi Balay', 'Ops', 'Agent', '2024-11-12', '2024-12-29 06:34:27', '2024-11-04 07:56:21', 'T3', 'B12', 'CC-5LPQC', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-E4O3S', 'Neelima Dhar', 'Ops', 'Agent', '2024-10-18', '2024-10-20 15:50:19', '2024-10-24 00:42:52', 'T3', 'B12', 'MTC-MIOSE', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-IINGZ', 'Madhav Bhat', 'Ops', 'Agent', '2024-11-12', '2024-10-23 15:29:29', '2024-10-23 00:43:10', 'T3', 'B12', 'CC-4DWVR', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-D6VRW', 'Qasim Garg', 'Ops', 'Agent', '2024-10-17', '2024-10-02 07:00:43', '2024-12-26 15:33:13', 'T3', 'B12', 'SEC-JB8HI', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-6A8SK', 'Anamika Chauhan', 'Ops', 'Agent', '2024-11-20', '2024-11-02 09:16:36', '2024-10-11 01:00:17', 'T3', 'B12', 'RET-5LEIE', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-QI5NU', 'Aashi Gaba', 'Ops', 'Agent', '2024-11-11', '2024-12-10 04:54:09', '2024-10-10 20:14:04', 'T3', 'B12', 'CC-14TE0', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-EF7V9', 'Brinda Upadhyay', 'Ops', 'Agent', '2024-11-01', '2024-10-30 05:00:15', '2024-10-10 00:46:39', 'T3', 'B12', 'GH-SCHXP', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-UL5OS', 'Divya Hegde', 'Ops', 'Agent', '2024-12-05', '2024-11-20 04:30:59', '2024-10-24 12:08:36', 'T3', 'B12', 'RET-GJAHJ', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-ZR2XR', 'Panini Bhavsar', 'Ops', 'Agent', '2024-12-20', '2024-10-26 01:52:51', '2024-12-24 18:41:26', 'T3', 'B12', 'SEC-SOMZX', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-JEHDT', 'Ridhi Venkatesh', 'Ops', 'Agent', '2024-10-30', '2024-12-14 08:13:11', '2024-12-30 01:12:34', 'T3', 'B12', 'MTC-XQBCM', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-PCMKP', 'Pratyush Varkey', 'Ops', 'Agent', '2024-10-25', '2024-11-04 11:07:23', '2024-10-16 14:13:47', 'T3', 'B12', 'RET-IHMGD', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-TQFTZ', 'Fitan Shenoy', 'Ops', 'Agent', '2024-10-03', '2024-10-03 16:40:50', '2024-11-29 22:47:04', 'T3', 'B12', 'RET-8V6F6', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-F9NR4', 'Manbir Parekh', 'Ops', 'Agent', '2024-11-29', '2024-11-01 04:28:12', '2024-12-14 01:07:02', 'T3', 'B12', 'MTC-H2NOZ', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-YDXOY', 'Hardik Sane', 'Ops', 'Agent', '2024-11-10', '2024-12-05 02:47:24', '2024-10-27 04:49:56', 'T3', 'B12', 'OPS-YW93E', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-N9YLN', 'Mohammed Mani', 'Ops', 'Agent', '2024-12-24', '2024-12-06 21:29:38', '2024-12-07 14:27:06', 'T3', 'B12', 'MTC-G7NDY', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-V52W3', 'Upasna Buch', 'Ops', 'Agent', '2024-11-15', '2024-11-23 14:03:08', '2024-12-29 11:56:37', 'T3', 'B12', 'SEC-E4QHP', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-T24IF', 'Azad Prashad', 'Ops', 'Agent', '2024-12-16', '2024-11-06 02:24:59', '2024-10-22 06:45:10', 'T3', 'B12', 'GH-UEN95', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-RLJOY', 'Dalbir Kakar', 'Ops', 'Agent', '2024-10-31', '2024-12-21 02:51:44', '2024-10-31 10:29:30', 'T3', 'B12', 'SEC-1OX2X', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-ETS5Q', 'Rachit Saraf', 'Ops', 'Agent', '2024-10-26', '2024-10-18 08:17:53', '2024-12-19 00:57:34', 'T3', 'B12', 'OPS-RNCVP', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-0BX79', 'Pranav Rege', 'Ops', 'Agent', '2024-10-25', '2024-12-30 04:01:23', '2024-12-05 19:41:35', 'T3', 'B12', 'SEC-IFIM0', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-R3IJQ', 'Girik Varughese', 'Ops', 'Agent', '2024-11-06', '2024-11-03 06:49:43', '2024-10-11 07:09:26', 'T3', 'B12', 'CC-C0409', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-POEMN', 'Anjali Suresh', 'Ops', 'Agent', '2024-10-28', '2024-11-24 22:20:48', '2024-11-14 13:35:47', 'T3', 'B12', 'CC-T7DZH', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-WFN58', 'Ekanta Hegde', 'Ops', 'Agent', '2024-11-03', '2024-11-26 01:04:20', '2024-12-27 00:39:03', 'T3', 'B12', 'CC-1U7QO', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-KRI27', 'Jasmit Bahri', 'Ops', 'Agent', '2024-12-27', '2024-12-15 17:40:12', '2024-11-16 10:41:37', 'T3', 'B12', 'GH-Z1LSR', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-YD85Q', 'Oeshi Srinivasan', 'Ops', 'Agent', '2024-12-29', '2024-10-14 23:37:25', '2024-10-01 06:08:28', 'T3', 'B12', 'SEC-R2HQX', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-6DCXH', 'Libni Choudhary', 'Ops', 'Agent', '2024-12-27', '2024-10-27 11:15:31', '2024-12-18 19:06:23', 'T3', 'B12', 'MTC-9775H', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-ZBXX7', 'Zayyan Dua', 'Ops', 'Agent', '2024-10-02', '2024-12-25 08:24:10', '2024-12-10 20:14:50', 'T3', 'B12', 'MTC-VPKIP', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-Y7TWU', 'Gopal Tata', 'Ops', 'Agent', '2024-10-17', '2024-10-23 22:22:24', '2024-10-07 05:14:29', 'T3', 'B12', 'GH-WNVJG', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-ACZM3', 'Reva Badal', 'Ops', 'Agent', '2024-10-03', '2024-11-04 23:49:43', '2024-12-24 17:20:05', 'T3', 'B12', 'SEC-MRWCS', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-9IHA4', 'Gayathri Suresh', 'Ops', 'Agent', '2024-11-02', '2024-12-04 17:07:25', '2024-12-21 17:30:17', 'T3', 'B12', 'GH-3AZG5', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-BEFG1', 'Shravya Ratta', 'Ops', 'Agent', '2024-10-14', '2024-11-10 07:01:27', '2024-10-13 05:11:33', 'T3', 'B12', 'GH-P1J1T', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-UUO5M', 'Rushil Karan', 'Ops', 'Agent', '2024-10-29', '2024-11-01 15:33:21', '2024-11-06 10:34:27', 'T3', 'B12', 'SEC-1DS5X', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-5FKS7', 'Meghana Chanda', 'Ops', 'Agent', '2024-10-09', '2024-10-09 11:57:17', '2024-11-29 15:34:59', 'T3', 'B12', 'RET-BXN9T', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-IASLF', 'Keya Saraf', 'Ops', 'Agent', '2024-10-25', '2024-11-22 08:01:25', '2024-10-30 07:28:42', 'T3', 'B12', 'SEC-ZTZ6W', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-LSXDH', 'Nandini Sabharwal', 'Ops', 'Agent', '2024-12-25', '2024-11-02 02:09:06', '2024-12-12 13:03:02', 'T3', 'B12', 'OPS-8ACE9', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-5002E', 'Chakradev Kalita', 'Ops', 'Agent', '2024-11-11', '2024-12-27 14:23:26', '2024-10-31 12:25:40', 'T3', 'B12', 'RET-LSDIV', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-O1NTE', 'Zayan Dave', 'Ops', 'Agent', '2024-11-24', '2024-12-16 02:28:00', '2024-11-22 02:39:13', 'T3', 'B12', 'CC-RUUJG', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-G1TLK', 'Bhavini Dubey', 'Ops', 'Agent', '2024-10-29', '2024-11-17 21:41:43', '2024-11-21 20:23:18', 'T3', 'B12', 'CC-5E530', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-95ZDE', 'Dalbir Joshi', 'Ops', 'Agent', '2024-11-07', '2024-10-09 00:50:00', '2024-11-07 22:52:51', 'T3', 'B12', 'SEC-CUYU9', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-MP0UQ', 'Ekbal Warrior', 'Ops', 'Agent', '2024-10-13', '2024-12-17 13:43:06', '2024-10-28 23:33:54', 'T3', 'B12', 'GH-2LF5J', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-N4ZR4', 'Lekha Panchal', 'Ops', 'Agent', '2024-10-01', '2024-12-27 02:40:07', '2024-10-27 08:43:55', 'T3', 'B12', 'MTC-8U66K', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-70W1Z', 'Gopal Soni', 'Ops', 'Agent', '2024-12-21', '2024-10-13 22:04:55', '2024-10-11 16:37:36', 'T3', 'B12', 'SEC-MLFSP', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-44B96', 'Hamsini Ravel', 'Ops', 'Agent', '2024-12-03', '2024-11-11 07:55:44', '2024-12-01 04:39:18', 'T3', 'B12', 'RET-VVPTK', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-22939', 'Victor Zachariah', 'Ops', 'Agent', '2024-12-18', '2024-10-27 01:05:13', '2024-10-03 17:45:42', 'T3', 'B12', 'OPS-PS3ZK', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-UGCJL', 'Jack Taneja', 'Ops', 'Agent', '2024-12-25', '2024-12-16 06:18:54', '2024-11-13 18:37:12', 'T3', 'B12', 'RET-RYW3L', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-7WMAT', 'Noah Chahal', 'Ops', 'Agent', '2024-11-16', '2024-12-12 10:30:07', '2024-10-13 14:40:58', 'T3', 'B12', 'GH-XJCYD', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-A4AW2', 'Darpan Mand', 'Ops', 'Agent', '2024-12-20', '2024-12-25 00:26:49', '2024-11-16 03:12:27', 'T3', 'B12', 'OPS-LSMN0', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-LDKJ0', 'Kiaan Lalla', 'Ops', 'Agent', '2024-11-01', '2024-11-18 11:30:48', '2024-10-28 23:01:13', 'T3', 'B12', 'MTC-D9CR4', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-GEBBH', 'Gautami Bumb', 'Ops', 'Agent', '2024-12-04', '2024-12-28 18:22:00', '2024-10-12 08:58:47', 'T3', 'B12', 'OPS-7TPAE', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-P2V8Y', 'Balendra Sehgal', 'Ops', 'Agent', '2024-10-28', '2024-12-02 09:21:16', '2024-11-28 17:58:03', 'T3', 'B12', 'CC-30VZK', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-8PQQ1', 'Bhanumati Sangha', 'Ops', 'Agent', '2024-11-24', '2024-11-14 20:19:04', '2024-11-02 07:55:58', 'T3', 'B12', 'RET-1EU7H', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-1ZR4O', 'Vihaan Khanna', 'Ops', 'Agent', '2024-11-27', '2024-10-13 15:43:29', '2024-12-18 08:49:57', 'T3', 'B12', 'RET-7UOEK', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-IY3HB', 'Girish Muni', 'Ops', 'Agent', '2024-10-16', '2024-12-09 00:30:00', '2024-12-24 07:15:38', 'T3', 'B12', 'SEC-PBVBD', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-2D0UB', 'Varsha Buch', 'Ops', 'Agent', '2024-12-20', '2024-12-29 19:54:54', '2024-11-28 01:55:14', 'T3', 'B12', 'RET-TB97D', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-JKKUL', 'Gautami Dhaliwal', 'Ops', 'Agent', '2024-12-04', '2024-11-05 06:48:06', '2024-12-20 03:30:52', 'T3', 'B12', 'GH-EZQTP', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-3ZFIE', 'Xavier Purohit', 'Ops', 'Agent', '2024-11-16', '2024-12-29 01:13:04', '2024-11-29 16:26:25', 'T3', 'B12', 'SEC-7NM5T', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-61MDL', 'Vansha Varkey', 'Ops', 'Agent', '2024-11-03', '2024-10-15 05:30:12', '2024-11-07 15:10:14', 'T3', 'B12', 'RET-1G3TM', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-R6KEC', 'Avni Sharaf', 'Ops', 'Agent', '2024-12-03', '2024-11-30 03:00:18', '2024-12-21 19:54:56', 'T3', 'B12', 'CC-SI0JN', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-KIVP1', 'Ekaja Gola', 'Ops', 'Agent', '2024-10-22', '2024-12-15 01:07:32', '2024-11-25 03:25:17', 'T3', 'B12', 'SEC-2Q2FK', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-XVKVE', 'Balhaar Sant', 'Ops', 'Agent', '2024-11-18', '2024-10-25 16:58:46', '2024-12-08 05:48:00', 'T3', 'B12', 'CC-ZHYQ0', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-KMFHW', 'Ayush Din', 'Ops', 'Agent', '2024-10-25', '2024-11-03 02:12:49', '2024-10-07 13:46:54', 'T3', 'B12', 'OPS-L2E6N', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-1KQWU', 'Manbir Sem', 'Ops', 'Agent', '2024-12-22', '2024-12-22 12:58:12', '2024-10-02 13:23:30', 'T3', 'B12', 'GH-DZB8H', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-6420P', 'Thomas Date', 'Ops', 'Agent', '2024-11-16', '2024-12-24 13:33:12', '2024-12-09 19:57:29', 'T3', 'B12', 'MTC-93XF5', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-UCJDT', 'Zehaan Sen', 'Ops', 'Agent', '2024-10-20', '2024-10-21 12:27:50', '2024-12-24 18:13:57', 'T3', 'B12', 'CC-RJKAX', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-U90V0', 'Yashica Sood', 'Ops', 'Agent', '2024-12-13', '2024-12-30 15:20:06', '2024-12-29 05:55:18', 'T3', 'B12', 'RET-D4DTF', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-LXODG', 'Dalaja Mann', 'Ops', 'Agent', '2024-12-04', '2024-11-06 01:27:50', '2024-12-14 18:13:49', 'T3', 'B12', 'CC-I07N2', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-UV9NX', 'Inaya Yohannan', 'Ops', 'Agent', '2024-12-27', '2024-10-06 15:19:14', '2024-11-23 23:28:34', 'T3', 'B12', 'MTC-GN3Y6', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-EFU4O', 'Turvi Trivedi', 'Ops', 'Agent', '2024-11-06', '2024-12-17 09:53:10', '2024-10-26 02:03:12', 'T3', 'B12', 'MTC-O6HCP', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-Y5G3J', 'Amara Banik', 'Ops', 'Agent', '2024-12-11', '2024-10-21 03:16:40', '2024-10-29 06:53:25', 'T3', 'B12', 'CC-FZMI5', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-7AZKO', 'Warhi Chauhan', 'Ops', 'Agent', '2024-12-20', '2024-12-25 01:54:53', '2024-10-02 17:45:40', 'T3', 'B12', 'RET-8XJLH', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-8DDCX', 'Tamanna Gokhale', 'Ops', 'Agent', '2024-11-09', '2024-11-08 01:28:51', '2024-10-31 14:49:24', 'T3', 'B12', 'MTC-5SJMQ', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-ZKXRD', 'Yochana Magar', 'Ops', 'Agent', '2024-11-23', '2024-11-28 14:47:06', '2024-11-15 18:07:51', 'T3', 'B12', 'SEC-WN8LB', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-WNW2N', 'Chandresh Chaudhari', 'Ops', 'Agent', '2024-11-24', '2024-10-26 01:59:39', '2024-10-08 06:36:41', 'T3', 'B12', 'MTC-3TKPE', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-JHVRN', 'Christopher Venkatesh', 'Ops', 'Agent', '2024-10-07', '2024-10-11 19:11:42', '2024-11-09 07:22:35', 'T3', 'B12', 'SEC-BSMS0', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-4BCEN', 'Nicholas Cherian', 'Ops', 'Agent', '2024-10-27', '2024-11-18 04:41:41', '2024-12-25 08:12:25', 'T3', 'B12', 'SEC-8VJ12', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-KGUSM', 'Quincy Din', 'Ops', 'Agent', '2024-12-20', '2024-11-03 11:13:33', '2024-11-05 12:47:17', 'T3', 'B12', 'CC-WGN8Y', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-Z9IQR', 'Arya Bawa', 'Ops', 'Agent', '2024-10-10', '2024-11-20 03:05:34', '2024-11-22 02:40:47', 'T3', 'B12', 'CC-Y0PFS', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-HBXNB', 'Charita Shroff', 'Ops', 'Agent', '2024-11-09', '2024-12-30 04:36:52', '2024-11-11 06:22:51', 'T3', 'B12', 'MTC-6IAOG', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-4WB5O', 'Janya Sehgal', 'Ops', 'Agent', '2024-11-06', '2024-12-28 12:45:50', '2024-12-14 17:35:53', 'T3', 'B12', 'RET-9XIQO', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-1TRBH', 'Udant Murthy', 'Ops', 'Agent', '2024-10-27', '2024-11-05 02:27:57', '2024-10-05 07:59:11', 'T3', 'B12', 'CC-K65LQ', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-QT9DX', 'Vihaan Suri', 'Ops', 'Agent', '2024-12-02', '2024-11-07 22:26:58', '2024-11-05 19:58:21', 'T3', 'B12', 'GH-9P1OI', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-MG5OW', 'Lekha Johal', 'Ops', 'Agent', '2024-12-19', '2024-12-25 00:04:19', '2024-11-04 02:14:37', 'T3', 'B12', 'CC-QSFXP', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-1XNLA', 'Dayita Pillay', 'Ops', 'Agent', '2024-10-21', '2024-12-17 13:40:04', '2024-12-15 07:35:54', 'T3', 'B12', 'CC-TOQA8', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-0YOC2', 'Madhavi Chahal', 'Ops', 'Agent', '2024-12-09', '2024-10-19 23:33:35', '2024-12-07 11:25:57', 'T3', 'B12', 'RET-IHSH0', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-CZCMF', 'Lajita Khurana', 'Ops', 'Agent', '2024-10-26', '2024-10-25 02:23:33', '2024-12-02 03:15:33', 'T3', 'B12', 'CC-4UPY4', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-YI7EY', 'Kala Khatri', 'Ops', 'Agent', '2024-10-24', '2024-10-02 18:07:12', '2024-11-04 00:06:43', 'T3', 'B12', 'RET-QCB8W', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-KVSYL', 'Hemangini Edwin', 'Ops', 'Agent', '2024-10-24', '2024-12-14 09:20:52', '2024-11-05 17:01:28', 'T3', 'B12', 'CC-BKQ7J', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-E6VZY', 'Zaid Chaudhary', 'Ops', 'Agent', '2024-11-02', '2024-10-22 04:21:28', '2024-11-13 02:04:07', 'T3', 'B12', 'OPS-6QH92', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-0PT5Y', 'Nicholas Batta', 'Ops', 'Agent', '2024-10-19', '2024-10-06 17:31:21', '2024-12-11 18:12:57', 'T3', 'B12', 'GH-XFGNL', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-CRT69', 'Yadavi Zacharia', 'Ops', 'Agent', '2024-12-24', '2024-10-20 21:41:50', '2024-11-14 00:58:06', 'T3', 'B12', 'SEC-FETEN', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-BCJY7', 'Gagan Dyal', 'Ops', 'Agent', '2024-10-11', '2024-11-24 10:54:14', '2024-12-16 00:05:29', 'T3', 'B12', 'MTC-ZA307', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-Z0ENI', 'Vinaya Sangha', 'Ops', 'Agent', '2024-12-12', '2024-12-18 00:38:23', '2024-11-11 07:12:32', 'T3', 'B12', 'SEC-3VK36', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-P6FM0', 'Yadavi Bahl', 'Ops', 'Agent', '2024-12-04', '2024-11-30 07:51:17', '2024-12-28 22:09:35', 'T3', 'B12', 'SEC-ILEQ5', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-9Z440', 'Oeshi Saini', 'Ops', 'Agent', '2024-11-22', '2024-10-20 17:22:44', '2024-11-24 15:04:52', 'T3', 'B12', 'OPS-O0TL6', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-D628D', 'Varsha Murty', 'Ops', 'Agent', '2024-11-14', '2024-11-15 05:00:47', '2024-11-04 23:34:47', 'T3', 'B12', 'SEC-9UXIA', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-94ROS', 'Unni Murthy', 'Ops', 'Agent', '2024-11-01', '2024-12-07 09:29:21', '2024-12-01 15:58:57', 'T3', 'B12', 'OPS-X9I2P', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-NB0KT', 'Nathan Varma', 'Ops', 'Agent', '2024-10-04', '2024-10-22 06:04:35', '2024-12-03 20:27:53', 'T3', 'B12', 'CC-Z31YL', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-5018G', 'Faras Rege', 'Ops', 'Agent', '2024-12-20', '2024-10-07 09:30:45', '2024-11-23 07:00:52', 'T3', 'B12', 'CC-QHC1G', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-VMVH5', 'Anmol Rajagopal', 'Ops', 'Agent', '2024-10-07', '2024-12-02 13:19:58', '2024-10-12 21:35:18', 'T3', 'B12', 'SEC-2NZJY', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-851GF', 'Rajata Mandal', 'Ops', 'Agent', '2024-12-14', '2024-12-13 10:34:50', '2024-12-07 09:53:29', 'T3', 'B12', 'CC-R2KP6', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-4208W', 'Daksh Dey', 'Ops', 'Agent', '2024-10-04', '2024-10-01 19:42:52', '2024-12-12 05:18:09', 'T3', 'B12', 'GH-A9QDK', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-BDONM', 'Bhavika Gole', 'Ops', 'Agent', '2024-10-05', '2024-10-04 06:51:40', '2024-12-23 05:23:15', 'T3', 'B12', 'OPS-I1G4D', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-RKXOW', 'Ronith Banerjee', 'Ops', 'Agent', '2024-10-09', '2024-10-18 21:15:50', '2024-11-10 10:31:06', 'T3', 'B12', 'RET-TVHRU', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-GGSU9', 'Dalbir Saini', 'Ops', 'Agent', '2024-10-20', '2024-10-04 09:41:44', '2024-11-20 04:28:35', 'T3', 'B12', 'OPS-HESA6', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-Z73XR', 'Luke Tailor', 'Ops', 'Agent', '2024-10-27', '2024-10-09 10:28:29', '2024-12-17 00:37:00', 'T3', 'B12', 'GH-KP6EH', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-EZDLX', 'Aishani Nagarajan', 'Ops', 'Agent', '2024-11-20', '2024-12-24 13:49:28', '2024-11-21 23:54:41', 'T3', 'B12', 'GH-U64CW', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-JSOSI', 'Finn Date', 'Ops', 'Agent', '2024-12-08', '2024-11-17 07:32:01', '2024-11-20 05:03:59', 'T3', 'B12', 'GH-M1TWX', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-NW1V8', 'Urvashi Chhabra', 'Ops', 'Agent', '2024-12-14', '2024-10-13 16:08:12', '2024-10-19 22:55:16', 'T3', 'B12', 'OPS-J7VKJ', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-JDYFH', 'Zilmil Chakraborty', 'Ops', 'Agent', '2024-12-09', '2024-11-04 00:59:12', '2024-11-17 05:07:15', 'T3', 'B12', 'CC-7IIXW', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-HCIZ4', 'Nicholas Sundaram', 'Ops', 'Agent', '2024-11-11', '2024-12-14 00:50:48', '2024-10-25 00:45:07', 'T3', 'B12', 'CC-23NJQ', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-AGSEX', 'Amara Mand', 'Ops', 'Agent', '2024-12-13', '2024-12-25 04:26:54', '2024-11-20 14:40:15', 'T3', 'B12', 'GH-KDS7R', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-BF0GA', 'Frado Prashad', 'Ops', 'Agent', '2024-10-15', '2024-11-16 23:18:53', '2024-10-19 09:37:49', 'T3', 'B12', 'RET-IB1LZ', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-8HOI7', 'Triya Buch', 'Ops', 'Agent', '2024-10-06', '2024-10-18 00:45:16', '2024-11-02 11:39:57', 'T3', 'B12', 'OPS-GG33V', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-J5B35', 'Upma Pandey', 'Ops', 'Agent', '2024-10-23', '2024-10-12 09:06:59', '2024-12-05 21:23:05', 'T3', 'B12', 'CC-4YYSC', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-16OYX', 'Yash Korpal', 'Ops', 'Agent', '2024-10-29', '2024-12-02 17:21:18', '2024-10-19 10:50:04', 'T3', 'B12', 'SEC-26354', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-CMXNP', 'Bhanumati Pandit', 'Ops', 'Agent', '2024-11-10', '2024-11-09 12:16:32', '2024-11-05 21:40:29', 'T3', 'B12', 'SEC-DTV86', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-IP1PT', 'Nathaniel Buch', 'Ops', 'Agent', '2024-12-23', '2024-12-20 22:31:54', '2024-12-20 04:52:27', 'T3', 'B12', 'CC-JRDL5', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-BU7HF', 'Unnati Badal', 'Ops', 'Agent', '2024-10-03', '2024-12-03 14:55:51', '2024-12-10 07:29:52', 'T3', 'B12', 'SEC-KRR0R', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-077NH', 'Anmol Agate', 'Ops', 'Agent', '2024-12-27', '2024-12-09 15:17:01', '2024-10-07 16:41:45', 'T3', 'B12', 'OPS-Y5X1C', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-2460A', 'Nandini Kari', 'Ops', 'Agent', '2024-12-01', '2024-12-20 06:33:36', '2024-12-26 20:01:01', 'T3', 'B12', 'RET-4BF89', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-0CQV2', 'Jatin Garde', 'Ops', 'Agent', '2024-11-06', '2024-10-14 18:28:01', '2024-12-14 12:05:34', 'T3', 'B12', 'SEC-080SC', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-JTZ8D', 'Farhan Ahluwalia', 'Ops', 'Agent', '2024-11-23', '2024-10-16 18:19:34', '2024-11-19 21:50:24', 'T3', 'B12', 'CC-6G8GD', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-Z5X2I', 'Manya Luthra', 'Ops', 'Agent', '2024-11-30', '2024-12-28 05:12:57', '2024-12-22 23:56:38', 'T3', 'B12', 'OPS-GLO0D', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-7QB9L', 'Pooja Memon', 'Ops', 'Agent', '2024-12-12', '2024-12-06 20:35:29', '2024-12-30 01:53:38', 'T3', 'B12', 'OPS-PZ7QO', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-RDQSF', 'Zashil Sarna', 'Ops', 'Agent', '2024-10-26', '2024-12-28 17:26:49', '2024-10-27 19:33:40', 'T3', 'B12', 'RET-P3EXT', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-C10EX', 'Ekbal Tripathi', 'Ops', 'Agent', '2024-10-15', '2024-12-18 00:57:11', '2024-10-25 16:39:54', 'T3', 'B12', 'OPS-3R3RK', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-C9FOM', 'Omya Sahni', 'Ops', 'Agent', '2024-12-21', '2024-12-04 02:05:44', '2024-10-14 09:03:06', 'T3', 'B12', 'OPS-VUU2O', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-AABJZ', 'Udarsh Date', 'Ops', 'Agent', '2024-11-29', '2024-12-03 15:54:57', '2024-11-15 02:35:18', 'T3', 'B12', 'SEC-L74KH', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-0RMQY', 'Naveen Mohanty', 'Ops', 'Agent', '2024-11-28', '2024-11-19 01:57:31', '2024-10-26 03:17:24', 'T3', 'B12', 'OPS-MLOWI', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-9X1LT', 'Onveer Zachariah', 'Ops', 'Agent', '2024-12-22', '2024-10-07 03:56:46', '2024-10-28 09:45:46', 'T3', 'B12', 'CC-VSZXG', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-2YM5D', 'Zilmil Balay', 'Ops', 'Agent', '2024-12-04', '2024-12-11 08:41:03', '2024-11-01 21:45:01', 'T3', 'B12', 'RET-TD9DH', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-KQWCH', 'Shivansh Sinha', 'Ops', 'Agent', '2024-11-12', '2024-12-26 05:56:54', '2024-10-15 17:53:36', 'T3', 'B12', 'GH-7PI7L', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-P0GEY', 'Turvi Kapadia', 'Ops', 'Agent', '2024-12-23', '2024-12-17 16:34:04', '2024-11-22 17:48:01', 'T3', 'B12', 'MTC-XWNM0', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-7FIFZ', 'Chaitanya Dubey', 'Ops', 'Agent', '2024-12-05', '2024-10-07 17:22:12', '2024-11-22 08:28:45', 'T3', 'B12', 'OPS-IEAX9', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-0M0TG', 'Yasti Thakkar', 'Ops', 'Agent', '2024-11-15', '2024-12-21 23:42:42', '2024-10-31 01:37:46', 'T3', 'B12', 'SEC-XOUB9', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-4U168', 'Qadim Khare', 'Ops', 'Agent', '2024-10-31', '2024-10-17 13:40:41', '2024-10-19 05:53:50', 'T3', 'B12', 'OPS-DUBBD', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-10GM1', 'Devansh Edwin', 'Ops', 'Agent', '2024-11-18', '2024-12-23 04:27:50', '2024-10-03 17:43:51', 'T3', 'B12', 'CC-3XFYJ', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-710TW', 'David Bansal', 'Ops', 'Agent', '2024-11-02', '2024-12-02 06:33:26', '2024-10-22 05:28:22', 'T3', 'B12', 'OPS-12TL3', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-NVCL6', 'Vrinda Yohannan', 'Ops', 'Agent', '2024-11-22', '2024-12-03 17:11:55', '2024-10-21 09:18:34', 'T3', 'B12', 'GH-V0QCL', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-JR52W', 'Pallavi Tank', 'Ops', 'Agent', '2024-11-18', '2024-10-16 06:59:20', '2024-11-15 23:46:09', 'T3', 'B12', 'CC-UI1GW', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-ID3HI', 'Qushi Om', 'Ops', 'Agent', '2024-11-08', '2024-11-22 02:19:44', '2024-10-28 05:25:44', 'T3', 'B12', 'GH-WZ4IY', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-EDBJX', 'Dayita Ramakrishnan', 'Ops', 'Agent', '2024-12-02', '2024-10-03 21:12:00', '2024-12-15 08:12:56', 'T3', 'B12', 'GH-DBLIL', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-II16S', 'Vidhi Dar', 'Ops', 'Agent', '2024-10-11', '2024-11-11 11:05:18', '2024-12-07 18:29:39', 'T3', 'B12', 'OPS-QP1YY', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-3TX9C', 'Champak Khalsa', 'Ops', 'Agent', '2024-11-03', '2024-10-30 03:39:46', '2024-11-19 01:51:14', 'T3', 'B12', 'OPS-L58NH', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-GQHW4', 'Mekhala Kunda', 'Ops', 'Agent', '2024-11-05', '2024-11-04 20:17:04', '2024-11-05 09:23:45', 'T3', 'B12', 'CC-70N29', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-LZQ6Q', 'Arjun Raval', 'Ops', 'Agent', '2024-11-19', '2024-11-30 06:43:56', '2024-12-09 10:01:11', 'T3', 'B12', 'SEC-83MF1', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-VHFCK', 'Anirudh Ghose', 'Ops', 'Agent', '2024-12-11', '2024-12-06 15:07:17', '2024-11-03 15:10:58', 'T3', 'B12', 'MTC-HS86K', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-VJYHZ', 'Turvi Varma', 'Ops', 'Agent', '2024-11-26', '2024-12-09 16:05:21', '2024-11-28 11:39:57', 'T3', 'B12', 'GH-89NT0', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-28FFQ', 'Dominic Raghavan', 'Ops', 'Agent', '2024-10-06', '2024-11-25 19:20:10', '2024-11-12 19:07:43', 'T3', 'B12', 'CC-CMMHX', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-XRZ1D', 'Abeer Buch', 'Ops', 'Agent', '2024-10-04', '2024-11-18 20:56:19', '2024-12-09 02:35:52', 'T3', 'B12', 'SEC-Y4D5P', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-M8EHE', 'Jai Som', 'Ops', 'Agent', '2024-10-15', '2024-12-03 00:59:20', '2024-11-03 03:51:03', 'T3', 'B12', 'SEC-GMR0R', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-9LL62', 'Saumya Sridhar', 'Ops', 'Agent', '2024-12-10', '2024-12-02 01:23:23', '2024-10-02 17:45:16', 'T3', 'B12', 'SEC-II767', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-1A5D6', 'Chaitaly Choudhary', 'Ops', 'Agent', '2024-11-03', '2024-12-23 13:56:58', '2024-11-16 13:31:26', 'T3', 'B12', 'OPS-B1QHM', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-8IFDE', 'Leela Luthra', 'Ops', 'Agent', '2024-11-10', '2024-11-14 11:25:20', '2024-12-06 11:59:31', 'T3', 'B12', 'OPS-GLC1L', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-HLFAV', 'Kalpit Tank', 'Ops', 'Agent', '2024-10-20', '2024-12-16 13:21:30', '2024-12-22 22:48:48', 'T3', 'B12', 'CC-URDP3', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-UOSH2', 'Wazir Koshy', 'Ops', 'Agent', '2024-12-08', '2024-12-03 22:50:58', '2024-10-20 14:09:06', 'T3', 'B12', 'CC-CEI4I', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-1IZA8', 'Siya Merchant', 'Ops', 'Agent', '2024-11-13', '2024-10-25 03:25:09', '2024-11-20 02:19:16', 'T3', 'B12', 'OPS-UWL48', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-8UJMU', 'Edhitha Dayal', 'Ops', 'Agent', '2024-11-03', '2024-12-06 22:22:25', '2024-11-20 11:00:40', 'T3', 'B12', 'RET-T0ZTW', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-N27HF', 'Jyoti Palla', 'Ops', 'Agent', '2024-10-25', '2024-12-21 07:35:33', '2024-11-23 14:46:03', 'T3', 'B12', 'GH-4A0JN', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-3HCRW', 'Brijesh Bali', 'Ops', 'Agent', '2024-10-17', '2024-12-23 23:30:01', '2024-11-01 16:14:11', 'T3', 'B12', 'GH-X14GX', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-UJ1VY', 'Manan Das', 'Ops', 'Agent', '2024-10-20', '2024-12-11 15:54:48', '2024-12-27 11:56:32', 'T3', 'B12', 'SEC-ZGATX', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-7LZO1', 'Ayaan Kashyap', 'Ops', 'Agent', '2024-11-22', '2024-10-08 07:27:48', '2024-12-26 09:30:09', 'T3', 'B12', 'SEC-ZUUNK', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-HVDO0', 'Azad Batra', 'Ops', 'Agent', '2024-11-05', '2024-10-24 12:09:18', '2024-11-08 12:09:14', 'T3', 'B12', 'RET-QAISA', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-AJ057', 'Ikshita Panchal', 'Ops', 'Agent', '2024-10-29', '2024-12-25 14:05:33', '2024-12-20 20:10:33', 'T3', 'B12', 'CC-80OP9', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-PQGJ9', 'Ishanvi Basak', 'Ops', 'Agent', '2024-11-16', '2024-10-14 16:43:40', '2024-10-08 22:58:21', 'T3', 'B12', 'GH-WF55N', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-9ZO5R', 'Ranveer Sarna', 'Ops', 'Agent', '2024-12-27', '2024-11-07 01:57:59', '2024-12-05 11:43:38', 'T3', 'B12', 'RET-8Y3NG', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-Z67QT', 'Bhavini Hegde', 'Ops', 'Agent', '2024-10-08', '2024-10-12 15:13:45', '2024-10-11 10:32:30', 'T3', 'B12', 'MTC-B1IYV', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-1LKHU', 'Aayush Nadkarni', 'Ops', 'Agent', '2024-12-24', '2024-10-08 09:05:59', '2024-12-10 13:10:20', 'T3', 'B12', 'RET-0O4IB', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-RZTOQ', 'Nathaniel Dave', 'Ops', 'Agent', '2024-11-22', '2024-10-24 02:53:31', '2024-10-22 12:27:38', 'T3', 'B12', 'RET-DOSDB', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-6LBOD', 'Sathvik Batta', 'Ops', 'Agent', '2024-11-27', '2024-11-13 20:27:22', '2024-11-26 14:48:11', 'T3', 'B12', 'OPS-FFQIF', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-MQ5WO', 'Gayathri Rai', 'Ops', 'Agent', '2024-12-27', '2024-10-15 16:59:21', '2024-12-23 09:39:04', 'T3', 'B12', 'CC-50YW2', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-AR4XA', 'Chanakya Kurian', 'Ops', 'Agent', '2024-10-12', '2024-11-22 14:42:59', '2024-11-02 07:26:00', 'T3', 'B12', 'SEC-6OH73', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-HBZ7U', 'Waida Mangal', 'Ops', 'Agent', '2024-12-14', '2024-10-12 22:19:35', '2024-11-12 11:53:11', 'T3', 'B12', 'GH-GBO06', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-SPZTV', 'Oviya Seshadri', 'Ops', 'Agent', '2024-10-29', '2024-12-19 19:04:10', '2024-12-06 20:47:35', 'T3', 'B12', 'MTC-03TWG', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-1ZAF5', 'Vamakshi Sem', 'Ops', 'Agent', '2024-10-08', '2024-11-15 15:59:23', '2024-11-07 09:07:41', 'T3', 'B12', 'MTC-ZXI2G', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-WTVUV', 'Kiaan Kibe', 'Ops', 'Agent', '2024-11-08', '2024-10-30 04:30:54', '2024-12-09 12:57:01', 'T3', 'B12', 'SEC-2ZU8O', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-O2IRL', 'Bhavini Pant', 'Ops', 'Agent', '2024-12-12', '2024-11-04 16:02:20', '2024-12-29 09:27:08', 'T3', 'B12', 'CC-AWOIJ', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-34F40', 'Vamakshi Boase', 'Ops', 'Agent', '2024-12-13', '2024-10-20 15:20:25', '2024-11-29 11:05:43', 'T3', 'B12', 'MTC-QQSCL', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-NO6XO', 'Prisha Parekh', 'Ops', 'Agent', '2024-10-07', '2024-10-06 18:05:53', '2024-10-23 03:39:23', 'T3', 'B12', 'CC-K0MUE', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-2G04V', 'Brijesh Doshi', 'Ops', 'Agent', '2024-10-21', '2024-12-26 02:49:36', '2024-10-30 03:57:58', 'T3', 'B12', 'OPS-S3GQ7', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-7FPAI', 'Tamanna Suresh', 'Ops', 'Agent', '2024-11-19', '2024-12-12 11:05:05', '2024-12-05 21:09:48', 'T3', 'B12', 'SEC-0ET6S', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-1OGTD', 'Adweta Raval', 'Ops', 'Agent', '2024-10-03', '2024-12-10 11:10:40', '2024-12-20 07:26:27', 'T3', 'B12', 'CC-SK3BI', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-CYZFF', 'Ekanta Mody', 'Ops', 'Agent', '2024-11-06', '2024-10-08 12:33:33', '2024-12-14 23:24:55', 'T3', 'B12', 'CC-0U0DF', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-YHFSC', 'Ekansh Borde', 'Ops', 'Agent', '2024-11-03', '2024-12-07 11:07:06', '2024-10-03 21:12:38', 'T3', 'B12', 'CC-MKQJC', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-8RBMR', 'Baljiwan Banerjee', 'Ops', 'Agent', '2024-10-12', '2024-11-20 06:13:59', '2024-11-16 04:13:06', 'T3', 'B12', 'OPS-G40ES', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-YAQD5', 'Deepa Chandran', 'Ops', 'Agent', '2024-12-07', '2024-10-04 09:12:36', '2024-12-23 09:06:45', 'T3', 'B12', 'GH-J9SV4', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-15VD5', 'Indira Padmanabhan', 'Ops', 'Agent', '2024-10-24', '2024-11-18 14:32:07', '2024-11-19 05:25:53', 'T3', 'B12', 'GH-WB7CI', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-D5Q05', 'Zansi Shroff', 'Ops', 'Agent', '2024-12-28', '2024-11-01 21:44:19', '2024-12-13 19:07:29', 'T3', 'B12', 'MTC-OBH2R', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-SWIWD', 'Janya Chopra', 'Ops', 'Agent', '2024-11-13', '2024-11-16 00:45:05', '2024-11-07 13:12:38', 'T3', 'B12', 'RET-1DNC8', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-AY2DP', 'Hemang Bera', 'Ops', 'Agent', '2024-11-11', '2024-11-18 01:14:08', '2024-10-02 08:23:21', 'T3', 'B12', 'SEC-80891', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-GP03F', 'Anita Malhotra', 'Ops', 'Agent', '2024-11-15', '2024-11-16 18:20:28', '2024-11-20 17:26:15', 'T3', 'B12', 'OPS-K7EQV', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-L4ASR', 'Aahana Date', 'Ops', 'Agent', '2024-12-07', '2024-11-06 23:16:47', '2024-11-22 18:25:08', 'T3', 'B12', 'MTC-4QVK6', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-UDGAV', 'Bhavika Rege', 'Ops', 'Agent', '2024-11-14', '2024-11-14 21:24:45', '2024-12-14 23:45:34', 'T3', 'B12', 'RET-4TB4R', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-J1MKS', 'Charita Hegde', 'Ops', 'Agent', '2024-12-15', '2024-12-29 17:26:52', '2024-12-26 02:48:58', 'T3', 'B12', 'GH-17Q0J', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-2E6RY', 'Manan Joshi', 'Ops', 'Agent', '2024-12-21', '2024-12-05 14:27:36', '2024-10-06 17:20:53', 'T3', 'B12', 'OPS-R8KC1', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-DO5JV', 'Arunima Magar', 'Ops', 'Agent', '2024-12-21', '2024-12-28 07:08:56', '2024-10-07 08:39:06', 'T3', 'B12', 'MTC-K3WIX', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-3KTOA', 'Zashil Borra', 'Ops', 'Agent', '2024-10-11', '2024-11-02 05:07:56', '2024-11-22 11:19:24', 'T3', 'B12', 'MTC-AKOO7', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-FRTDG', 'Forum Verma', 'Ops', 'Agent', '2024-11-11', '2024-10-29 01:40:34', '2024-11-03 19:32:41', 'T3', 'B12', 'GH-C1SOA', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-0MD5C', 'Aryan Ahluwalia', 'Ops', 'Agent', '2024-10-23', '2024-10-05 06:20:51', '2024-11-09 15:46:14', 'T3', 'B12', 'SEC-6MO6X', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-QBVJV', 'Caleb Reddy', 'Ops', 'Agent', '2024-11-29', '2024-12-23 04:11:26', '2024-10-26 08:53:26', 'T3', 'B12', 'MTC-ECF3A', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-K0480', 'Ryan Oak', 'Ops', 'Agent', '2024-11-15', '2024-11-18 09:23:32', '2024-11-01 17:20:52', 'T3', 'B12', 'RET-BXUDR', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-K6ETY', 'Chakradhar Kale', 'Ops', 'Agent', '2024-12-11', '2024-11-25 15:59:54', '2024-11-29 05:13:36', 'T3', 'B12', 'OPS-GUQN5', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-0EATZ', 'Andrew Krishnan', 'Ops', 'Agent', '2024-12-23', '2024-11-10 00:18:45', '2024-12-11 19:45:13', 'T3', 'B12', 'GH-FY078', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-RMGS6', 'Lakshmi Gola', 'Ops', 'Agent', '2024-10-30', '2024-11-21 06:04:31', '2024-10-29 23:17:30', 'T3', 'B12', 'OPS-QL2SI', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-F8DN5', 'Ucchal Khalsa', 'Ops', 'Agent', '2024-11-15', '2024-12-01 18:17:57', '2024-10-29 08:12:40', 'T3', 'B12', 'SEC-472TX', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-GA7DR', 'Harini Ravi', 'Ops', 'Agent', '2024-10-22', '2024-10-07 17:08:26', '2024-12-03 21:34:34', 'T3', 'B12', 'MTC-15WBV', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-VUR3C', 'Bhanumati Nori', 'Ops', 'Agent', '2024-10-20', '2024-10-13 04:52:23', '2024-11-04 07:47:47', 'T3', 'B12', 'CC-HUN8V', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-PVSF3', 'Bishakha Murty', 'Ops', 'Agent', '2024-12-12', '2024-10-05 21:08:49', '2024-12-07 06:02:07', 'T3', 'B12', 'CC-85LX0', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-1FR8M', 'Devika Radhakrishnan', 'Ops', 'Agent', '2024-11-17', '2024-10-27 06:45:17', '2024-10-31 19:24:00', 'T3', 'B12', 'OPS-8EJI1', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-WJ7YM', 'Brinda Chhabra', 'Ops', 'Agent', '2024-11-19', '2024-10-31 17:35:53', '2024-10-09 21:21:22', 'T3', 'B12', 'GH-OQXVT', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-YGDZG', 'Anthony Manne', 'Ops', 'Agent', '2024-10-20', '2024-12-20 00:50:25', '2024-10-17 09:19:51', 'T3', 'B12', 'OPS-AK8WB', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-4QWMG', 'Devansh Gara', 'Ops', 'Agent', '2024-12-10', '2024-10-15 06:48:09', '2024-12-04 01:52:49', 'T3', 'B12', 'RET-YEEFX', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-1HVZ9', 'Kamya Sarin', 'Ops', 'Agent', '2024-10-12', '2024-11-21 05:34:08', '2024-12-14 12:04:44', 'T3', 'B12', 'MTC-5HHXW', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-UXI21', 'Champak Atwal', 'Ops', 'Agent', '2024-11-28', '2024-11-07 10:47:45', '2024-12-26 16:14:53', 'T3', 'B12', 'GH-76WZ6', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-POSQY', 'Inaya Wali', 'Ops', 'Agent', '2024-10-01', '2024-10-24 16:07:38', '2024-11-13 02:02:36', 'T3', 'B12', 'RET-08X3X', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-E4DXN', 'Aayush Ramaswamy', 'Ops', 'Agent', '2024-11-09', '2024-11-24 14:42:44', '2024-12-17 07:44:05', 'T3', 'B12', 'GH-K62BF', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-2R19G', 'Veda Dugar', 'Ops', 'Agent', '2024-10-29', '2024-12-30 18:15:23', '2024-10-15 01:54:39', 'T3', 'B12', 'GH-UG400', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-P5X0K', 'Simon Salvi', 'Ops', 'Agent', '2024-10-02', '2024-11-13 06:38:53', '2024-10-19 05:30:22', 'T3', 'B12', 'SEC-ZDZWM', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-1QRBN', 'Aarnav Sehgal', 'Ops', 'Agent', '2024-10-31', '2024-12-24 01:33:29', '2024-12-02 00:42:38', 'T3', 'B12', 'GH-N3HLL', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-C9VYP', 'Ekantika Mane', 'Ops', 'Agent', '2024-11-05', '2024-12-29 04:19:44', '2024-12-14 06:23:45', 'T3', 'B12', 'MTC-RME5J', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-753NR', 'Jagat Varghese', 'Ops', 'Agent', '2024-10-20', '2024-12-06 12:25:30', '2024-12-08 05:40:26', 'T3', 'B12', 'OPS-ANUOP', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-MTUS2', 'Hemal Nazareth', 'Ops', 'Agent', '2024-10-23', '2024-10-23 18:58:09', '2024-11-23 01:01:35', 'T3', 'B12', 'RET-HISOY', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-B50G0', 'Faras Taneja', 'Ops', 'Agent', '2024-10-05', '2024-11-09 09:09:31', '2024-12-27 00:43:43', 'T3', 'B12', 'MTC-5OX5X', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-RSUWK', 'Imaran Gour', 'Ops', 'Agent', '2024-11-24', '2024-10-29 05:43:09', '2024-10-28 15:20:17', 'T3', 'B12', 'CC-A5CPQ', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-KV4WX', 'Amruta Ray', 'Ops', 'Agent', '2024-12-08', '2024-10-12 11:04:24', '2024-12-21 18:43:49', 'T3', 'B12', 'MTC-1LVIP', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-1T28X', 'Mitali Yogi', 'Ops', 'Agent', '2024-10-19', '2024-10-13 14:49:03', '2024-10-10 16:52:31', 'T3', 'B12', 'CC-ZUBK6', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-U8B0H', 'Yadavi Sami', 'Ops', 'Agent', '2024-10-17', '2024-11-17 18:41:12', '2024-12-30 19:28:41', 'T3', 'B12', 'SEC-NIXV4', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-1OHAP', 'Kabir Upadhyay', 'Ops', 'Agent', '2024-11-30', '2024-11-09 10:36:22', '2024-12-28 08:22:59', 'T3', 'B12', 'OPS-86OYC', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-J0P0P', 'Amol Sankaran', 'Ops', 'Agent', '2024-10-13', '2024-12-22 19:33:57', '2024-11-13 14:01:58', 'T3', 'B12', 'GH-W0H7N', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-0SP1W', 'Caleb Rao', 'Ops', 'Agent', '2024-12-15', '2024-11-01 04:26:02', '2024-12-04 08:48:37', 'T3', 'B12', 'MTC-YNLAG', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-XGQL2', 'Bahadurjit Sarma', 'Ops', 'Agent', '2024-12-17', '2024-10-02 02:09:13', '2024-10-01 22:45:11', 'T3', 'B12', 'GH-LZORW', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-BCQGV', 'Amara Hora', 'Ops', 'Agent', '2024-10-31', '2024-10-30 14:22:22', '2024-10-21 23:57:20', 'T3', 'B12', 'RET-RHW18', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-CG3ES', 'Dakshesh Parekh', 'Ops', 'Agent', '2024-12-09', '2024-12-01 05:25:36', '2024-12-27 16:15:22', 'T3', 'B12', 'OPS-K3F1O', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-CWWYU', 'Qushi Dara', 'Ops', 'Agent', '2024-10-04', '2024-11-05 20:45:01', '2024-12-04 19:02:32', 'T3', 'B12', 'SEC-R02JZ', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-DVRKR', 'Anvi Nazareth', 'Ops', 'Agent', '2024-10-13', '2024-10-01 09:43:11', '2024-11-05 14:40:20', 'T3', 'B12', 'SEC-Q5O8Y', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-LV93E', 'Nachiket Dugar', 'Ops', 'Agent', '2024-12-24', '2024-11-05 21:22:35', '2024-12-20 18:23:34', 'T3', 'B12', 'SEC-TP7XZ', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-CIPYX', 'Lajita Yohannan', 'Ops', 'Agent', '2024-11-06', '2024-12-25 21:05:47', '2024-10-11 10:05:12', 'T3', 'B12', 'MTC-B7PW5', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-8RAA9', 'Dalaja Chaudhary', 'Ops', 'Agent', '2024-11-17', '2024-11-26 07:23:08', '2024-11-27 14:23:58', 'T3', 'B12', 'RET-YMGZG', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-GLE90', 'Chanakya Shroff', 'Ops', 'Agent', '2024-11-16', '2024-12-30 18:59:59', '2024-12-30 03:15:26', 'T3', 'B12', 'CC-SK9M5', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-BANW6', 'Vasana Deep', 'Ops', 'Agent', '2024-12-17', '2024-12-30 16:33:48', '2024-12-09 07:05:31', 'T3', 'B12', 'SEC-DO3DJ', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-3K2HO', 'Niharika Chada', 'Ops', 'Agent', '2024-11-04', '2024-11-09 12:46:58', '2024-12-09 02:21:38', 'T3', 'B12', 'CC-WK2WB', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-MZA1W', 'Unnati Narasimhan', 'Ops', 'Agent', '2024-11-23', '2024-11-15 13:15:20', '2024-10-20 00:47:21', 'T3', 'B12', 'OPS-KKVKT', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-0IPOT', 'Lopa Bhakta', 'Ops', 'Agent', '2024-10-01', '2024-10-23 12:04:20', '2024-10-12 00:58:50', 'T3', 'B12', 'CC-GBUKK', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-WUB06', 'Gunbir Goyal', 'Ops', 'Agent', '2024-10-23', '2024-10-11 04:48:54', '2024-10-05 15:32:17', 'T3', 'B12', 'CC-US98A', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-JZ8W5', 'Krishna Bhatti', 'Ops', 'Agent', '2024-11-11', '2024-11-07 19:50:46', '2024-12-26 20:24:15', 'T3', 'B12', 'GH-J1ONP', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-CXN0A', 'Rudra Grewal', 'Ops', 'Agent', '2024-10-22', '2024-12-06 08:52:21', '2024-11-25 01:59:39', 'T3', 'B12', 'SEC-DUXAC', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-EUNCG', 'Robert Varma', 'Ops', 'Agent', '2024-12-22', '2024-12-29 04:17:35', '2024-10-24 23:39:52', 'T3', 'B12', 'OPS-1NXMX', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-P0K0U', 'Harish Saha', 'Ops', 'Agent', '2024-10-17', '2024-11-04 23:39:29', '2024-11-11 10:49:15', 'T3', 'B12', 'RET-Y4VSA', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-A7MXT', 'Chanakya Sarkar', 'Ops', 'Agent', '2024-10-18', '2024-10-16 18:26:19', '2024-10-18 02:03:46', 'T3', 'B12', 'GH-47A00', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-XF6TR', 'Jeevika Chaudry', 'Ops', 'Agent', '2024-12-05', '2024-12-26 20:55:01', '2024-11-12 13:21:26', 'T3', 'B12', 'GH-YL5ZS', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-3EWOL', 'Advay Sankaran', 'Ops', 'Agent', '2024-12-09', '2024-12-06 10:18:50', '2024-10-05 16:45:40', 'T3', 'B12', 'SEC-NOR4Y', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-61K9K', 'Banjeet Ramakrishnan', 'Ops', 'Agent', '2024-10-25', '2024-12-09 07:50:23', '2024-11-08 06:26:14', 'T3', 'B12', 'CC-B8XAH', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-16FMM', 'Lipika Mangal', 'Ops', 'Agent', '2024-11-19', '2024-10-24 18:54:04', '2024-11-04 20:56:42', 'T3', 'B12', 'CC-YBXSO', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-PWBGG', 'Logan Ram', 'Ops', 'Agent', '2024-12-30', '2024-11-24 21:18:27', '2024-10-13 02:10:05', 'T3', 'B12', 'CC-XKKDS', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-4JZCT', 'Simon Chaudhry', 'Ops', 'Agent', '2024-11-18', '2024-10-03 17:25:02', '2024-12-11 00:00:56', 'T3', 'B12', 'RET-IF82V', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-8ICPQ', 'Widisha Grover', 'Ops', 'Agent', '2024-10-24', '2024-10-18 18:40:50', '2024-10-21 05:30:10', 'T3', 'B12', 'GH-U64OE', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-RVV72', 'Ishwar Kaur', 'Ops', 'Agent', '2024-10-16', '2024-10-31 04:00:43', '2024-11-25 00:01:01', 'T3', 'B12', 'OPS-HEWKJ', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-R06NC', 'Dalbir Munshi', 'Ops', 'Agent', '2024-11-24', '2024-11-27 21:34:47', '2024-11-27 13:17:04', 'T3', 'B12', 'OPS-VGGEE', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-BEYHB', 'Udant Dhingra', 'Ops', 'Agent', '2024-11-05', '2024-11-16 17:20:41', '2024-11-27 04:56:15', 'T3', 'B12', 'OPS-J3QTJ', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-KNUP2', 'Chatresh Acharya', 'Ops', 'Agent', '2024-12-12', '2024-10-20 10:31:55', '2024-12-26 02:35:25', 'T3', 'B12', 'RET-LIBSB', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-Y4INS', 'Atharv Nazareth', 'Ops', 'Agent', '2024-10-04', '2024-10-14 04:47:16', '2024-12-06 03:57:02', 'T3', 'B12', 'CC-VV3HZ', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-3WPMC', 'Vrishti Raghavan', 'Ops', 'Agent', '2024-12-21', '2024-12-22 03:42:25', '2024-10-10 13:04:21', 'T3', 'B12', 'MTC-Q6OJP', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-Q2HT5', 'Ansh More', 'Ops', 'Agent', '2024-11-15', '2024-11-22 04:28:38', '2024-11-28 06:15:39', 'T3', 'B12', 'SEC-SDU4T', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-S6SO5', 'Ishani Shenoy', 'Ops', 'Agent', '2024-11-15', '2024-12-15 20:17:57', '2024-11-15 07:23:39', 'T3', 'B12', 'MTC-WGEY0', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-AC3Y8', 'Yadavi Rao', 'Ops', 'Agent', '2024-12-26', '2024-12-29 00:42:00', '2024-12-28 22:04:40', 'T3', 'B12', 'SEC-PIHRD', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-PTZ02', 'Kiaan Nagar', 'Ops', 'Agent', '2024-10-18', '2024-10-17 14:52:34', '2024-11-08 04:22:09', 'T3', 'B12', 'GH-8YMQ4', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-ANZLQ', 'Pushti Sem', 'Ops', 'Agent', '2024-11-30', '2024-11-21 09:08:04', '2024-10-05 02:54:29', 'T3', 'B12', 'CC-M8L9T', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-BZPCN', 'Riya Parmer', 'Ops', 'Agent', '2024-10-13', '2024-11-29 11:47:33', '2024-12-05 16:41:22', 'T3', 'B12', 'CC-I8T4N', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-VXXAY', 'Mugdha Acharya', 'Ops', 'Agent', '2024-10-30', '2024-10-14 08:13:17', '2024-12-03 16:15:37', 'T3', 'B12', 'RET-ESYFT', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-NUN4B', 'Tanay Karnik', 'Ops', 'Agent', '2024-12-14', '2024-11-20 14:38:45', '2024-10-13 10:22:27', 'T3', 'B12', 'SEC-RKY1R', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-8R10P', 'Jagrati Borra', 'Ops', 'Agent', '2024-12-13', '2024-11-28 14:19:24', '2024-11-16 05:09:19', 'T3', 'B12', 'OPS-XDNSS', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-39Q4C', 'Sachi Mody', 'Ops', 'Agent', '2024-10-18', '2024-11-18 02:22:31', '2024-12-01 13:05:11', 'T3', 'B12', 'GH-P2EJT', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-BZDLF', 'Krish Vyas', 'Ops', 'Agent', '2024-10-21', '2024-11-10 06:52:56', '2024-11-17 12:36:54', 'T3', 'B12', 'RET-HQ47K', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-A380E', 'Samaksh Sunder', 'Ops', 'Agent', '2024-10-22', '2024-10-28 06:23:03', '2024-12-11 17:41:57', 'T3', 'B12', 'CC-VLFGF', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-P5K1P', 'Sneha Lad', 'Ops', 'Agent', '2024-12-21', '2024-11-28 19:48:38', '2024-12-18 10:24:00', 'T3', 'B12', 'SEC-J7R93', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-C1DQH', 'Kala Borde', 'Ops', 'Agent', '2024-10-12', '2024-11-14 10:01:10', '2024-11-01 20:13:19', 'T3', 'B12', 'CC-P1FZP', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-NL90Z', 'David Kalla', 'Ops', 'Agent', '2024-12-07', '2024-10-20 13:16:13', '2024-12-20 21:16:47', 'T3', 'B12', 'RET-K6KQN', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-C7LM0', 'Ranveer Kuruvilla', 'Ops', 'Agent', '2024-10-02', '2024-12-15 14:10:27', '2024-10-18 00:50:10', 'T3', 'B12', 'RET-PV5PL', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-ZR0EF', 'Rudra Anne', 'Ops', 'Agent', '2024-12-22', '2024-10-01 13:02:49', '2024-11-25 05:34:32', 'T3', 'B12', 'GH-MJLXU', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-H0FN5', 'Girindra Bobal', 'Ops', 'Agent', '2024-12-23', '2024-12-30 09:11:16', '2024-12-06 16:09:13', 'T3', 'B12', 'MTC-QKOAT', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-DXI2N', 'Anya Ratti', 'Ops', 'Agent', '2024-11-17', '2024-10-23 10:15:55', '2024-12-03 18:22:47', 'T3', 'B12', 'CC-LAR9S', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-IG32H', 'Rudra Badal', 'Ops', 'Agent', '2024-12-04', '2024-10-07 15:19:50', '2024-10-18 15:31:40', 'T3', 'B12', 'OPS-PKDEJ', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('RET-50JTV', 'Zayan Vora', 'Ops', 'Agent', '2024-11-15', '2024-12-17 18:27:54', '2024-12-03 16:57:36', 'T3', 'B12', 'MTC-DOJG3', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-GTL4C', 'Rachit Sood', 'Ops', 'Agent', '2024-12-29', '2024-10-28 07:16:56', '2024-11-17 05:22:43', 'T3', 'B12', 'SEC-GFJQQ', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-VEQ76', 'Zayan Hayre', 'Ops', 'Agent', '2024-11-19', '2024-10-13 22:23:24', '2024-12-26 04:22:30', 'T3', 'B12', 'SEC-45VTI', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-NR79N', 'Urvashi Tella', 'Ops', 'Agent', '2024-12-13', '2024-12-29 11:54:43', '2024-10-28 17:48:21', 'T3', 'B12', 'GH-I5TOO', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('MTC-S9D9R', 'Isaac Karpe', 'Ops', 'Agent', '2024-11-28', '2024-11-01 12:10:47', '2024-12-09 06:23:09', 'T3', 'B12', 'MTC-PTDGN', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('SEC-G326U', 'Avi Kumar', 'Ops', 'Agent', '2024-10-24', '2024-12-05 19:09:28', '2024-10-17 15:38:25', 'T3', 'B12', 'GH-YWFTS', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('GH-THL3K', 'Eshana Doctor', 'Ops', 'Agent', '2024-11-28', '2024-10-25 19:15:20', '2024-12-23 15:55:03', 'T3', 'B12', 'MTC-FZ19T', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('CC-G8TWE', 'Fitan Shroff', 'Ops', 'Agent', '2024-10-11', '2024-10-02 23:36:46', '2024-12-24 03:24:21', 'T3', 'B12', 'GH-JQKNZ', '8', 'False', 'English');

INSERT INTO STG_STAFF ("0_staff_id", "1_name", "2_department", "3_role", "4_hire_date", "5_shift_start", "6_shift_end", "7_terminal", "8_gate", "9_supervisor_id", "10_shift_hours", "11_works_overtime", "14_language") 
VALUES ('OPS-4VFZG', 'Nitesh Acharya', 'Ops', 'Agent', '2024-10-06', '2024-12-18 11:14:28', '2024-12-04 10:11:22', 'T3', 'B12', 'RET-LPKVL', '8', 'False', 'English');

-- Loading data into equipments staging table

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('LGT-923', 'Approach Light System (ALS)', 'Airfield Lighting', 'KGL - TWY B', 'serviceable', 'Dec 12, 2025', '');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('BHS-777', 'Baggage Carousel', 'Baggage Handling', 'KGL - Make-up Area 3', 'ACTIVE', '2026-11-01', '');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('BHS-709', 'Bag Tag Printer', 'Baggage Handling', 'JNB - Make-up Area 3', 'Operational', '20261023', 'Vanderlande model VX-65');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('LGT-520', 'PAPI', 'Airfield Lighting', 'EBB - RWY 10', 'ACTIVE', '02-08-26', '4-box unit; angle 2.7 deg');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('EMG-923', 'Evacuation Slide Trailer', 'Emergency Equipment', 'Kigali Intl - Fire Station 2', 'ACTIVE', '13/12/2025', 'pads exp Feb 26, 2027');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('BHS-351', 'Make-up Unit', 'baggage handling', 'DAR - Terminal 2 Dep. Hall', 'serviceable', '01-23-26', 'belt len=28m; motor 5.5kW');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('BHS-935', 'X-ray Screening Unit (HBS)', 'Baggage Handling', 'DAR - Belt 4', 'u/s', '10-13-26', 'Siemens model BG-61');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('BHS-510', 'X-ray Screening Unit (HBS)', 'Baggage Handling', 'CPT - Carousel 2', 'Operational', '20260728', 'hours: 19394');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('GSE-839', 'Fuel Bowser', 'Ground Support Equipment', 'NBO - GSE Depot', 'In Service', '2026-03-29', 'engine hrs 465');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('BHS-342', 'Baggage Carousel', 'Baggage Handling', 'FIH - Make-up Area 3', 'ACTIVE', '', 'speed 1.7 m/s');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('LGT-482', 'Wind Cone Light', 'Airfield Lighting', 'Kigali Intl - TWY C', 'Decommissioned', '27/03/2026', 'lamps out: 1/12');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('ACF-660', 'Airbus A320neo', 'Aircraft', 'NBO - Hangar 1', 'u/s', '20251129', 'next C-check 10-20-27');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('LGT-956', 'VASI', 'Airfield Lighting', 'FIH - TWY B', 'Faulty', '12-30-25', '');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('LGT-628', 'Taxiway Centerline Light', 'Airfield Lighting', 'LOS - RWY 10/28', 'Faulty', '2026-05-16', 'circuit C1 insulation res 265 Mohm');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('EMG-879', 'Emergency Medical Kit', 'Emergency Equipment', 'FIH - Cargo Terminal', 'operational', 'Sep 09, 2026', 'foam 1500L; water 9000L');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('GSE-393', 'Aircraft Tow Tug', 'Ground Support Equipment', 'EBB - Stand 7', 'Operational', '2026-11-14', 'max payload 12t');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('BHS-689', 'Make-up Unit', 'Baggage Handling', 'EBB - Terminal 2 Dep. Hall', 'Operational', '20260403', '');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('LGT-920', 'Taxiway Centerline Light', 'Airfield Lighting', 'KGL - RWY 10/28', 'Operational', '20261015', '');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('ACF-203', 'Boeing 777-300ER', 'Aircraft', 'JNB - Hangar 2', 'Pending Repair', '2026-08-30', 'reg 5N-SEB; Uganda Airlines');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('GSE-720', 'Passenger Boarding Stairs', 'Ground Support Equipment', 'DAR - Stand 7', 'In Service', '20260905', 'fleet no. 44');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('BHS-880', 'Bag Tag Printer', 'Baggage Handling', 'JNB - Carousel 2', 'In Service', '2026-11-21', 'belt len=8m; motor 11kW');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('GSE-468', 'De-icing Vehicle', 'ground support equipment', 'Kigali Intl - Cargo Apron', 'OK', 'Jun 21, 2026', 'engine hrs 11509');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('ACF-543', 'Airbus A320neo', 'Aircraft', 'LOS - Remote Stand R3', 'Operational', '2026-02-24', 'MSN 7859; delivered 2021');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('ACF-507', 'Airbus A320neo', 'aircraft', 'LOS - Maintenance Apron', 'airworthy', 'Mar 25, 2026', 'MTOW 228t');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('ACF-146', 'Boeing 737-800', 'Aircraft', 'EBB - Stand 7', 'serviceable', '2026-06-26', '');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('GSE-252', 'Pushback Tractor', 'Ground Support Equipment', 'EBB - Remote Stand R3', 'Pending Repair', '05/06/2026', 'hybrid');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('BHS-791', 'Belt Conveyor', 'Baggage Handling', 'CPT - Terminal 2 Dep. Hall', 'Operational', '2026-08-19', 'belt len=41m; motor 7.5kW');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('LGT-825', 'Runway End Identifier Lights (REIL)', 'Airfield Lighting', 'EBB - TWY C', 'serviceable', '20251130', 'lamp 200W; Halogen');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('LGT-192', 'Taxiway Centerline Light', 'Airfield Lighting', 'EBB - RWY 10/28', 'Operational', '01-30-26', '2-box unit; angle 3.3 deg');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('LGT-990', 'Runway End Identifier Lights (REIL)', 'Airfield Lighting', 'EBB - TWY A', 'ACTIVE', 'May 13, 2026', '');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('', '', '', '', '', '', '----- end of Q3 import -----');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('EMG-278', 'Runway Sweeper', 'Emergency Equipment', 'LOS - Power House', 'Operational', '2025-12-11', 'pads exp 20270503');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('EMG-621', 'Runway Sweeper', 'Emergency Equipment', 'DAR - ARFF Bay', 'Decommissioned', '2026-10-01', 'cert expiry 2027-11-28');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('ACF-938', 'Bombardier Q400', 'Aircraft', 'DAR - Hangar 1', 'ACTIVE', '2026-07-29', '9XR-TVT / pax cfg C12Y138');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('BHS-782', 'Baggage Tug', 'Baggage Handling', 'LOS - Terminal 2 Dep. Hall', 'Operational', '20251119', 'belt len=47m; motor 11kW');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('BHS-552', 'Belt Conveyor', 'Baggage Handling', 'FIH - Belt 4', 'Decommissioned', '', 'Vanderlande model BG-36');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('GSE-491', 'Belt Loader', 'Ground Support Equipment', 'LOS - Stand 12', 'serviceable', '21/04/2026', 'engine hrs 2286');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('BHS-379', 'Bag Tag Printer', 'Baggage Handling', 'EBB - Carousel 2', 'In Service', 'Feb 20, 2026', 'hours: 22725');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('EMG-318', 'Evacuation Slide Trailer', 'Emergency Equipment', 'NBO - Terminal 1 L2', 'Pending Repair', '2026-08-30', 'pressure 8.8 bar');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('GSE-978', 'Ground Power Unit (GPU)', 'Ground Support Equipment', 'KGL - Stand 12', 'In Service', '20251227', 'odometer 6602 km');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('LGT-523', 'Wind Cone Light', 'Airfield Lighting', 'Kigali Intl - TWY C', 'operational', '20260416', 'lamp 45W; LED');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('GSE-796', 'Cargo Loader (ULD)', 'Ground Support Equipment', 'CPT - Stand 12', 'OUT OF SERVICE', '2025-12-29', 'odometer 16774 km');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('GSE-717', 'Air Start Unit', 'Ground Support Equipment', 'LOS - Remote Stand R3', 'OK', '2026-11-03', '');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('ACF-176', 'Cessna 208 Caravan', 'Aircraft', 'ADD - Hangar 2', 'ACTIVE', '', 'ZS-NHC / pax cfg Y70');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('ACF-328', 'Airbus A320neo', 'Aircraft', 'ADD - Apron East', 'In Maintenance (C-check)', '22/12/2025', 'reg ZS-BXV; Kenya Airways');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('LGT-417', 'PAPI', 'Airfield Lighting', 'KGL - TWY A', 'Operational', '2026-08-12', 'lamp 200W; halogen');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('EMG-560', 'Fire Extinguisher', 'Emergency Equipment', 'ADD - Power House', 'ACTIVE', 'Sep 28, 2026', 'foam 1500L; water 6000L');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('EMG-125', 'Emergency Shower/Eyewash', 'Emergency Equipment', 'Kigali Intl - Terminal 1 L2', 'In Service', '20251023', 'cert expiry Mar 11, 2028');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('', 'Runway End Identifier Lights (REIL)', 'Airfield Lighting', 'LOS - RWY 28', 'operational', 'Jan 25, 2026', '4-box unit; angle 3.0 deg');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('EMG-374', 'Emergency Shower/Eyewash', 'Emergency Equipment', 'ADD - Fire Station 1', 'In Service', 'Feb 14, 2026', '50kVA; fuel 77%');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('LGT-773', 'Stopbar Light', 'Airfield Lighting', 'FIH - TWY B', 'In Service', '08/02/2026', '4-box unit; angle 2.7 deg');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('LGT-180', 'Rotating Beacon', 'Airfield Lighting', 'ADD - RWY 28', 'ACTIVE', '20260709', 'intensity step 4');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('EMG-918', 'Fire Tender (ARFF)', 'Emergency Equipment', 'ADD - Power House', 'operational', '03/07/2026', 'ICAO cat 7');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('ACF-597', 'Airbus A330-300', 'aircraft', 'JNB - Maintenance Apron', 'OK', '04-26-26', 'MSN 5400; delivered 2013');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('GSE-353', 'Belt Loader', 'Ground Support Equipment', 'Kigali Intl - Apron Stand 4', 'In Service', 'Feb 23, 2026', 'diesel');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('LGT-975', 'Rotating Beacon', 'Airfield Lighting', 'KGL - RWY 05L', 'OUT OF SERVICE', '06-29-26', 'lamps out: 0/26');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('BHS-148', 'X-ray Screening Unit (HBS)', 'Baggage Handling', 'FIH - Carousel 2', 'operational', '2026-03-07', 'belt len=24m; motor 11kW');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('GSE-842', 'Fuel Bowser', 'Ground Support Equipment', 'CPT - Cargo Apron', 'Operational', '20260423', 'odometer 30324 km');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('EMG-865', 'AED Defibrillator', 'Emergency Equipment', 'EBB - Terminal 1 L2', 'ACTIVE', '2026-04-25', 'foam 1500L; water 9000L');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('', 'Airbus A320-200', 'Aircraft', 'LOS - Stand 12', 'ACTIVE', '17/11/2025', 'MTOW 351t');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('GSE-749', 'Water Service Cart', 'ground support equipment', 'JNB - Cargo Apron', 'OUT OF SERVICE', '05/09/2026', 'fleet no. 12');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('GSE-349', 'Catering Truck', 'Ground Support Equipment', 'Kigali Intl - Fuel Farm', 'Operational', '20260515', '');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('ACF-509', 'Boeing 777-300ER', 'Aircraft', 'FIH - Stand 7', 'Decommissioned', '20260531', 'MTOW 70t');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('GSE-238', 'Passenger Boarding Stairs', 'Ground Support Equipment', 'DAR - Apron Stand 4', 'OK', '02/12/2025', '');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('ACF-149', 'Bombardier Q400', 'Aircraft', 'KGL - Stand 4', 'OK', 'Oct 24, 2025', 'MSN 1152; delivered 2011');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('GSE-986', 'Pushback Tractor', 'Ground Support Equipment', 'CPT - Fuel Farm', 'In Service', '2026-01-11', 'hybrid');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('ACF-553', 'Boeing 777-300ER', 'Aircraft', 'EBB - Stand 7', 'operational', '2026-09-15', 'next C-check 2027-12-12');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('ACF-263', 'Boeing 737 MAX 8', 'Aircraft', 'ADD - Apron East', 'In Maintenance (C-check)', '2026-03-01', 'MSN 8301; delivered 2009');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('EMG-259', 'Emergency Generator', 'Emergency Equipment', 'EBB - Power House', 'Under Maintenance', '', '');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('ACF-635', 'Cessna 208 Caravan', 'Aircraft', 'KGL - Hangar 1', 'ACTIVE', '2026-06-29', '');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('ACF-915', 'Boeing 787-8', 'Aircraft', 'KGL - Maintenance Apron', 'ACTIVE', '20260507', 'flight hrs 15581; cycles 21167');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('EMG-276', 'Foam Tender', 'Emergency Equipment', 'Kigali Intl - Fire Station 1', 'ACTIVE', '2026-04-21', 'pads exp 20261206');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('EMG-774', 'Evacuation Slide Trailer', 'Emergency Equipment', 'CPT - Power House', 'ACTIVE', '30/06/2026', 'cert expiry 20280218');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('EMG-235', 'Fire Extinguisher', 'Emergency Equipment', 'JNB - Terminal 1 L2', 'Operational', '17/04/2026', '');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('LGT-907', 'Rotating Beacon', 'Airfield Lighting', 'KGL - TWY C', 'maint.', '09-04-26', 'lamps out: 3/21');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('BHS-999', 'Baggage Carousel, Belt 3', 'Baggage Handling', 'KGL - T1', 'Operational', '2026-11-02', 'speed 1.2 m/s, note: has comma, in text');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('ACF-983', 'Airbus A320neo', 'Aircraft', 'DAR - Apron East', 'OK', '2026-04-27', '9XR-RJG / pax cfg C12Y138');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('BHS-453', 'Sortation Tilt-Tray', 'Baggage Handling', 'CPT - Belt 4', 'OK', '11-03-26', 'speed 1.6 m/s');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('GSE-394', 'Air Start Unit', 'ground support equipment', 'Kigali Intl - Fuel Farm', 'In Service', '03-23-26', 'max payload 25t');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('LGT-510', 'Runway Edge Light', 'Airfield Lighting', 'DAR - RWY 28', 'serviceable', '14/03/2026', '');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('LGT-859', 'Wind Cone Light', 'Airfield Lighting', 'Kigali Intl - TWY C', 'serviceable', '05-25-26', 'lamps out: 4/24');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('BHS-516', 'Bag Tag Printer', 'Baggage Handling', 'DAR - Make-up Area 3', 'ACTIVE', '2026-08-17', 'Daifuku model BG-64');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('ACF-567', 'Airbus A320neo', 'Aircraft', 'DAR - Maintenance Apron', 'Decommissioned', '2026-08-12', 'reg ET-SWR; Ethiopian');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('GSE-434', 'Ground Power Unit (GPU)', 'Ground Support Equipment', 'DAR - Cargo Apron', 'ACTIVE', '01-22-26', 'max payload 12t');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('BHS-204', 'Baggage Carousel', 'baggage handling', 'EBB - Terminal 1 Arrivals', 'OUT OF SERVICE', '', '');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('ACF-107', 'Boeing 787-8', 'Aircraft', 'CPT - Hangar 2', 'In Maintenance (C-check)', '2026-03-01', 'MTOW 70t');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('EMG-128', 'Fire Extinguisher', 'Emergency Equipment', 'CPT - Terminal 2 Gate 5', 'OK', '2025-11-10', 'pads exp 2027-08-29');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('GSE-294', 'Passenger Boarding Stairs', 'Ground Support Equipment', 'DAR - Stand 12', 'OK', '20260620', 'engine hrs 4837');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('EMG-229', 'Fire Extinguisher', 'Emergency Equipment', 'Kigali Intl - Fire Station 1', 'OK', 'Feb 28, 2026', 'ICAO cat 8');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('GSE-974', 'Pushback Tractor', 'Ground Support Equipment', 'CPT - Cargo Apron', 'ACTIVE', '08-11-26', 'fuel level 63%');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('ACF-852', 'ATR 72-600', 'Aircraft', 'FIH - Hangar 2', 'airworthy', '', 'MTOW 70t');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('BHS-552', 'Loading Ramp/Belt Loader', 'Baggage Handling', 'FIH - Carousel 2', 'ACTIVE', '12-22-25', 'speed 1.0 m/s');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('EMG-914', 'Emergency Medical Kit', 'Emergency Equipment', 'JNB - Power House', 'Decommissioned', '2026-06-26', 'pads exp 20270711');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('ACF-903', 'Bombardier Q400', 'Aircraft', 'JNB - Hangar 1', 'Operational', 'Mar 06, 2026', '5H-SGZ / pax cfg Y150');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('', 'VASI', 'Airfield Lighting', 'Kigali Intl - RWY 05L', 'In Service', '02/10/2026', 'lamps out: 2/30');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('GSE-792', 'Fuel Bowser', 'Ground Support Equipment', 'FIH - GSE Depot', 'serviceable', '', 'odometer 58483 km');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('ACF-402', 'Cessna 208 Caravan', 'Aircraft', 'KGL - Hangar 1', 'AOG', '20251118', 'MSN 3967; delivered 2011');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('GSE-607', 'De-icing Vehicle', 'Ground Support Equipment', 'FIH - GSE Depot', 'OK', '', 'engine hrs 7412');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('LGT-891', 'Stopbar Light', 'Airfield Lighting', 'CPT - TWY C', 'Decommissioned', '20251222', 'intensity step 3');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('EMG-507', 'Evacuation Slide Trailer', 'Emergency Equipment', 'DAR - Power House', 'operational', '22/03/2026', '');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('ACF-910', 'Airbus A320-200', 'Aircraft', 'JNB - Hangar 1', 'AOG', 'Feb 10, 2026', 'MTOW 70t');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('BHS-434', 'Make-up Unit', 'Baggage Handling', 'DAR - Terminal 1 Arrivals', 'OUT OF SERVICE', '2026-05-12', 'speed 0.8 m/s');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('EMG-704', 'Evacuation Slide Trailer', 'Emergency Equipment', 'ADD - Terminal 2 Gate 5', 'Pending Repair', 'Nov 26, 2025', 'pressure 7.5 bar');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('GSE-882', 'Passenger Boarding Stairs', 'Ground Support Equipment', 'CPT - Apron Stand 4', 'OK', '2026-10-16', 'fuel level 82%');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('EMG-194', 'Rescue Vehicle', 'Emergency Equipment', 'KGL - Fire Station 2', 'Under Maintenance', '', 'cert expiry 20271021');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('EMG-763', 'Emergency Generator', 'Emergency Equipment', 'FIH - ARFF Bay', 'Pending Repair', 'Sep 25, 2026', '50kVA; fuel 98%');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('', 'Bag Tag Printer', 'Baggage Handling', 'DAR - Terminal 1 Arrivals', 'u/s', '09-19-26', 'hours: 16654');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('GSE-645', 'Belt Loader', 'Ground Support Equipment', 'JNB - Remote Stand R3', 'In Service', '2026-06-15', 'engine hrs 4935');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('EMG-596', 'Runway Sweeper', 'Emergency Equipment', 'LOS - Fire Station 2', 'ACTIVE', 'Oct 26, 2026', 'cert expiry 2026-10-26');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('BHS-940', 'Belt Conveyor', 'Baggage Handling', 'KGL - Carousel 2', 'operational', '12/08/2026', 'speed 2.0 m/s');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('LGT-409', 'Stopbar Light', 'Airfield Lighting', 'KGL - RWY 10', 'Operational', 'Jan 01, 2026', 'lamp 200W; Halogen');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('LGT-816', 'Rotating Beacon', 'Airfield Lighting', 'KGL - RWY 05L', 'Faulty', '03/02/2026', 'lamps out: 0/38');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('LGT-416', 'Rotating Beacon', 'Airfield Lighting', 'NBO - TWY C', 'serviceable', '04-07-26', '');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('GSE-750', 'Water Service Cart', 'Ground Support Equipment', 'JNB - Remote Stand R3', 'ACTIVE', '06-30-26', 'max payload 3t');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('GSE-103', 'Belt Loader', 'Ground Support Equipment', 'KGL - Cargo Apron', 'serviceable', '2026-11-11', 'odometer 9546 km');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('BHS-362', 'X-ray Screening Unit (HBS)', 'Baggage Handling', 'FIH - Baggage Hall B', 'Pending Repair', '2026-09-25', 'Vanderlande model S7-23');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('BHS-174', 'Sortation Tilt-Tray', 'Baggage Handling', 'Kigali Intl - Terminal 1 Arrivals', 'OK', '04-02-26', 'Daifuku model BG-88');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('BHS-518', 'Baggage Carousel', 'Baggage Handling', 'JNB - Carousel 2', 'maint.', '2026-02-13', 'capacity 1800 bags/hr');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('BHS-584', 'Sortation Tilt-Tray', 'Baggage Handling', 'Kigali Intl - Carousel 2', 'ACTIVE', 'Jan 31, 2026', 'capacity 1800 bags/hr');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('GSE-730', 'Aircraft Tow Tug', 'Ground Support Equipment', 'KGL - Fuel Farm', 'ACTIVE', '2025-12-01', 'fleet no. 7');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('LGT-492', 'Threshold Light', 'Airfield Lighting', 'FIH - RWY 28', 'In Service', 'Jul 21, 2026', '');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('BHS-355', 'X-ray Screening Unit (HBS)', 'baggage handling', 'LOS - Terminal 1 Arrivals', 'operational', '', 'speed 2.0 m/s');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('EMG-555', 'Fire Tender (ARFF)', 'Emergency Equipment', 'DAR - Terminal 1 L2', 'Under Maintenance', '2026-09-16', 'foam 1500L; water 9000L');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('', 'Pushback Tractor', 'Ground Support Equipment', 'NBO - Cargo Apron', 'serviceable', '09-27-26', 'fuel level 71%');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('LGT-389', 'PAPI', 'Airfield Lighting', 'KGL - TWY C', 'In Service', '', 'lamps out: 0/28');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('GSE-687', 'Belt Loader', 'Ground Support Equipment', 'JNB - Stand 12', 'OK', '2026-05-16', '');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('EMG-724', 'AED Defibrillator', 'Emergency Equipment', 'KGL - ARFF Bay', 'Pending Repair', '01-25-26', 'cert expiry 06-25-27');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('GSE-537', 'Passenger Boarding Stairs', 'Ground Support Equipment', 'EBB - Stand 7', 'OK', '20261022', 'engine hrs 3212');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('', 'Aircraft Tow Tug', 'Ground Support Equipment', 'FIH - Fuel Farm', 'u/s', '2026-06-09', 'electric');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('BHS-237', 'Belt Conveyor', 'Baggage Handling', 'FIH - Baggage Hall B', 'ACTIVE', '2026-06-22', 'hours: 9228');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('', 'VASI', 'Airfield Lighting', 'NBO - TWY C', 'ACTIVE', '20260428', 'lamps out: 5/16');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('BHS-223', 'Baggage Tug', 'Baggage Handling', 'LOS - Carousel 2', 'In Service', '2026-07-07', 'belt len=46m; motor 7.5kW');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('LGT-554', 'Rotating Beacon', 'Airfield Lighting', 'FIH - RWY 28', 'In Service', '12-06-25', '2-box unit; angle 2.9 deg');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('LGT-240', 'Runway End Identifier Lights (REIL)', 'Airfield Lighting', 'FIH - RWY 05L', 'OK', '2026-10-03', 'lamp 45W; Halogen');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('', 'ATR 72-600', 'aircraft', 'LOS - Hangar 1', 'Operational', '20260426', 'reg 5H-ZZW; Kenya Airways');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('LGT-883', 'PAPI', 'Airfield Lighting', 'NBO - TWY C', 'operational', '09-19-26', 'lamp 300W; halogen');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('LGT-697', 'Runway Edge Light', 'Airfield Lighting', 'KGL - RWY 05L', 'u/s', '20260511', 'lamp 300W; halogen');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('ACF-762', 'Boeing 737-800', 'Aircraft', 'EBB - Stand 4', 'Grounded', '20260203', '5Y-XFW / pax cfg J24Y250');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('EMG-519', 'AED Defibrillator', 'Emergency Equipment', 'KGL - ARFF Bay', 'ACTIVE', '', 'foam 6000L; water 9000L');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('GSE-406', 'Pushback Tractor', 'Ground Support Equipment', 'EBB - Fuel Farm', 'ACTIVE', '10/09/2026', 'Diesel');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('LGT-415', 'Runway End Identifier Lights (REIL)', 'Airfield Lighting', 'KGL - RWY 10', 'OK', '2025-12-10', 'lamps out: 3/27');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('GSE-875', 'Water Service Cart', 'Ground Support Equipment', 'EBB - Remote Stand R3', 'Pending Repair', 'Jun 03, 2026', 'electric');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('LGT-419', 'Wind Cone Light', 'Airfield Lighting', 'Kigali Intl - RWY 10', 'Faulty', '04-04-26', '');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('', 'De-icing Vehicle', 'Ground Support Equipment', 'DAR - GSE Depot', 'operational', '2026-01-28', 'fleet no. 47');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('BHS-553', 'Baggage Carousel', 'Baggage Handling', 'LOS - Make-up Area 3', 'In Service', '12-16-25', 'capacity 1200 bags/hr');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('EMG-278', 'Fire Extinguisher', 'Emergency Equipment', 'CPT - ARFF Bay', 'In Service', '12-30-25', 'pressure 11.5 bar');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('EMG-130', 'Runway Sweeper', 'Emergency Equipment', 'KGL - Fire Station 2', 'operational', '11-09-26', 'ICAO cat 7');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('ACF-759', 'Airbus A320-200', 'Aircraft', 'KGL - Stand 7', 'Operational', '2025-11-17', 'next C-check 26/09/2027');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('ACF-844', 'Cessna 208 Caravan', 'aircraft', 'EBB - Maintenance Apron', 'serviceable', '08/09/2026', 'reg 5N-ZWV; Air Peace');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('BHS-259', 'Belt Conveyor', 'Baggage Handling', 'EBB - Terminal 1 Arrivals', 'operational', '30/11/2025', 'capacity 1800 bags/hr');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('BHS-813', 'Loading Ramp/Belt Loader', 'Baggage Handling', 'DAR - Terminal 2 Dep. Hall', 'Faulty', '2026-07-10', '');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('BHS-354', 'Belt Conveyor', 'Baggage Handling', 'NBO - Belt 4', 'Decommissioned', 'Feb 07, 2026', 'capacity 1200 bags/hr');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('ACF-803', 'Airbus A330-300', 'Aircraft', 'DAR - Apron East', 'In Maintenance (C-check)', '2025-11-15', 'MTOW 351t');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('ACF-459', 'ATR 72-600', 'Aircraft', 'CPT - Hangar 1', 'operational', '2026-04-25', 'MSN 3787; delivered 2014');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('EMG-863', 'Evacuation Slide Trailer', 'Emergency Equipment', 'FIH - Terminal 1 L2', 'ACTIVE', '20260930', 'foam 3000L; water 6000L');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('BHS-489', 'Belt Conveyor', 'Baggage Handling', 'FIH - Baggage Hall B', 'OK', '20261013', 'hours: 18502');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('GSE-872', 'Passenger Boarding Stairs', 'ground support equipment', 'LOS - GSE Depot', 'In Service', '20260412', '');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('GSE-835', 'Lavatory Service Truck', 'Ground Support Equipment', 'EBB - Stand 12', 'operational', '06-01-26', 'odometer 61641 km');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('LGT-548', 'Rotating Beacon', 'Airfield Lighting', 'KGL - TWY A', 'operational', '09/07/2026', '');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('GSE-885', 'Ground Power Unit (GPU)', 'Ground Support Equipment', 'LOS - GSE Depot', 'Pending Repair', '24/10/2025', 'odometer 39485 km');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('EMG-281', 'Fire Tender (ARFF)', 'Emergency Equipment', 'ADD - Fire Station 1', 'ACTIVE', '', 'cert expiry 08/12/2026');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('GSE-770', 'Passenger Boarding Stairs', 'Ground Support Equipment', 'DAR - Fuel Farm', 'In Service', 'Feb 04, 2026', 'odometer 46660 km');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('LGT-788', 'Stopbar Light', 'Airfield Lighting', 'FIH - RWY 05L', 'Operational', 'Jul 28, 2026', 'lamps out: 2/20');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('LGT-636', 'VASI', 'Airfield Lighting', 'NBO - TWY C', 'Operational', '2026-07-21', 'lamp 200W; halogen');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('EMG-610', 'Emergency Shower/Eyewash', 'Emergency Equipment', 'Kigali Intl - Cargo Terminal', 'Operational', 'Jan 12, 2026', 'cert expiry 2028-04-03');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('LGT-864', 'Wind Cone Light', 'Airfield Lighting', 'Kigali Intl - RWY 05L', 'Under Maintenance', '25/07/2026', 'circuit C1 insulation res 82 Mohm');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('EMG-914', 'Emergency Medical Kit', 'Emergency Equipment', 'NBO - Fire Station 2', 'serviceable', '17/12/2025', 'foam 1500L; water 12000L');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('BHS-446', 'Make-up Unit', 'Baggage Handling', 'NBO - Terminal 1 Arrivals', 'In Service', '', 'hours: 17847');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('GSE-784', 'Belt Loader', 'Ground Support Equipment', 'NBO - Apron Stand 4', 'ACTIVE', '2026-11-05', 'fleet no. 24');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('GSE-237', 'De-icing Vehicle', 'Ground Support Equipment', 'Kigali Intl - Cargo Apron', 'ACTIVE', '2026-04-25', 'max payload 5t');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('EMG-354', 'Runway Sweeper', 'Emergency Equipment', 'CPT - Fire Station 1', 'ACTIVE', '20260122', 'pads exp 11-11-27');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('GSE-605', 'Fuel Bowser', 'Ground Support Equipment', 'DAR - Stand 7', 'Operational', '2026-08-12', 'max payload 25t');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('BHS-653', 'Make-up Unit', 'baggage handling', 'EBB - Baggage Hall B', 'OUT OF SERVICE', 'Jul 25, 2026', 'speed 1.7 m/s');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('ACF-848', 'Bombardier Q400', 'Aircraft', 'LOS - Hangar 1', 'In Service', '', 'reg 5X-HHZ; Uganda Airlines');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('GSE-749', 'Water Service Cart', 'ground support equipment', 'JNB - Cargo Apron', 'OUT OF SERVICE', '05/09/2026', 'fleet no. 12');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('LGT-482', 'Wind Cone Light', 'Airfield Lighting', 'Kigali Intl - TWY C', 'Decommissioned', '27/03/2026', 'lamps out: 1/12');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('ACF-848', 'Bombardier Q400', 'Aircraft', 'LOS - Hangar 1', 'In Service', '', 'reg 5X-HHZ; Uganda Airlines');

INSERT INTO STG_EQUIPMENTS (ASSET_ID, EQUIPMENT, CATEGORY, LOCATION, STATUS, LAST_INSPECTION, DETAILS) 
VALUES ('ACF-597', 'Airbus A330-300', 'aircraft', 'JNB - Maintenance Apron', 'OK', '04-26-26', 'MSN 5400; delivered 2013');

-- Loading data into inspections table
INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('SMOKE ODOR CONDITIONAL INSP REQUIRED PER AMM 05-51-XX DUE TO AN INCIDENT REPORTED BY THE CREW. DO TO REPORT OF BURNING SMELL BY F/A IN THE AFT GALLEY, A/C REQUIRES INSPECTION PER AMM 05-51-56-200-801 FOLLOWED FIM 21-00 TASK 830 FOUND SOURCE OF SMELL FROM CHILLER, FA VERIFIED AFTER TURNING OFF CHILLER IN FLIGHT SMELL WENT AWAY. REF LP# 7468188 ADD EMP:413693 UPDATED WITH SDR', 'CALA2026010212575', '01/01/2026', 'CALA', '67583');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AIRCRAFT IN BASE MAINTENANCE: CRACK IN PASSENGER CABIN FLOORBEAM  AT BS 540, RBL 2. REPLACED BREAK ASSEMBLY PANEL PER AARD 51-00-05-1.', 'AALA202601050865', '01/02/2026', 'AALA', '31189');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AIRCRAFT IN BASE MAINTENANCE: CRACK IN PASSENGER CABIN FLOORBEAM AT BS 540, LBL 2. REPLACED BREAK ASSEMBLY PANEL PER AARD 51-00-05-1.', 'AALA202601056048', '01/02/2026', 'AALA', '31189');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AIRCRAFT IN BASE MAINTENANCE: CRACK IN PASSENGER CABIN FLOOR SUPPORT AT BS 328, RBL 41. REPLACED INTERCOSTAL PER AARD 51-00-05-1.', 'AALA202601050291', '01/02/2026', 'AALA', '31189');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('NUMBER 1 ENG OIL QTY SLOWLY REDUCED TO 0 OVR 90 MINS ALL OTHER ENG IND. NORM AT THIS TIME. CAPT REPORTED THE OIL PRESSURE WAS 92 PSI UPON ENG SHUTDOWN AFTER LANDING CREW REPORTED ENG NR 1 OIL PRESSURE DROPPED DOWN TO 90 PSI. ACP''D ENG NR 1 INSPECT FOUND OIL COMING OUT OF VENT DRAIN FOR IDG DRIVE OIL SEAL DRAIN, WHILE THE ENG IS RUNNING. FOUND CORRECT IDG DRIVE SEAL INSTALLED REF IPC 72-61-04 -05 ITEM 45, REPLACED PACKING ON IDG DRIVE SEAL ASSY IAW AMM 24-11-01. REMOVED & REINSTALLED NR 1 ENG IAW AMM 24-11-01 ACCOMPLISHED ENG RUN & LEAK CHECK, OPS CHECK NORMAL  NO LEAKS NOTED UPDATE FOR INSPECTION ACCOMP NR 1 ENG IDG FEEDER CABLE INSTALLATION IAW GMM 09-10-05 MAINT ACTION COMPLETED. ACFT OK FOR SERVICE.', 'CALA2026010212586', '01/02/2026', 'CALA', '29240');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('DURING TAXI OUT FUEL IN LEFT TANK TRANSFERRED TO CENTER TANK WITHOUT TRANSFER ON. APPROX. 14.5 THOUSAND POUNDS TRANSFERED ON ITS OWN FROM LT TANK TO CNT TANK.A/C RETURNED TO THE GATE (BTB) AND MTX GROUNDED A/C AND TRANSFERRED FUEL FROM CTR TANK TO LT TANK IAW AMM 28-26-00. NO FUEL IN CTR TANK AS OF 19:50 LOCAL.AND RETURNED A/C TO SERVICE .', 'ABXA20260102001', '01/02/2026', 'ABXA', '22789');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('DURING TAXI OUT PILOT VERBAL RH T/R  REV. ISLN VALVE EICAS MEASAGE .APPEARED.A/C RETURNED TO GATE (BTB) AND MTX GROUNDED A/C . MTX DEFERRED RH T/R  FOR DEARTURE IAW  MEL 78-31-1 MX PROCEDURES ACCOMPLISHED PLACARDS INSTALLED MBCB 01/13/26.AND RETURNED A/C TO SERVICE.', 'ABXA20260103002', '01/03/2026', 'ABXA', '22570');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FLT# 745 JFK- PSE.   DURING BASE TO FINAL A STRONG SMELL WAS NOTED BY INFLIGHT IN THE CABIN. SMELL DID NO LAST LONG AFTER LANDING..  C/W INFORMATION NOTICE 2017-T015, STEP 1 , ISOLATRED FAULT TO TYPE 10, (AMBIENT AIR) PER TSM 05-50-00-810-085-BTDM 50-50-00-810-085-D. ACFT OK FOR SERVICE.', 'YENA2026010200001', '01/02/2026', 'YENA', '01610');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FLT # 938 SJD-JFK.   MAGIC MARKER SMELL IN FLIGHT DECK AND FWD GALLEY , APU BLLED BOTH PACKS ON. ( APU SYSTEM ), AIRCRAFT N2039J OPERATING FLIGHT 938 SJD - JFK REPORTED A CABIN ODOR EVENT. THE FLIGHT CREW REPORTED PACK 1 FUME EVENT ON TAKEOFF, LEVEL 2 DIRTY SOCK SMELL. THE ODOR DISSIPATED AFTER SELECTING PACK 1 OFF. THE AIRCRAFT HAS BEEN TAKEN OUT OF SERVICE AT JFK FOR TROUBLESHOOTING. THIS AIRCRAFT HAD ONE PREVIOUS REPORT RELATED TO THIS EVENT WITHIN THE LAST 30 DAYS.', 'YENA2026010200002', '01/02/2026', 'YENA', '09016');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FLT # 988 LAX- BOS. " FLIGHT ATTENDANTS REPORT DIRTY SOCK SMELL DURING INITIAL CLIMB. ODOR WAS MOST PREVALENT BETWEEN ROWS 6-11. FLT CREW COMPLETED CABIN ODOR RECOGNITION AND ISOLATION CHECKLIST. PROCEDURE WAS INCONCLUSIVE AND NEITHER PACK ISOLATED THE ODOR. APPROXIMATELY ON HOUR AFTER TAKE OFF, FUMES ODOR REPORTEDLY DISSIPATED. NO FURTHERFUMES OR ODORS REPORTED AND FLIGHT CONTINUED TO DESTINATION WITHOUT FURTHER INCIDENT.; COMPLIED WITH INFORMATION NOTICE 2017-T015. STEEP 1, ISILATED FAULT TO TYPE 10 AMBIENT AIR DURNING (CLIMB) FLIGHT PHASE. RAN APU AND ENG''S INSOLATED. NO ODOR NOTED PER TSM 05-50-00-810-085-B / TSM05-50-00-810-058-D. ACFT OK FOR SERVICE', 'YENA2026010200003', '01/01/2026', 'YENA', '08178');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FLT 1734 SFO-BOS (ETOPS).   PACK 1 REG FAULT (ECAM INDICATION 3) ON BLEED PAGE 4) PACK OUTLET TEMPERATURE).; (RESOLVED ON W/O: 1464867 TASKCARD: NR-00002 ) REMOVED AND REPLACED  BYPASS VALVE  PER AMM 21-61-00, MX -4 UPDATED MDDR CLEAR.', 'YENA2026010200004', '01/01/2026', 'YENA', '12274');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FO FLASHLIGHT SEAL.  F/O FLASHLIGHT SEAL VISUAL CHECK IAW AMM 25-64-01-210-801 REV 105. SEAL IS IN GOOD CONDITION, NO DAMAGE FOUND.', 'UIEA2026010200001', '01/01/2026', 'UIEA', '67993');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('LG NOSE DOOR OPEN CAUTION MESSAGE AFTER GEAR UP SELECTED ON DEPARTURE. (FLIGHT 3678)  PERFORMED INSPECTION OF NLG DOORS AS REQUIRED FOR LG NOSE DOOR OPEN CAS MESSAGE. FOUND NLG AFT RH DOOR LINKAGE ROD TO HAVE SNAPPED CAUSING MESSAGE. SEE EAML 1787153 FOR WORK PERFORMED. DURING INSPECTION ALSO FOUND NLG LANDING LIGHT CANNON PLUG DAMAGED. SEE EAML 1787149 FOR WORK PERFORMED. PERFORMED GEAR SWINGS TO VERIFY DOOR RIGGING IAW AMM 32-22-03. DOOR IS WITHIN RIG. OPS CHECK GOOD AT THIS TIME.', 'SWIA2026010200001', '01/01/2026', 'SWIA', '17000759');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('EMERGENCY HORIZONTAL PHOTOLUMINESCENT STRIP AT 1D MIDDLE SECTION DOESN''T WORK.  R & R EMERGENCY PHOTOLUMINESCENT STRIP AT 1D IAW AMM 33-50-21. CHECKED OK.', 'SIMA20260101001', '01/01/2026', 'SIMA', '17000844');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AFT L/H EXTERIOR OVERWING EXIT EMERGNECY LIGHT INOPERATIVE.  REMOVED AND REPLACED AFT LT EXTERIOR OVERWING EXIT EMERGENCY LIGHT LAMP IAW AMM 33-51-04-960-801. OPS CHECK GOOD AT THIS TIME', 'SCNA20260105003', '01/04/2026', 'SCNA', '34414');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('EMERGENCY EXIT LIGHT ON LEFT OVERWING ILLUMINATE EVEN THOUGH THE SWITCH IS OFF AND WE CAN NOT GET THE LIGHT SO TURN OFF.  REPLACED LT OVERWING EMERGENCY LIGHT BATTERY PACK IAW AMM 33-51-06.  OPS CHECKED GOOD.', 'SCNA20260105004', '01/04/2026', 'SCNA', '33971');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('R1 GIRT BAR NOT IN PLACE TIGHTLY.  INSPECTED FITMENT ON R1 SLIDE GIRT BAR. NO DEFECTS NOTED. GIRT BAR FITMENT IN SPEC. IAW AMM 25-66-00', 'SCNA20260102002', '01/01/2026', 'SCNA', '39951');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FLIGHT 2204. MAIN CABIN DOOR ARMING LEVER DID NOT SIT FLUSH WITH VENT FLAP LEVER ON DOOR CLOSURE. INDICATORS NORMAL, BUT ABNORMAL LEVER SEATING. REMOVED FROM SERVICE. FOUND SPRING DISCONNECTED ON VISUAL LOCK INDICATOR FOR ARM/ DISARM LEVER.  FORWARD PAX DOOR LINER ( UPPER) REMOVED TO FOM, REF AMM 25-23-04-000-801-A. FORWARD PAX DOOR SEAL AND SEAL RETAINERS REMOVED TO FOM. REF AMM 25-23-08-000-801-A. BGOOD 1013645 12/31/25. REPLACED WASHER, SPRING, LOCK, REF AMM 52-11-22-400-802-A STEP1-6G, NO HELP.  FOUND ARM/DISARM INDICATOR OUT OF RIG AND CONTACTING AIRFRAME, ADJUSTED ARM/DISARM INDICATOR PER AMM 52-11-00-820-801-A STEP 9.V., MCN E520141-01 ISSUE #1, AND MCN E520147-01 ISSUE #1. REINSTALLED FWD PAX DOOR UPPER LINER REF AMM 25-23-04-400-801-A, AND REINSTALLED FWD PAX DOOR SEAL AND RETAINERS REF AMM 25-23-08-400-801-A, ARMING LEVER SITS FLUSH WITH VENT FLAP LEVER, NO FURTHER DEFECTS NOTED.', 'QXEA2026010200001', '01/01/2026', 'QXEA', '17000961');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FLIGHT 2217. L2 DOOR ARMING LEVER GETS CAUGHT WHEN TRYING TO DISARM IT. REMOVED FROM SERVICE.TROUBLESHOOTED DOOR PER AMM 52-12-40-700-802-A. FOUND GIRT BAR GETS STUCK IN THE LEFT FLOOR FOOTING. FLOOR FITTING REQUIRES ADJUSTMENT. ADJUSTED LEFT FLOOR FITTING AS PER AMM MCN E520132-01 ISS. #1. CYCLED ARM/DISARM LEVER MULTIPLE TIMES  ARM/DISARM LEVER NO LONGER GETS STUCK. NFDN. ACFT RETURNED TO SERVICE. NO PARTS REPLACED.', 'QXEA2026010200002', '01/02/2026', 'QXEA', '17000713');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('RIGHT HAND PYLON PANEL, 429NR, HAS 2 CHAFED AREAS OUT OF LIMITS.   REPAIRED', 'JR2R20260105953', '01/05/2026', 'JR2R', '17000559');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('LEFT HAND WING, FIXED LEADING EDGE OVER PYLON HAS AN EXISTING REPAIR WITH CHAFE MARKS OUT OF LIMITS.   REPAIRED', 'JR2R20260104069', '01/04/2026', 'JR2R', '17000559');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('RIGHT HAND WING, FIXED LEADING EDGE OVER PYLON HAS AN EXISTING REPAIR WITH CHAFE MARKS OUT OF LIMITS.   REPAIRED', 'JR2R20260104077', '01/04/2026', 'JR2R', '17000559');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('EXISTING DOUBLER ON FLOOR SUPPORT AT RBL 11 BETWEEN FRAME 87-88 IS CORRODED OUT OF LIMITS,   REPAIRED.', 'JR2R20260104015', '01/04/2026', 'JR2R', '17000394');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('REPAIR IS WORN AND GOUGED ON TOP OF THE NR 2 PYLON L/E JUST AFT OF THE INLET COWL AT THE 11 O''CLOCK POS. AFT LOOKING FWD.', 'IXXA20260104003', '01/02/2026', 'IXXA', '25448');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AREA 1 HAS CRACK INDICATION WHILE PERFORMING BS1809.5 HFEC OPEN HOLE SCANS PER ATI-EO-5300-767-07548, SB 767 53A0078 REV 6, FOUND DEFECTIVE HOLE AREA 1 THE LWR AFT HOLE WAS MISSING MATERIAL. REF 8100-9 202512125726-0004, TIN-TIN 25-0256-01C', 'IXXA20260104002', '01/04/2026', 'IXXA', '25448');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('RIGHT WING OTBD FLAP FAIRING 672BB T/E FRAME IS CHAFED', 'IXXA20260104001', '01/04/2026', 'IXXA', '25448');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('INTERCOSTAL IN FLC RBL 7 STA 510 HAS A CRACK', 'IXXA20260103001', '01/03/2026', 'IXXA', '25448');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FLC BILGE PANEL LOCATED UNDER PDU 5C IS CORRODED AT STA 510 RBL 5', 'IXXA20260103002', '01/03/2026', 'IXXA', '25448');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('CREW ENTRY DOOR- HANDLE IS MAKING CONTACT WITH PAN AND WORN AT ATTACHMENT TO SLIDING SHAFT ASSY,REF CMM 52-11-08 AND AMM 52-12-01-646-001 DOOR INSPECTION.', 'IPXA2026010224433', '01/02/2026', 'IPXA', '23726');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('SPOILER FAIL MESSAGE DURING CRUISE FLIGHT AT ABOUT 36K WITH AIRSPEED ABOUT 270 IAS, MESSAGE REMAINED UNTIL ABOUT 11K, OPEN INDIACTION ON EICAS WITH NO VISUAL INDICATION NOTICED. CMC MESSAGE OF SPOILER INBD FAIL   FACT  31DEC25  18:09  CLT   R&R''D SPOILER CONTROL UNIT IAW AMM 27-63-02. OPS CHECK GOOD IAW AMM 27-63-01. A/C OK FOR SERVICE UPON COMPLETION OF SATISFACTORY EVAL FLIGHT REF LP 361505-3.', 'HNAA2026010100001', '01/01/2026', 'HNAA', '14500860');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('ON CLIMB OUT FROM KGLS, RIGHT SIDE LANDING GEAR WOULD NOT RETRACT.', 'HEEA202601020001', '01/01/2026', 'HEEA', '760619');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('EMERGENCY LIFE RAFT STOWAGE  COMPARTMENT LATCH CRACKED, HINDERING ACCESS. ABLE TO OPEN COMPARTMENT DOOR AND INSP, REF  B767 AMM: 25-62-01-4-6/ IPC: 25-62-55-01 FIG01 SH7.  FOUND ITEM 360 LATCH ASSY PLASTIC HOUSING CRACKED.   AMM: 25-62-01-4-6  AMM: 25-60-00-00  IPC: 25-62-55-01  REMOVED AND REPLACED LATCH ASSY, REF AMM 25-62-01-4-6/25-60-00-00 IPC: 25-62-55-01. OP''S CK  NML, ITEM OK FOR SVC.', 'FDEA202601010001', '01/01/2026', 'FDEA', '42711');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FOUND ON WALK AROUND GALLEY AREA CEILING EMERGENCY  LIGHT INOP.  ATTEMPTED RELAMPING OF GALLEY AREA CEILING LIGHT.  FOUND BULB SIEZED IN LIGHT ASSEMBLY.  REMOVED AND  REPLACED GALLEY AREA CEILING EMERGENCY LIGHT  ASSEMBLY REF ABOVE 777 AMM.  OPS CHECK GOOD.    A/C OK FOR SERVICE.   FACT 02JAN26 06:51   MEM  AMM: 33-51-03-2  ATTEMPTED RELAMPING OF GALLEY AREA CEILING LIGHT.  FOUND BULB SIEZED IN LIGHT ASSEMBLY.  REMOVED AND  REPLACED GALLEY AREA CEILING EMERGENCY LIGHT  ASSEMBLY REF ABOVE 777 AMM.  OPS CHECK GOOD.  MPN  0105924-005, .  NO SERIAL NUMBER MANUFACTURER IS  LUMINATOR AREOSPACE.  A/C OK FOR SERVICE.', 'FDEA202601020002', '01/02/2026', 'FDEA', '66259');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('EXISTING REPAIR FOUND AT # 2 CARGO DOOR AFT LOWER CORNER CUTOUT AREA  COMPLIED WITH EA # F-5330-T0305556 B TITLE: FUSELAGE PLATES & SKINS - REPLACEMENT OF   EXISTING STA 1440 FUSELAGE SKIN REPAIR AT 24R-25R (# 2 CARGO DOOR OPENING)', 'FDEA202601030003', '01/03/2026', 'FDEA', '24368');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('UNABLE TO CLOSE L-1 DOOR FROM INSIDE OR OUTSIDE.  AMM 52-11-00-2  ACCESSED L1 DOOR VIA R1 DOOR, OPERATED L1 DOOR FROM INSIDE ACFT DOOR OPERATED NORAMLLY. OPENED AND CLOSED L1 DOOR FROM EXTERIOR, DOOR OPERATED NORMALLY. ALL OPENINGS AND CLOSINGS OF L1 DOOR NORMAL. ACFT OK FOR SERVICE.', 'FDEA202601030004', '01/03/2026', 'FDEA', '28482');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AIRCRAFT IN BASE MAINTENANCE: ** COCKPIT - R1 WINDOW VERTICAL POST FOUND CRACK.  MAINTENANCE REPLACED R1 WINDOW VERTICAL POST AS PER AMM 56-11-01 REV 254 DEC-08-2025.', 'AALA202601058706', '01/01/2026', 'AALA', '41665');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AIRCRAFT IN BASE MAINTENANCE: FATIGUE CRACKS FOUND RADIATING FROM THE FASTNER HOLE ON THE LH SIDE OF THE FUSELAGE SKIN BETWEEN FR 13 AND FR 14 AND Z+790 AND Z+950. MAINTENANCE EXTERNAL DOUBLER REPAIR. REF SRM 51-70-20, SRM 53-11-11-300-041, REPAIR DRAWING R53D10000 B, AND EA 371117.', 'AALA202601051733', '01/01/2026', 'AALA', '1348');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AIRCRAFT IN BASE MAINTENANCE: CORROSION ON MAIN CABIN FLOOR SUPPORT AT FR 16 AND LBL 41. REPLACED FLOOR SUPPORT PER SRM 51-72-11.', 'AALA202601053486', '01/05/2026', 'AALA', '6272');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AIRCRAFT WAS GROUNDED: AN EMERGENCY WAS DECLARED DUE TO: DURING CLIMB TO 5000 FORWARD CARGO DOOR LIGHT ILLUMINATED. AIRCRAFT AIR INTERRUPTED BACK TO AND LANDED SAFELY AT ORD. PSEU BITE PREVIOUS FLIGHT FAULTS 52-72001. NO EXISTING FAULTS SHOWN. TROUBLESHOT PER FIM 52-30-00-810-803. FOUND FORWARD CARGO DOOR WARNING SWITCH S960 OUT OF ADJUSTMENT AT 0.75 INCH PER AMM 52-71-31. CORRECTED TO 0.81 INCH WHICH IS NOW WITHIN LIMITS. OPERATIONAL CHECK GOOD. PSEU BITE TEST IS GOOD PER FIM 32-09, TASK 801.', 'AALA202601057985', '01/04/2026', 'AALA', '31208');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AIRCRAFT WAS GROUNDED: AN EMERGENCY WAS NOT DECLARED DUE TO: NUMBER 2 ENGINE HYDRAULIC LOW PRESSURE IN FLIGHT. AIRCRAFT AIR INTERRUPTED BACK TO AND LANDED SAFELY AT MIA. PARTIAL WORK ACCOMPLISHED FOUND ENGNE DRIVE PUMP HOSE QUICK DISCONNECT FITTING DAMAGED. REMOVED AND REPLACED NUMBER 2 ENGINE EDP HOSE QUICK DISCONNECT PRESSURE HOSE (AALA202601053881), PER AMM 29-11-11. ALSO REMOVED AND REPLACED NUMBER 2 ENGINE HYDRAULIC SUPPLY LINE HOSE (AALA202601050137), PER AMM 29-50-11 AND 29-11-11. ACCOMPLISHED LEAK CHECK, PER AMM 71-00-00.', 'AALA202601053881', '01/02/2026', 'AALA', '33314');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AIRCRAFT WAS GROUNDED: FUMES REPORTED IN TRHE COCKPIT ON MULTIPLE DIFFERENT LEGS. REMOVE AND REPLACED RECIRCULATION AIR FILTER. PER AMM 21-25-01-000-801.', 'AALA202601057674', '01/01/2026', 'AALA', '33330');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AIRCRAFT WAS GROUNDED: REPEATED FUMES IN THE COCKPIT. **SUPPLEMENTAL REPORT WILL BE SUBMITTED**(OPEN).', 'AALA202601052621', '01/03/2026', 'AALA', '33330');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AIRCRAFT WAS GROUNDED: AN EMERGENCY WAS NOT DECLARED DUE TO: NUMBER 2 ENGINE HYDRAULIC LOW PRESSURE IN FLIGHT. AIRCRAFT AIR INTERRUPTED BACK TO AND LANDED SAFELY AT MIA. PARTIAL WORK ACCOMPLISHED FOUND ENGNE DRIVE PUMP HOSE QUICK DISCONNECT FITTING DAMAGED. REMOVED AND REPLACED NUMBER 2 ENGINE EDP HOSE QUICK DISCONNECT PRESSURE HOSE (AALA202601053881), PER AMM 29-11-11. ALSO REMOVED AND REPLACED NUMBER 2 ENGINE HYDRAULIC SUPPLY LINE HOSE (AALA202601050137), PER AMM 29-50-11 AND 29-11-11. ACCOMPLISHED LEAK CHECK, PER AMM 71-00-00.', 'AALA202601050137', '01/02/2026', 'AALA', '33314');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AIRCRAFT IN BASE MAINTENANCE: INOP UNIT EPSU POSITION RH SIDE EMERGENCY EXIT AREA AT PASSENGER CABIN. MAINTENANCE REPLACED EMERGENCY POWER SUPPY UNIT (EPSU) POSITION RH EMERGENCYEXIT AREA AT PASSENGER CABIN  IAW A320 FAM AMM 33-51-38-000-001-A AND A320 FAM AMM 33-51-38-400-001-A.', 'AALA202601057945', '01/02/2026', 'AALA', '1844');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AIRCRAFT IN BASE MAINTENANCE: INOP UNIT EPSU POSITION LH EMERGENCY EXIT AREA AT PASSENGER CABIN. MAINTENANCE REPLACED EMERGENCY POWER SUPPLY UNIT (EPSU) POSITION LH EMERGENCY EXIT AREA AT PASSENGER CABIN  IAW A320 FAM AMM 33-51-38-000-001-A AND A320 FAM AMM 33-51-38-400-001-A.', 'AALA202601059037', '01/02/2026', 'AALA', '1844');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AIRCRAFT WAS GROUNDED: SEAT 9ABC AND 10 ABC EMERGENCY LIGHT INOP. FOUND CONNECTOR LOOSE AT ROW 10 ABC . SECURED CONNECTOR IAW AMM 33-51-00.', 'AALA202601057852', '01/01/2026', 'AALA', '1069');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AIRCRAFT WAS GROUNDED: FLIGHT DECK DOOR VERY DIFFICULT TO OPERATE IN FLIGHT.  DOOR DRAGS ON FLOOR AND STRIKE LATCHES APPEAR TO PROTRUDE TOO FAR.  DOOR CANNOT BE PULLED CLOSED FROM OUTSIDE FLIGHT DECK. MAINTENANCE REPLACE UPPER HINGE HARDWARE IAW AMM 52-51-11.', 'AALA202601058756', '01/03/2026', 'AALA', '1378');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AIRCRAFT WAS NOT GROUNDED: SEAT 8D FWD. EMERGENCY EXIT LIGHT INOP. MAINTENANCE FOUND LIGHT ASSEMBLY DISLODGED , RE-SECURED AS REQUIRED.', 'AALA202601055247', '01/03/2026', 'AALA', '30255');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AIRCRAFT IN BASE MAINTENANCE: EXCESSIVE PLAY HINGE ARM 4 ELEVATOR ON RH HORIZONTAL STABILIZER. MAINTENANCE REPLACED HINGE ARM #4 ELEVATOR ON RH IAW A320 FAM AMM-55-16-42-000-001-A AND IAW A320 FAM AMM-55-16-42-400-001-A.', 'AALA202601050189', '01/04/2026', 'AALA', '5745');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AIRCRAFT IN BASE MAINTENANCE: REPLACE  HINGE ARM 3 ELEVATOR ON RH HORIZONTAL STABILIZER. MAINTENANCE REPLACED HINGE ARM #3 ELEVATOR ON RH I.A.W A320 FAM AMM 55-16-42-000-001-A AND I.A.W A320 FAM AMM 55-16-42-400-001-A.', 'AALA202601057185', '01/04/2026', 'AALA', '5745');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AIRCRAFT WAS GROUNDED: AFTER ONE HOUR AT CRUSE FLIGHT, DOOR 2L  ARM INDICATIONS ON FLIGHT DECK DOOR/OXY PAGE INDICATE DISARMED.  FLIGHT ATTENDANT PANEL IN FORWARD GALLEY HAS A FLASHING DISARMED INDICATION. DOOR 2L ARM LEVER IS IN THE ARMED POSITION. ALL INDICATIONS WERE NORMAL PRIOR TO CRUISE FLIGHT. MAINTENANCE REPLACED L2 DOOR PROX SWITCH PER AMM 52-73-11-000-00 2A/400-002-A PREFORMED OPERATIONAL TEST AMM 52-73-00-710-001-A.', 'AALA202601053101', '01/04/2026', 'AALA', '1371');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AIRCRAFT IN BASE MAINTENANCE: REPLACE HINGE ARM 6 ELEVATOR ON RH HORIZONTAL STABILIZER . MAINTENANCE REPLACED HINGE ARM #6 ON ELEVATOR RH IAW A320 FAM AMM-55-16-42-000-001-A AND IAW A320 FAM AMM-55-16-42-400-001-A.', 'AALA202601057539', '01/04/2026', 'AALA', '5745');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AIRCRAFT WAS NOT GROUNDED: EPSU EXT LOAD EMER R FAULT (EXT LIGHTS FAULT). MAINTENANCE FOUND EXTERIOR BULBS BURNED OUT RE-LAMPED IAW AMM 33-51-15.', 'AALA202601059513', '01/04/2026', 'AALA', '1134');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AIRCRAFT WAS NOT GROUNDED: F/A REPORTS THEY ARE UNABLE TO ARM AFTER RIGHT CABIN DOOR. RESECURED SLIDE BUSTLE IN REFERENCE WITH AMM 25-62-50.', 'AALA202601059753', '01/04/2026', 'AALA', '1065');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('DURING THE TRENT, 700, HP AND IP COMPRESSOR INCOMING BORESCOPE, SANAD DISCOVERED FOD WAS DETECTED INSIDE THE ROTOR PATH; THE FOD IS SUSPECTED TO BE A BORESCOPE TIP. THE FOD WAS FOUND ON THE LINER SURFACE OF THE INTERMEDIATE PRESSURE COMPRESSOR (IPC) STAGE 6 AT APPROXIMATELY THE 6 O’CLOCK POSITION.  A SECOND FOD WAS IDENTIFIED AT IPC STAGES 4 AND 8.  A THIRD FOD WAS ALSO FOUND IN HIGH PRESSURE COMPRESSOR (HPC) STAGES 1 AND 2.', '2026FA0000000', '01/02/2026', '', '');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('ENGINE DATA PLATE (P/N''S 649-804-020-0, 649-804-023-0, 649-804-024-0, 649-804-027-0), DETACHES FROM THE ENGINE FAN FRAME. THIS ALL EA PROVIDES TEMPORARY RELIEF AND INITIATES EA M-20-172-00810-TLD TO AUTHORIZE A 45-DAY DEFERRAL OF REINSTALLATION OF DATA PLATE OR THE BRACKET AND DATA PLATE ASSEMBLY.', 'SWAA2026F00001', '01/01/2026', 'SWAA', '29358');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('PER CUSTOMER REQUEST MUST BE EVALUATED EXISTING NICKS LOCATED FROM FR15 TO FR17+100MM, BETWEEN STRG 26LH AND 26RH. 7. EVALUATED BLEND OUT WITH CLAD LAYER PENETRATED AND FOUND OUT LIMITS PER ERJ190 PART II SRM 53-10-01, AD 51, PARG. 4B, TABLE 102, FIG. 101, SHEET 4 (DAMAGE IN ZONE NOT ALLOWED). THE CONDITION REPORTED WAS REPAIRED IAW ETD2025-190-933360 AND DOCUMENTED BY COOPESA COO-EO-2025-23576, UNDER JOB A1Q271 NRI 21-60', 'EE4Y2026010323690', '01/03/2026', 'EE4Y', '151');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('DURING THE STRUCTURAL INSPECTION, NICKS WERE FOUND ON THE FORWARD FUSELAGE BETWEEN FR17 +100MM AND FR20 + 165MM AND BETWEEN S-26L AND S-26R ON THE EXTERNAL SKIN. THE DAMAGE WAS BLENDED IN ACCORDANCE WITH ERJ-190 SRM PART II 51-10-03, TYPES A AND D. EVALUATED THE BLEND-OUT WITH CLAD LAYER PENETRATION AGAINST THE LIMITS SPECIFIED IN ERJ-190 SRM PART II 53-10-01, AD 51, PARAGRAPH 4B, TABLE 102, FIGURE 101, SHEET 4. THE DAMAGE IS LOCATED IN A ZONE WHERE IT IS NOT ALLOWED. THE CONDITION REPORTED WAS REPAIRED IAW ETD2025-190-933363 AND DOCUMENTED BY COOPESA COO-EO-2025-23632, UNDER JOB A1Q271 NRI 21-61', 'EE4Y2026010323691', '01/03/2026', 'EE4Y', '151');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('DURING THE STRUCTURAL INSPECTION, THE FUSELAGE RH SKIN PANEL LOCATED BETWEEN FR01–FR05 AND STRG 08RH–15RH WAS FOUND WITH 32 DENTS. EVALUATED DENTED SKIN AGAINST LIMITS PER ERJ-190 PART II SRM 53-10-01, AD 52, PARAGRAPH 3F. ADDITIONALLY, 32 DENTS WERE RECORDED IN THE FORWARD FUSELAGE SKIN PER CUSTOMER RECORDS. TOTAL OF DENTS IN FORWARD FUSELAGE ARE 64 AND EXCEEDS THE LIMIT OF 10EA AS STATED ON ERJ-190 SRM 53-10-01, AD 52 PARAGRAPH 3F (7). THE CONDITION REPORTED WAS REPAIRED IAW ETD2025-190-933486 AND DOCUMENTED BY COOPESA COO-EO-2025-23581, UNDER JOB A1Q271 NRI 21-63', 'EE4Y2026010323692', '01/03/2026', 'EE4Y', '151');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('CUSTOMER REPORTS CORROSION DAMAGE AFFECTING THE CENTER FUSELAGE II SKIN INNER FACE, LOCATED IN THE STRG-29LH LOCATION, AT FR73+130MM. VERIFIED BLEND OUT WITH CLAD LAYER PENETRATED AND FOUND OUT OF LIMITS IAW ERJ190 PART II SRM 53-22-01, AD51, PARAG. 5A (2), TABLE 102, FIG. 104 SHEET 4. THE CONDITION REPORTED WAS REPAIRED IAW ETD2025-190-933873 AND DOCUMENTED BY COOPESA COO-EO-2025-23604, UNDER JOB A1Q271 NRI 21-64', 'EE4Y2026010323693', '01/03/2026', 'EE4Y', '151');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('#3 MLG TIRE BLEW ON LANDING ROLL. REQUIRED CONDITIONAL INSPECTION. PERFORMED CONDITIONAL INSPECTION I.A.W. AMM 05-51-54, NO OTHER DEFECTS NOTED. REMOVED AND REPLACED #3 MLG WHEEL ASSY PER AMM 32-45-11. ANTI-SKID CONTROL SYSTEM CHECKED, FAILED LOCKED WHEEL PROTECTION TEST INTERMITTENTLY. ITEM TRANSFERRED MEL 32-02-01, CAT C AUTH # D32JAN0326-1, EXP. 01/13/26. PER AMM, THE OPPOSITE WHEEL ON THE SAME AXLE REQUIRES REPLACEMENT. THE #4 TIRE WAS PLACED ON EO B737-32-45-01, WHEEL REPLACEMENT AT FIRST AVAILABLE MX OPPORTUNITY.', '4TXA2026010422501', '01/03/2026', '', '23988');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AIRCRAFT WAS NOT GROUNDED: R3 DOOR DAMPER AND EMERGENCY OPERATION CYLINDER PRESSURE LOW. SERVICED DOOR DAMPER AND EMERGENCY OPERATION CYLINDER PER AMM 52-22-00.', 'AALA202601044291', '01/04/2026', 'AALA', '6908');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('EMERGENCY EXIT LIGHT BULB COME ON INTERMITTENTLY USUALLY DURING LANDING. GROUNDED - YES. OPS CHECKED EMERGENCY AISLE LIGHT AT ROW 27 ABC. LIGHT WORKS NORMALLY. REF AMM TASK 33-51-03-960-803.', 'ASAA2026010163525', '01/01/2026', 'ASAA', '36355');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('RIGHT FWD OVERWING EMERGENCY EXIT LIGHT INOPERATIVE.  GROUNDED - YES. R/H EXTERIOR FWD OVERWING EMER EXIT RE-LAMPED, OPS CHECK GOOD IAW AMM 33-51-04. AFT R/H EMER IAW AMM 52-22-00.', 'ASAA2026010263526', '01/02/2026', 'ASAA', '67426');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('L1 DOOR EXCESSIVELY HARD TO SWING OPEN OR CLOSED. FEELS HEAVY ON HINGE POINTS AND REQUIRES UNUSUALLY ADDITIONAL EFFORT.  GROUNDED - YES.  PERFORMED AMM TASK 52-11-00-200-801. FOUND NO EXCESSIVE WEAR OR DRY AREAS. FOUND NO LEAKAGE OR WEAR ON SNUBBER. DOOR OPERATION IS SMOOTH WITH NO BINDING OR POPPING NOTED. NO HISTORY FOR ANY FWD PASSENGER DOOR ISSUES.', 'ASAA2026010363543', '01/03/2026', 'ASAA', '68521');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('F/A REPORTS L1 DOOR HANDLE JAMMED/WOULD NOT OPEN. GROUNDED - YES. OPS CHECK DOOR PER FIM 52-10. OPS CHECKS NORMAL.', 'ASAA2026010263552', '01/02/2026', 'ASAA', '41734');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('DURING EMERGENCY LIGHT TEST. FOUND LT SIDE BOTH OVERWING LIGHTT & OVERWING ESCAPE GROUND ILLUMINATION LIGHT & RT SIDE FWD OVERWING LIGHT INOPERATIVE. GROUNDED - YES.  REPLACED EMERGENCY EXIT LIGHT BATTERY PACK (M1670) THEN LT SIDE AFT OVERWING LIGHT & OVERWING ESCAPE GRD ILLUMINATION LIGHT TEST PASSED IAW AMM TASK 33-51-06-960-806. LT & RT FWD OVERWING DOOR EMERGENCY EXIT LIGHT BATTERY PACK REPLACEMENT REQUIRED. R & R EMERGENCY EXIT LIGHT BATTERY PACK M 1676 AND M 2335. IAW AMM 33-51-06. OPS CHECKED GOOD. ALL EMERGENCY LIGHTS ARE OPERATIONAL.', 'ASAA2026010263560', '01/02/2026', 'ASAA', '34594');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('ATB- FA REPORTS THREE LOUD SOUNDS COMING FROM MAIN CABIN DOOR DURING CLIMB OUT. CABIN PRESSURE INDICATING NORMAL. GROUNDED - YES. CLEANED MAIN DOOR SEAL. CONDITION OF SEAL GOOD. PERFORMED CABIN PRESSURIZATION TO DP OF 7 PSI TWICE. IAW WITH AMM 213000-780801. NO NOISE DETECTED. OK FOR SERVICE.', 'ASAA2026010262662', '01/02/2026', 'ASAA', '55182');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('DAMAGE FROM BAGGAGE CART AT RT SIDE OF FUSELAGE. BS 344-2 - 360+3, S20R-1 - S20R+10.5.  MEASUREMENTS: HEIGHT: 7.3" WIDTH: 20.75" DEPTH: 0.24".  INSPECTED AREA, THE DAMAGE BS 344 -360, S20R - S21R. STR 20R APPEARS TO BE BENT, CAUSING THE ATTACHING CLIPS ON BOTH SIDES TO BE BENT. THE RIB AT BS 360 HAD A CRACK JUST BELOW S20R,  MEASURES APPROX 1.5 INCHES.  REINSTALLED INSULATION BLANKETS AND WIRE BUNDLE,   REPAIRED FUSELAGE EXTERNAL SKIN FROM BS 344 - 360, & INTERNAL FRAME STRAP BS 360 IAW EC/RA 4310-08762 & ESR-WI 2024209-1-14457.', 'CALA2026010512656', '01/02/2026', 'CALA', '28947');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('DAMAGE FROM BAGGAGE CART AT FWD CARGO DOOR. BS 440+7 - 440+13.7, S20R-2 - S20R+2.4.   DENT IS WITHIN LIMITS IAW SRM 52-30-01-1A-1 SEC 4, PARA B, SUBSECTION (4) FIG 103, ALLOWABLE DAMAGE 1, DETAIL F.  DENT IS 7.00 INCHES LONG, 4.250 WIDE, .320 DEEP.  NO CRACKS OR CREASES, NO ADJACENT FASTENERS AFFECTED NOR FASTENER HOLES, DID NOT FILL DENT.', 'CALA2026010512657', '01/02/2026', 'CALA', '28947');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('OVEN 706 BURN SMELL WITH SMOKE & POPPING NOISE. ERROR CODE 2000,  REPLACED OVEN 706 IAW AMM 25-32-00. OPS CHECKED OK. LEAK CHECKED OK.', 'CALA2026010512659', '01/02/2026', 'CALA', '36400');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('LAVATORY D3,  SMOKE ALARM WITH NO SIGNS OF SMOKE. ALARM TURNED OFF ON IT`S OWN.  NO SMOKE OR ODOR WAS TRACED BY F/A.  LOOKED FOR ANYTHING SUSPICIOUS INCLUDING UNDER SINK AND WAS UNABLE TO LOCATE ANYTHING SUSPICIOUS.  NO HISTORY FOUND.  REF TSM 26-14 TASK 801, SINCE ALARM WAS VERY BRIEF, AND STOPPED THE FAULT IS CLEARED. NOTE PASSENGER WAS INSIDE WHEN ALARM SOUNDED.', 'CALA2026010512660', '01/02/2026', 'CALA', '31591');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('STRONG FUEL ODOR AFT CABIN.  PERFORMED FIM TASK 21-00 TASK 830, SMOKE OR FUMES IN CABIN.  NO FUMES OR SMOKE FOUND IN CABIN, OK FOR SERVICE.  PERFORMED FIM TASK 21-00 TASK 830 SMOKE OR FUMES IN CABIN.  NO FUMES OR SMOKE FOUND IN CABIN, OK FOR SERVICE.', 'CALA2026010512661', '01/02/2026', 'CALA', '64610');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('LEFT ELEVATOR OTBD ACTUATOR LOCKING LUG WORN.  EVALUATED DAMAGE ON LOCKING LUG LT ELEVATOR OTBD ACTUATOR FOUN D TO BE OUT OF LIMITS IAW SRM 55-26-47-300-001. FABRICATED REPAIR ANGLE IAW SRM 51-27-11-911-001, INSTALLED IAW  SRM 55-26-47-300-001.', 'CALA2026010512662', '01/02/2026', 'CALA', '2435');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('LEFT ELEVATOR, INBD ACTUATOR LOCKING LUG WORN.  EVALUATED DAMAGE ON LOCKING LUG LT ELEVATOR INB ACTUATOR FOUND TO BE OUT OF LIMITS IAW SRM 55-26-47-300-001. FABRICATED A REPAIR ANGLE IAW SRM 51-27-11-911-001. INSTALLED IAW SRM 55-26-47-300-001.', 'CALA2026010512663', '01/02/2026', 'CALA', '2435');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('PLASTIC GUARD FOR EMERGENCY EXIT LIGHT BROKEN IN AFT CABIN.  GUARD INSTALLED PER AMM 03-00-00-800-834 AND IPC 31-15-21-01. OK FOR SERVICE.', 'CALA2026010512665', '01/03/2026', 'CALA', '68823');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('ROW 25ABC EMERGENCY LIGHTING SHROUND UNDER SEAT BROKEN.  REMOVED AND REPLACED ROW 25ABC EMERGENCY LIGHT HOUSING IAW AMM 33-51-11.', 'CALA2026010512666', '01/03/2026', 'CALA', '30120');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('R2 SLIDE COVER HAS COMPOSITE WORN THROUGH.   REMOVED AND INSTALLED NEW 2R SLIDE COVER REF AMM 25-62-00', 'CALA2026010512667', '01/01/2026', 'CALA', '12061');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('LEVEL-2 CHRONIC DOOR L4 ARMING ISSUES. DUE REPEATED FAULTS OF D OOR L4 HARD TO ARM WITH REPEAT FINDINGS OF GIRT MATERIAL IMPENDI NG WITH ARMING FUNCTION. ALONG WITH REPEATED FINDINGS OF DAMAGE TO BUSTLE ASSY. THESE FAULTS STARTED AFTER THIS SLIDE WAS RECENT LY INSTALLED.  REMOVED AND REPLACED L4 DOOR SLIDE REF AMM 25-66-01 AND TASK CARD 19-2567-9-0001.', 'CALA2026010512668', '01/01/2026', 'CALA', '30354');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FA REPORTED DOOR 4L DOOR SLIDE LOOK ABNORMAL AFTER CLOSED BY CAT ERNG INSERTS FOR BRACKET PULLED OUT OF SLIDE COVER. REMOVED AND REPLACED DOOR 4L SLIDE COVER AS PER 25-66-01/401. OPS CHKS GOOD. DOOR OPERATES AND ARMS NORMALLY.   FOUND INSERTS AND BRACKETS PULLED OUT OF SLIDE COVER ON BOTTOM SHROUD.', 'CALA2026010512669', '01/01/2026', 'CALA', '27562');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('EMERGENCY EXIT HATCH AT ROW 21A FAILED OPS CHECK IAW AMM 21-45-00-700-801.  ACCOMPLISHED OPS CK OF EMERGENCY EXIT HATCH REF AMM 21-45-00-700-801. OPS CK FAILED.  OVERWING EXIT DOOR HEATER INOP, REF MEL 2141B, AMM IS IF OVERWING EXIT DOOR HEATER OPS CHECK.   EMERGENCY EXIT DOOR OPERATES NORMALLY AT 21A. EMERGENCY EXIT HATCH AT ROW 21A SECURE, EMERGENCY EXIT HATCH HEATER OPERATIONAL CHECK PER AMM 21-45-00-700-801 FAILED. DEFERAL PER MEL2141B ACCOMPLISHED REF NEW LP 7469137 TO CLARIFY WHAT''S ACTUALLY ON MEL SEE NEW LOGPAGE FOR MEL 2141B STILL APPLIED,', 'CALA2026010512670', '01/01/2026', 'CALA', '32835');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('UPON ARRIVAL,  FOUND THE RIGHT WING THERMAL ANTI-ICING DUCT SEAL DOOR ASSEMBLY MISSING.', 'CALA2026010412640', '01/04/2026', 'CALA', '29237');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('LAVATORY SERVICE DOOR MISSING UPON ARRIVAL TO AUS.   REPLACED THE LAVATORY SERVICE DOOR PANEL IAW AMM 52-49-07.', 'CALA2026010412650', '01/01/2026', 'CALA', '28946');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('EMERGENCY LIGHTS - OPS TEST WITH THE TEST SWITCH PROCEDURE,  FLIGHT COMPARTMENT EMERGENCY DOME LIGHT INOPERATIVE.   REPLACED THE LAMP IAW AMM 33-51-09-033-001. CHKD OK.', 'CALA2026010512651', '01/02/2026', 'CALA', '32818');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('DUE TO THE AMOUNT OF STANDING WATER AND ICE, INSPECTION OF THE FORWARD BILGE ARE IS NEEDED PER TRM ECRA 2011-01000. PARTICULARY BETWEEN BS 600 & 900. WITH WATER LEAK ORIGINATING BEHIND RT CARGO WALL LINER AT BS 800. SUPPLIED HOT CONDITIONED AIR WITH APU TO THE CABIN AND FORWARD CARGO IAW AMM 12-33-03 TO HELP THAW ICE BUILDUP AID IN THE PROCESS OF CLEAN UP. SPILL CLEANED AND AREA INSPECTED . ALL DEFECTIVE SOUND PROOFING MATERIAL REPLACED AS REQUIRED. FOLLOW UP INSPECTION WILL BE DONE BEFORE 36 MONTHS.. INSPECTION WAS DONE IN REFERENCE WITH ECRA 2011-0100.', 'CALA2026010512652', '01/02/2026', 'CALA', '26928');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AFT OVERHEAD EXIT SIGN IN GALLY AS IT LOWER RIGHT HAND LIGHT INOPERATIVE.   REPLACED THE LAMP, NO HELP, CHECKED FUSES IN BATTERY TRAY ALL IN GOOD CONDITION, ALL WIRING FROM HOUSING IN GOOD CONDITION. REQUEST LIGHT ASSY. R & R THE LAMP ASSY IAW AMM 33-51-01, OPS CHECKED SAT.', 'CALA2026010512653', '01/02/2026', 'CALA', '28785');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('EMERGENCY LIGHTS - OPERATIONAL CHECK EMERGENCY LIGHTS OPERATIONAL CHECK - 12A, 2A EPL LIGHT INOP CORRECTION SEAT 12C AND 2C REPLACED 2B EMERGENCY LIGHT REF AMM 33-51-11. CHECK GOOD.  SEAT 12C RELAMPED EMERGENCY LIGHT, NO HELP. POSSIBLE WIRE HARNESS INOP REQUST TO DEFER MEL 3319E FOR SEAT 12C. LIGHTS WITHIN TWO SEAT ROWS OPERATE NORMAL. TOMC APPROVED COMPLIED WITH MEL FOUND E.P.L LOCKING CONNECTOR AT SEAT 12B NOT FULLY ENGAGED. RESECURED CONNECTOR. OPS CHECK 12C AISLE PATHWAY LIGHTING PER AMM 33-51-11. OPS CHECK NORMAL. PLACARD REMOVED. MEL CLEARED. OKAY FOR SERVICE. UPDATED FOR SDR INFO.', 'CALA2026010512654', '01/02/2026', 'CALA', '34005');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('WHILE INSPECTING EXTERNAL FUSELAGE SKIN DAMAGE FROM STA 344 TO STA 360, FOUND STRINGER 20R BENT FROM STA 344 TO STA 360.  REPAIRED STRINGER 20R FROM STA 344 TO STA 360 AS PER SRM 53-00-03-2R-1 TYPE 1 STRINGER, WITH THE DEVIATIONS PROVED IN EC/RA 5310-08761 AND AAR-WI MO.: 2024209-3-14465.   INSPECTION C/W WHILE INSPECTING EXTERNAL FUSELAGE SKIN DAMAGE FROM BS 344 TO 360, FOUND STRINGER 20R BENT FROM STA 344 TO STA 360.  REPAIRED STRINGER 20R FROM STA 344 TO STA 360 AS PER SRM 53-00-03-2R-1 TYPE 1 STRINGER, WITH THE DEVIATIONS PROVED IN EC/RA 5310-08761 AND AAR-WI MO.: 2024209-3-14465.', 'CALA2026010512655', '01/02/2026', 'CALA', '28947');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('EXPIRED DUE DATE HYDROSTATIC TEST OXYGEN BOTTLE IN FWD CLOSET RH AT PASSENGER CABIN.  REPLACED OXYGEN BOTTLE IN FWD CLOSET RH AT PASSENGER CABIN AS PER DWG DELTA AIR LINES 25-5429 REV: E ISSUE DATE: 21-JAN-15 SHEET 9 OF 24 ITEM 31 JOB COMPLETE. (LP: 1385818)', 'DALA2026010500050', '01/04/2026', 'DALA', '996');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('ATO, AT 85KTS DUE TO AN F/O AIRSPEED INDICATION ERROR.  REPLACED NR 2 PITOT PROBE AIR DATA MODULE. (LP: 8060718)', 'DALA2026010500053', '01/04/2026', 'DALA', '367');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('DUE TO NUMBER FOUR TIRE PRESSURE LOW ECAM MESSAGE.   REPLACED TIRES 3 AND 4. (LP 8125096, 1384312)', 'DALA2026010500056', '01/04/2026', 'DALA', '0267');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('SMOKE - CREW REPORTED BLACK SMOKE IN THE COCKPIT AND CABIN DURING LANDING ROLL OUT AND DECLARED AN EMERGENCY. AARF COULD NOT SEE ANY SMOKE. EVENT WAS POSSIBLY CAUSED BY RUNWAY TREATMENT CONTAMINATION.  NO TROUBLE FOUND. PERFORMED NO-GO ECS DECONTAMINATION. (LP 8035104)', 'DALA2026010500054', '01/03/2026', 'DALA', '8370');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FUME - DECLARED EMERGENCY DUE TO A STRONG ODOR IN THE COCKPIT.   POSSIBLE SOURCE OF SMELL WAS DE-ICING FLUID IN THE APU INLET, BUT THE SMELL COULD NOT BE DUPLICATED. PERFORMED LEVEL A DECONTAMINATION. (LP 8068890, 1382926)', 'DALA2026010500055', '01/03/2026', 'DALA', '10140');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FUME - DECLARED EMERGENCY DUE TO A DIRTY SOCK SMELL IN THE CABIN.   COULD NOT DUPLICATE. NO SOURCE OF SMELL WAS FOUND. PERFORMED LEVEL A DECONTAMINATION. (LP 8498654)', 'DALA2026010500057', '01/03/2026', 'DALA', '11279');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('SHIM MIGRATION INSIDE NR 1 PYLON SEEN THROUGH ACCESS PANEL 434AL AT LOWER INTERNAL BULKHEAD TO ENGINE MOUNT SURFACES BELOW BARREL NUTS AT I/B AND O/B SIDES.   FABRICATED AND INSTALLED NEW SHIMS AT 191.861 BULKHEAD LOWER SURFACE IAW DWG 311N3160-6,  SRM 51-40-02, SRM 51 -40-04, & ERA 630819-14 REV WO O PRI REV 1. (1381779)', 'DALA2026010500058', '01/02/2026', 'DALA', '33391');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FLC WEB CORRODED IN X2 SPOTS BS 620 - 640 JUST OTBD OF S27L.  BLENDED CORROSION ON FLC WEB BS 620, STR 27L. NOMINAL THICKNESS .036 REMOVED .006 OF MATERIAL REMAINING THICKNESS .030. REMOVED CORROSION IAW 53-00-04-1A-1 DETAIL II.  R & R WEB IAW SRM 51-40-02 PARAGRAP 4 AND DWG 143N5359. (1381786)', 'DALA2026010500059', '01/02/2026', 'DALA', '33391');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('UT MEASUREMENT THICKNESS WAS ACCOMPLISHED ON UPPER AND LOWER FLANGE OF BEAM BS 1640 FROM LBL 33 TO LBL 56 THEREFORE IT IS OUT LIMITS.     BEAM STA 1640 FROM LBL 33 TO LBL 56 WAS REPAIRED PER SRM 53-00-51-2R REPAIR 11. (1385192)', 'DALA2026010500060', '01/04/2026', 'DALA', '30839');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('UT MEASUREMENT THICKNESS WAS ACCOMPLISHED ON PREVIOUS REPAIR UPPER AND LOWER FLANGE OF BEAM STA 1640 FROM LBL 33 TO RBL 10 AT W4 THEREFORE IT IS OUT LIMITS.  BEAM STA 1640 FROM LBL 33 TO RBL 10 AT W4 WAS REPAIRED PER B757-200 SRM 53-00-51-2R PROCEDURE 10. REPAIR 10. (1385545)', 'DALA2026010500061', '01/04/2026', 'DALA', '30839');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FORWARD SIDE OF FRAME 61 TOOLING DAMAGE ON FRAME LOWER EDGE STRINGER 1.  REPAIRED PER ERA 631298-14 REV. ORIG. (1386448)', 'DALA2026010500076', '01/05/2026', 'DALA', '2021');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('TOOLING DAMAGE ON SHEAR TIE AT FRAME 63, STRINGER 3R.   REPLACED SHEAR TIE PER A330 SRM 53-11. (1385221)', 'DALA2026010500077', '01/04/2026', 'DALA', '0784');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('LOWER FUSELAGE EXTERNAL SKIN FOUND SEVERAL GOUGE MARKS AT BETWEEN FR54-55, STGR 45L-49L.   REPAIRED PER SRM 53-41-11-205-002. (1386230)', 'DALA2026010500078', '01/05/2026', 'DALA', '0857');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('DOOR 1L, 1R, 2L, 2R, 3R, 4L, & 4R ASSIST BOTTLES LOW.   SERVICED DOOR BOTTLES PER A330 AMM 52-15. (8215585)', 'DALA2026010500079', '01/04/2026', 'DALA', '2014');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('31AB EPLS LIGHT INOP.   REPAIRED BROKEN CONNECTOR PER A330 ESPM 20-44. OPS CHECKS GOOD. (8023704)', 'DALA2026010500080', '01/04/2026', 'DALA', '2064');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('EMERGENCY LIGHTS AT SEATS 51J, 52A,52J, 53J, 56J, 57J AND ABOVE COMMON AREA SMOKE DETECTOR IN THE LDMCR NOT WORKING.   REPAIRED WIRING AND REPLACED BATTERY PER A330 AMM 33-51. OK FOR SERVICE. (1383978)', 'DALA2026010500081', '01/03/2026', 'DALA', '2000');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AFT SIDE OF FRAME 60 TOOLING DAMAGE ON FRAME @P''2.   REPAIRED PER ERA 631298-14 REV. ORIG. (1386444)', 'DALA2026010500082', '01/05/2026', 'DALA', '2021');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FORWARD SIDE OF FRAME 61 TOOLING DAMAGE ON FRAME LOWER EDGE @P''1.   REPAIRED PER ERA 631298-14 REV. ORIG. (1386446)', 'DALA2026010500083', '01/05/2026', 'DALA', '2021');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AFT SIDE OF FRAME 60 TOOLING DAMAGE ON DOUBLER NEXT TO OPEN HOLE @P''4.   REPAIRED PER ERA 631298-14 REV. ORIG. (1386452)', 'DALA2026010500084', '01/05/2026', 'DALA', '2021');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('R2 DOOR ASSIST PRESSURE LOW.   SERVICED DOOR ASSIST BOTTLE PER A330 AMM 52-15. (8148794)', 'DALA2026010500085', '01/05/2026', 'DALA', '2000');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('DOOR R AFT CABIN ECAM MESSAGE OCCURRED IN FLIGHT, PRESSURIZATION IS NORMAL.   REPLACED PROX SENSORS PER A330 AMM 52-71. OK FOR SERVICE. (7380486)', 'DALA2026010500086', '01/03/2026', 'DALA', '0591');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('ATB,  PERFORMED AN AIR TURN BACK DUE TO A FUME OR ODOR CONSISTENT WITH A WET DIRTY SOCK SMELL.   MAINTENANCE COMPLIED WITH ALL NO-GO MSI STEPS AND REPLACED THE LEFT ENGINE BUFFERED AIR VALVE FOR PRECAUTIONARY.(8152312)', 'DALA2026010500068', '01/01/2026', 'DALA', '55043');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('ATB TO DTW DUE TO LEFT ENGINE COMPRESSOR STALL ON CLIMB OUT.   PERFORMED BORO INSP NO DAMAGED FOUND. REPLACED EEC, OPS CHECK NORMAL.  (8071484)', 'DALA2026010500069', '01/01/2026', 'DALA', '55045');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('REJECTED TAKEOFF AT 140 KNOTS DUE TO A LEFT ENGINE FIRE INDICATION.   FOUND LEFT ENGINE INNER CORE PANELS DAMAGED AND BLOWN OUT. ALSO NOTED DAMAGED FIRE DETECTOR SENSOR, NO EVIDENCE OF FIRE. DUE TO DAMAGE FOUND, ENGINE CHANGE REQUIRED.(7793260)', 'DALA2026010500070', '01/02/2026', 'DALA', '55142');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FOUND CORROSION ON RH OTBD SEAT TRACK.   REPAIRED SEAT TRACK PER B717 SRM 53-20-52. (1380043)', 'DALA2026010500071', '01/01/2026', 'DALA', '55027');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('DIVERTED TO PSM DUE TO A SLATS SYS 2 FAULT WITH A SLATS LOCKED MESSAGE ON APPROACH TO BOS. SLATS HAD JUST STARTED TO EXTEND.   NO TROUBLE FOUND. REPLACED SFCC 2 AS A PRECAUTION.', 'DALA2026010200003', '01/01/2026', 'DALA', '372');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('SEAT TRACK AT -YB1 BETWEEN FRAME 73 AND 74 IS CORRODED.   REPAIRED PER ERA 631283-14 REV. ORIGINAL. (1381334)', 'DALA2026010200032', '01/02/2026', 'DALA', '2000');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FLOOR SUPPORT AT -Y 1137.1 FRAME 74 HAS CORROSION ON THE FWD INBD CORNER.   REPAIRED PER ERA 631272-14 REV. ORIGINAL. (1381335)', 'DALA2026010200033', '01/02/2026', 'DALA', '2000');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('4L CHECK DOOR PRESSURE MESSAGE.   SERVICED DOOR ASSIST BOTTLE PER A330 AMM 52-15. (8571222)', 'DALA2026010200035', '01/02/2026', 'DALA', '1991');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AFTER ENGINE START, TRIM AIR WAS VERY HOT IN CKPT AND AFT DUCTS. 188+F IN CKPT, 184+F AFT. CYCLED TRIM AIR SWITCH AND FUNCTIONED NORMALLY. AT CRUISE, FA REPORTED SMELLING ELECTRICAL SMELL AT L1 DOOR. POSSIBLE SMELL AROUND 2L DOOR. ODOR MAY BE ASSOCIATED WITH THE TRIM AIR.   REPLACED TRIM AIR PRESS. REG. VALVE (V48) PER A220 AMP 21-61. (LP 8061456)', 'DALA2026010200036', '01/01/2026', 'DALA', '50055');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('OXYGEN PANEL MASK DEPLOYED / LOCATIONS:17A. OXYGEN MASK ABOVE ROW 17ABC FELL DURING RAKE OFF COMPARTMENT IS NOT SECURED AND IS BEING HELD BY TAPE. THE AREA IS GAPING OPEN AND MASK ARE NOT SECURE. C/A: REPACKED AND STOWED OXYGEN MASKS REF A320 AMM 35-21. A/C OK FOR SVC. (LP: 1383543)', 'DALA2026010400040', '01/03/2026', 'DALA', '360');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FUME EVENT AT GATE, APU ON WITH BLEED ON. SMELLED OF BURNING RUBBER IN FLIGHT DECK AND FRONT GALLEY. PAX ON BOARD. DURATION WAS LESS THAN 30 SEC BEFORE BLEED WAS TURNED OFF.', 'DALA2026010400041', '01/04/2026', 'DALA', '1641');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('COCKPIT SMELL LIKE URINE/LAVATORY WASTE.  REMOVED, INSPECTED, REINSTALLED FIRST CLASS LAV SHROUD IAW AMM 38-32. NO DEFECTS NOTED. REMOVED FIRST CLASS LAV SHROUD FOR ACCESS PER AMM 38-32. REMOVED AND REPLACED FIRST CLASS TOILET ASSY. PER AMM 38-31. LEAKS AND OPS CHK GOOD.   ACFT OK FOR SVC. REINSTALLED SHROUD IAW AMM 38-32. (LP: 8042942)', 'DALA2026010400042', '01/03/2026', 'DALA', '1543');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('ON CLIMB OUT GEAR RETRACTED A FEW SECONDS LATER ECAM MSG L/G NOT UPLOCKED WITH WIND NOISE ALSO ENG 2 REV FAULT AND CA ANTI ICE PITOT MSG COMPLETED ECAM ACTION TO RECYCLE GEAR STOWED ALL MSGS CLEARED.  PERFORMED OPERATIONAL TEST OF #2 THRUST REVERSER PER AMM 78 -31. TEST NORMAL. PERFORMED OPERATIONAL TEST OF PROBE ICE PROTECTION PER A 319 AMM 30-31. TEST NORMAL. (LP: 7747074)', 'DALA2026010400043', '01/03/2026', 'DALA', '1453');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('LAX-PDX CREW REPORTED, FWD LT OUTER TANK LOW TEMP AT 40 KNOTS.  FLIGHT CREW PLACARD INSTALLED IN LAX PER MEL 28-40-09E.  NO PREVIOUS FAULTS. TROUBLESHOT PER TSM 28-42-00-810-843A SYSTEM CHECKS GOOD, REMOVED PLACARD.) AT 40KTS DUE TO A LT OUTER FUEL TEMP LOW MESSAGE.  DEFERRED THE INDICATION SYSTEM PER MEL AND CON.TINUED. (LP: 1383254)', 'DALA2026010400044', '01/03/2026', 'DALA', '2002');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AFTER PARKING AT GATE 11 IN BDL FA REPORTS HAZY. SMOKE VISIBLE IN REAR OF CABIN. SMELL WAS REPORTED AS PLASTICY & CHEMICALLY. THIS OCCURED AFTER PARKING AT GATE 11. APU WAS STARTED MORE THAN 5 MINS BEFORE APU BLEED WAS USED. 5 MINUTES LATER NO INDICATIONS NOTED.   INSPECTED APU COMPARTMENT OF A/C. FOUND DE-ICING FLUID IN INLET OF APU AND AROUND APU BAY. WILL REQ WASH. PERF. DUCT BURNOUT WITH ENG 1 & 2 IAW AMM 36-10. FWD TO MEL 49-10-01A PER MCC ADVISE. ACFT OK FOR SVC. M PROC C/W. MCO & PLAC APPLIED. RAN APU CONTINUOUSLY FO 2+ HOURS. NOTICED SMELL BUT NO SMOKE. NO SMELL WHEN RUNNING ENG W/OUT APU. (LP: 7918834)', 'DALA2026010400046', '01/03/2026', 'DALA', '2013');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('DIVERTED TO BWI DUE TO LT ENGINE IFSD. CREW NOTICED HIGH N2 VIBES, DUAL LOOP FAILURE, AND LOW OIL INDICATION. SHUTDOWN ENGINE AND DECLARED EMERGENCY.   FOUND METAL IN THE TAIL. REPLACED NR 1 ENGINE. (LP 8103349, 8103348)', 'DALA2026010300038', '01/02/2026', 'DALA', '11434');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('DURING L1 INNER HANDLE DOOR OPERATION, SLIDE ARM / DISARM HANDLE MOVES.   ADJUSTEMT OF GIRTBAR SLIDER ON DOOR L1 WAS PERFORMED PER AMM 52-11-25. (1380653)', 'DALA2026010200012', '01/01/2026', 'DALA', '30318');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('EMERGENCY PATHWAY WHITE LIGHTS AT SEATS FED 38-42 INOP.   R & R BATTERY PACK M735 IAW AMM 33-51 OP GOOD. (6808187)', 'DALA2026010200013', '01/01/2026', 'DALA', '27586');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('CREW PERFORMED GO AROUND AND ALTERNATE GEAR EXTEND DUE TO RIGHT GEAR NOT SHOWING DOWN AND LOCKED.   R & R RT UPLOCK, MAIN GEAR DOOR ACTUATOR, AND DOWN LOCK SEQUENCE VALVE.', 'DALA2026010200015', '01/01/2026', 'DALA', '32994');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('CORROSION WAS FOUND BY R4 LAV SEAT TRACK SECTION -YC1.   REPLACED SEAT TRACK PER A330 SRM 51-42-11. (1380149)', 'DALA2026010200018', '01/01/2026', 'DALA', '2000');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('SEAT TRACK SECTION (W/O LUGS) HAS CORROSION AT -YA FRAME 73.   REPLACED PER SRM 51-72-11-911-001. (1380156)', 'DALA2026010200019', '01/01/2026', 'DALA', '2000');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('SEAT TRACK AT -YB BETWEEN FRAME 73 AND 74 IS CORRODED.   REPLACED PER A330 SRM 51-72-11-911-001. (1380157)', 'DALA2026010200020', '01/01/2026', 'DALA', '2000');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('INSPECTION OF 4L DOOR FLOOR, FOUND CORROSION ON SEAT TRACK YB.   REPLACED PER SRM 51-72-11-911-001. (1380176)', 'DALA2026010200021', '01/01/2026', 'DALA', '2000');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('L4 DOOR FLOOR, FOUND CORROSION ON SEAT TRACK YB1.   REPLACED PER SRM 51-72-11-911-001. (1380196)', 'DALA2026010200022', '01/01/2026', 'DALA', '2000');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('SEAT TRACK AT YC1 BETWEEN FRAME 73 AND 74 IS CORRODED.   REPLACED PER A330 SRM 51-72-11-911-001. (1380199)', 'DALA2026010200023', '01/01/2026', 'DALA', '2000');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('CORROSION WAS FOUND ON SEAT TRACK AT YB FROM FR 73 TO 72.   REPLACED PER A330 SRM 51-72-11-911-001. (1380202)', 'DALA2026010200024', '01/01/2026', 'DALA', '2000');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('DOOR DAMPER 1L PRESSURE GAUGE IN THE YELLOW BAND. SERVICED DOOR ASSIST BOTTLE PER AMM 52-15. (8122761)', 'DALA2026010200026', '01/01/2026', 'DALA', '1637');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FR 53.6 AT STRINGER 7R BRACKET ITEM #218. NOTED WITH TOOLING DAMAGE.   REPAIRED PER ERA 628335-14 REV. ORIG. (1380835)', 'DALA2026010200027', '01/01/2026', 'DALA', '0784');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FR 53.7 AT STRINGER 7R BRACKET ITEM #218 NOTED WITH TOOLING DAMAGE.   REPAIRED PER ERA 628335-14 REV. ORIGINAL. (1380877)', 'DALA2026010200028', '01/01/2026', 'DALA', '0784');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FR 53.3 AT STRINGER 7RH BRACKET ITEM #214 NOTED WITH TOOLING DAMAGE.   REPAIRED PER ERA 628335-14. (1380922)', 'DALA2026010200029', '01/01/2026', 'DALA', '0784');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('CORROSION FOUND UNDER 4L DOOR THRESHOLD PANEL.   REPAIRED PER ERA 631276-14 REV. ORIGINAL. (1381332)', 'DALA2026010200031', '01/02/2026', 'DALA', '2000');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('WHILE PERFORMING AMDS WORKCARD 3350-7413, FOUND EMERGENCY LIGHTS AT ROW 18 INOP. REMOVED AND REPLACED EMERGENCY LIGHT BATTERY PACK M1695 PER B737 AMM 33-51. OPS CHECK GOOD.', 'DALA2026010200009', '01/02/2026', 'DALA', '30493');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('RETURNED TO ATL DUE TO FUEL ODOR IN CABIN AND FLIGHT DECK.   PERFORMED BOROSCOPE OF LT AND RT ENGINES, INSPECTED APU DUCTS FOR OIL, COMPLETED ENGINE RUNS AND SMOKE/FUME INSPECTIONS AND REPLACED CABIN RECIRCULATION FILTERS. NO DISCREPANCIES NOTED AND NO ODORS PRESENT, OPS CHECK GOOD.', 'DALA2026010200008', '01/01/2026', 'DALA', '31995');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('CRACK ON WING SIDE OF RH STRUT. AIRFRAME TOTAL TIME IS 10298.9.  CRACK WAS FOUND DURING ROUTINE 100/HR INSPECTION.  AIRPLANE DOES PIPELINE PATROL.', '2026FA0000001', '01/06/2026', '', '18281023');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('ATB DUE TO ENGINE 2 GREEN HYDRAULIC PUMP FAILURE.   REPLACED NUMBER 2 GREEN EDP AND FILTERS. (LP 8122410)', 'DALA2026010200011', '01/01/2026', 'DALA', '0182');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('L2 DOOR SURVIVAL KIT ATTACH LANYARD INSTALLED ON WRONG END OF GIRT BAR UNDER SLIDE COVER.   REMOVED SLIDE FROM L2 DOOR AND ROUTED SURVIVAL LANYARD TO FWD GRIT BAR FITTING. INSTALLED L2 DOOR SLIDE IAW A321AMM 25-62. SYSTEM TEST GOOD. (LP 7617133)', 'DALA2026010500072', '01/04/2026', 'DALA', '12769');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('R2 DOOR SURVIVAL KIT ATTACH LANYARD INSTALLED ON WRONG END OF GIRT BAR UNDER SLIDE COVER.   REMOVED SLIDE FROM R2 DOOR AND ROUTED SURVIVAL LANYARD TO FWD GRIT BAR FITTING. INSTALLED R2 DOOR SLIDE IAW A321AMM 25-62. SYSTEM TEST GOOD. (LP 7617134)', 'DALA2026010500073', '01/04/2026', 'DALA', '12769');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('(LOG 7969968) FOUND AISLE OVERHEAD EMERGENCY EXIT LIGHT SIGN AT SEATS 18-21 INOP DURING SVC CHECK. REMOVED AND REPLACED THE EMERGENCY POWER SUPPLY ASSY M1695 IAW B737 AMM 33-51-06. OPS CHECK GOOD.', 'DALA2026010500075', '01/04/2026', 'DALA', '31923');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('(LOG 7994335) 30D EMERGENCY PATH LIGHT INOP. REPLACED EMERGENCY PATH LIGHT AT SEAT 30D LIGHT OPS CHECK GOOD. OK SVC. REF B737 AMM 33-51.', 'DALA2026010500074', '01/03/2026', 'DALA', '29632');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('CLIMBING OUT FLIGHT LEVEL 230 IN MCT STILL. IN ICING CONDITIONS ALL ANTI-ICE ON.   AT APPROXIMATELY THREE MINUTES THE A/I ENGINE COLD L ILLUMINATED, AND DID NOT EXTINGUISH.  WE INITIATED THE QRH AND ACCOMPLISH IT. THE LIGHT REMAIN ILLUMINATED THEN EXTINGUISH WITH THE L ENG BLD AIR HP SELECTED. WE EXIT ICING CONDITIONS AND PROCEED TO DESTINATION. NEXT FLIGHT WAS TO KLAS AND IT WAS IFR WITH RAIN. CORRECTIVE ACTION: REMOVED AND REPLACED #1 ENGINE INLET COWL ANT- ICE PRESSURE REGULATING SHUTOFF VALVE WITH CUSTOMER SUPPLIED UNIT IN ACCORDANCE WITH CESSNA 6B0A AMM 30-20-05. OPS AND LEAK CHECKS GOOD. INSTALLED VALVE INSPECTED BY C&L AVIATION SERVICES LLC, CERT# J2SR196J, WO# X1124, 24/DEC/2025', 'DXTA2026010506400', '01/01/2026', 'DXTA', '680A0135');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('DURING DESCENT AT APPROXIMATELY FL 250 AND 280 KIAS A LOUD BUZZ/HUMM BEGAN.   IT CONTINUED THROUGH DESCENT OFF AND ON UNTIL AIRSPEED WAS REDUCED BELOW 200 KIAS.   STANDING IN THE MID CABIN THE VIBRATION COULD BE FELT ON THE FLOOR AND CABIN TABLES.  REMOVED AND REPLACED LH INBD FLAP SHROUD 532AT IAW MM 57-54-00-000-801. PANEL STILL NEEDS SEALED AND PAINTED. P.O.O. OLD/NEW PN: 505-11873-417. SEALED PANEL IAW EMB300 MM 57-54-00-000-801. SEALANT CURE CHECKS GOOD. MCC HAS ELECTED TO CFI THE PAINT.', 'DXTA2026010506410', '01/02/2026', 'DXTA', '50500257');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('SIX HOURS INTO THE FLIGHT R ENG OIL FILTER CAS MESSAGE DISPLAYED FOLLOWED R ENG OIL LOW PRESS CAS MESSAGE. OIL PRESSURE WAS 40 PSI LESS THAN THE LEFT ENGINE. FAULT CODES: 7321218ENGRA AND 7321218ENGRB.  AFT TRIM AIR VALVE REPLACEMENT PERFORMED IAW AMP BD700-A-J21-60-13-00AAA-520/720A-A REV 43. TRIM AIR VALVE OPERATIONAL TEST PERFORMED IAW AMP BD700-A-J21-60-13-00AAA-320A-A REV 43 AND FOUND / SATISFACTORY.', 'DXTA2026010606416', '01/03/2026', 'DXTA', '70160');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AT FL180 STANDBY ALTIMETER READS 90 FEET ABOVE TOLERANCE CORRECTIVE ACTION: PERFORMED A GVI OF STANDBY PITOT TUBE, NO DAMAGE OR OBSTRUCTIONS NOTED, PER TASK 34-11-02-210-801A. PERFORMED TASK 34-11-02-100-801A PITOT-STATIC PROBE -DRAIN HOLE CLEANING. GAINED ACCESS AND BLEW NITROGEN THRU PITOT AND STATIC LINES BACK TO PROBE, NO DEBRIS COLLECTED. PERFORMED IESI FUNCTIONAL CHECK IN REF TO TASK 34-11-00-720-801A ALL ALTITUDES WITHIN TOLERANCE LEVELS OF TABLE 501.', 'DXTA2026010606414', '01/02/2026', 'DXTA', '50500486');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('CABIN NOT PRESSURIZING. ON TAKEOFF, WHEN TAKEOFF POWER WAS APPLIED, CREW NOTICED A DEMONSTRATABLE BUMP IN PRESSURIZATION.  IN THE CLIMB, CREW NOTICED CABIN PRESSURIZATION WAS CLIMBING OFF SCHEDULE. CABIN ALTITUDE CLIMBED AS AIRCRAFT DID. CREW STOPPED CABIN ALTITUDE FROM CLIMBING ABOVE 10,000 FEET. MASKS NEVER DEPLOYED. EMERGENCY WAS NOT DECLARED. WE DID NOT LAND OVERWEIGHT. CORRECTIVE ACTION: FOUND DUCTING IN TAIL CONE AREA LOOSE. SECURED PER CITATION 560XL AMM 21-21-00, / LEAK CHECK AND FUNCTIONAL CHECK GOOD.', 'DXTA2026010506405', '01/02/2026', 'DXTA', '5605654');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('MAIN CABIN DOOR DESCENDS TOO RAPIDLY AND REQUIRES MORE FORCE THAN NORMAL TO CLOSE.  ARRIVED AT AC. CONFIRMED DISCREPANCY. DOOR OPENS VERY FAST. TECHS PREPPED AC FOR MX. TECHS TIGHTENED UP INTERIA REEL TO SLOW DOWN DOOR DECENT. AFTER NUMEROUS ADJUSTMENTS, AC DOOR OPENS AND CLOSED AS ADVERTISED. DISCREPANCY NO LONGER STANDS. CLOSED UP ACCESS. WORK DONE IAW AMM 52-10-03.', 'DXTA2026010506401', '01/01/2026', 'DXTA', '5605650');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('MAIN CABIN DOOR IS STUCK HALFWAY DOWN/UP AND IS EXTREMELY HARD TO OPEN/CLOSE AFTER THE AIRCRAFT GOT PULLED FROM THE HANGAR. BANGING NOISES CAN BE HEARD WHEN TRYING TO CLOSE DOOR. DOOR BANGING GOT WORSE AFTER THE VIDEO WAS TAKEN. CORRECTIVE ACTION: ARRIVED AT ALRCRAFT AND UNLOCKED DOOR HANDLE AND OPENED DOOR, NO DEFECTS NOTED. PERFORMED GENERAL VISUAL INSPECTION OF MAIN CABIN DOOR, NO DEFECTS NOTED. CLEANED DEBRIS FROM TELESCOPIC ROD AND PERFORMED SEVERAL CYDLES, OPENING AND DOSING THE MAIN CABIN DOOR, NO DEFECTS NOTED. IAW PHENOM 300 AMM PART II TASK 52-12-25-820-801-A', 'DXTA2026010506397', '01/01/2026', 'DXTA', '50500484');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('L ENG A/ICE FAIL ON CYAN EICAS ILLUMINATED DURING DEPARTURE. QRH PROCEDURE ACCOMPLISHED. NO AMBER T2 INDICATION. A/ICE SYNOPTIC L ENG A/ICE VALVE STUCK IN THE ON POSITION. REPEAT WRITE UP. CORRECTIVE ACTION: REMOVED SUSPECTED FAULTY THERMAL ANTI ICE VALVE AND REPLACED WITH NEW CUSTOMER SUPPLIED THERMAL ANTI ICE VALVE IN REF TO CL-350 AMM 30-21-01. OPS CHECKS GOOD WITH NO DEFECTS NOTED. THERMAL ANTI ICE VALVE PN ON/OFF - WBG3020G103-003 SN OFF - 0425 SN ON - 1942. TORQUE WRENCH USED TL- 105318, CAL DUE -5/19/26', 'DXTA2026010506394', '01/01/2026', 'DXTA', '20634');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FLIGHT CREW COMPLIED WITH MAINTENANCE PROCEDURE IN MEL.  AIRCRAFT DID NOT PRESSURIZE IN AUTO. CORRECTIVE ACTION: REMOVED OUTFLOW VALVE CONTROLLER P/N: 65000062-9 S/N: 65000062-00472 AND INSTALLED CUSTOMER SUPPLIED "REPAIRED" OUTFLOW VALVE CONTROLLER P/N: 65000062-9 S/N: 65000062-00371. OPERATIONAL CHECKS ARE SATISFACTORY AT THIS TIME. ALL WORK DONE IAW CE680A AMM 21-30-00 AND 21-30-15.', 'DXTA2026010506407', '01/02/2026', 'DXTA', '680A0333');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('DURING PREFLIGHT LIGHT CHECK, THE CENTER FLOOR EMERGENCY LIGHT WAS FOUND TO BE NOT LIT UP.  REPLACED CENTER FLOOR EMERGENCY LIGHT DUE TO LIGHT BEING INOP. REPLACED WITH NEW CUSTOMER PROVIDED EMERGENCY FLOOR LIGHT . WORK DONE IN REF TO AMM 33-52-11. OPS CHECK GOOD.', 'DXTA2026010506418', '01/03/2026', 'DXTA', '50500309');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('UPON GEAR RETRACTION POST TAKEOFF, THE NLG FAILED TO RETRACT IN A TIMELY FASHION. THE NLG WAS PHYSICALLY DOWN, AND WE RECEIVED AN ADC SSEC MISCOMPARE EICAS MSG. AFTER APPROX 10-12 SECONDS THE NLG THEN RETRACTED AND BOTH THE EICAS MSG EXTINGUISHED WITH THE GEAR INDICATION GOING TO UP & NORMAL LOCKED/DOOR CLOSED. BOTH L/R MLG FUNCTIONED NORMALLY UNAFFECTED.  UPON EXTENSION AT THE DESTINATION THE GEAR EXTENDED WITH A LOUD THUNK BUT THE FUNCTION WAS NORMAL SHOWING DOWN AND LOCKED GREEN.   FUNCTION WAS NORMIAL DOWN & LOCKED. R & R HYD RETURN CHK VALVE & INSTALLED SUPPLIED, NEW HYD RETURN CHK VALVE.  WORK DONE IAW AMM 32-30-25. PERFORMED LANDING GEAR OPS CHK MULTIPLE TIMES. OPS CHKD GOOD. WORK DONE IAW AMM 32-00-00.', 'DXTA2026010506399', '01/01/2026', 'DXTA', '680A0113');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('MED INTERIOR RED HANDLE DOES NOT EASILY GO TO THE FULL OPEN POSITION. IT MUST BE FORCED TO THE FULL OPEN POSITION AFTER THE DOOR IS DOWN OR ELSE THE 2 PINS CLOSEST TO THE HINGE WILL DRAG OR CATCH.', 'DXTA2026010206415', '01/02/2026', 'DXTA', '50500273');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('JUST AS WE GOT TO THE AIRPORT AND BEFORE WE GOT TO THE PLANE A EXECUJET VAN STRUCK THE LEFT WING OF N341QS AT 8:56. THE DAMAGE TO THE WING SEEMS MINIMAL BUT THE VAN HAS A BIG DENT. CORRECTIVE ACTION: GAINED ACCESS TO THE AIRCRAFT AND INSPECTED THE DAMAGED AREA AND NOTED DAMAGE IS SUPERFICIAL. ALSO NOTED THAT THE DAMAGE BELOW THE STROBE LIGHT WAS PAINT REMAININGS FROM THE VEHICLE THAT STRUCK THE AIRCRAFT, AND WE WERE ABLE TO REMOVE THAT PAINT. THE STROBE LIGHT NOR THE NAV LIGHT LENSES HAS ANY DAMAGE. FINDINGS SENT TO MCC FOR EVALUATION AND AQHD RECOMENDED A TEMPORARY REPAIR AS PER RFTS-115973 REV.0.', 'DXTA2026010506406', '01/02/2026', 'DXTA', '6800225');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('OPERATIONAL TEST FND DOOR NO.4 R/H M33409 BATTERY PACK INOP.  POWER SUPPLY REPLACED AND TESTED NORMAL IAW AMM 33-51-06-960-803 REV.105', 'CALA2026010612701', '01/05/2026', 'CALA', '29480');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('REPLACE AFT CARGO DOOR EXTERNAL SKIN.  REMOVED AND REPLACED AFT CARGO DOOR EXTERNAL SKIN PER SRM 51-40-02-0G-0 AND DWG#143A6110.', 'CALA2026010612702', '01/05/2026', 'CALA', '31600');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('REPLACE FWD CARGO DOOR EXTERNAL SKIN,  REMOVED AND REPLACED FWD CARGO DOOR EXTERNAL SKIN PER SRM 51-40-02-0G-0 AND DWG#143A6110.', 'CALA2026010612703', '01/05/2026', 'CALA', '31600');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('VERIFIED MISSING 2EA FLOOR PROXIMITY LIGHT ON AISLE OF THE SEAT 11D. INSTALLED 2EA NEW FLOOR PROXIMITY LIGHT AT POSITION 11D. GOOD FOR FLIGHT. REF.:AMM 33-51-06.', 'CALA2026010612704', '01/05/2026', 'CALA', '60140');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FOUND DAMAGE TO AFT EDGE PROTECTOR. REF ECRA 5308-01193. PERFORMED INTERIM REPAIR PER STEP 1. NO FURTHER DEFECTS NOTED AT THIS TIME.', 'CALA2026010612705', '01/03/2026', 'CALA', '40939');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FUELER REPORTED THAT THE FUEL CAP IS MISSING. NO LEAKS NOTED FROM COUPLING. REPLACED FUEL CAP. OK FOR SVC.', 'CALA2026010612706', '01/03/2026', 'CALA', '1163');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AT LOW SPEED ON TO HYD C2 EICAS. ABORTED TAKE OFF AT 60 KTS. NO RTO BRAKING FOUND R1 ATRUC CONTACTOR TRIPPED. CONTACTOR SET TO LOCK AND THEN AUTO AS PER FIM 24-20-F2-N0A-421A. AFTER RESET, CMCF SHOWED NOT ACTIVE. STATUS CLEARED CAPT REPORTS NO BRAKE MESSAGES HIGHEST BRAKE WAS 2.6. IAW AMM 5-51-14-01A-280A BRAKE TEMPS STAYED IN NORMAL RANGE. HIGH ENERGY STOP INSPECTION NOT REQUIRED.', 'CALA2026010612707', '01/02/2026', 'CALA', '37814');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('ANTI ICE ENG R EICAS DISPLAYED WITH EAI PRSOV R STATUS ACCOMPLISHED FIM TASK DMC-B787-A-30-20-F1-05A-421A-A  THRU STEP 1B(2)(D)3. FOUND ENGINE ANTI ICE VALVE FILTER COLLAPSED.  SEE PIC. REMOVED AND REPLACED FILTER REF AMM 30-21-08. FOUND AIR SUPPLY LINE AT ANTI ICE CONTROLLER LOOSE, RESECURED LINE REF AMM ADD EMP:U244608 30-21-08. REQUIRES GROUND TEST : 30 ENGINE ICE PROTECTION SYSTEM, SYSTEM TEST (ENGINES RUNNING). AFTER CMCF GROUND TEST 30 ENG ICE PROTECTION, SYSTEM TEST, RIGHT ENG ANTI ICE (ENG RUNNING), TEST FAILED WITH MAINT MESSAGE 30-10022 LATCHED. REF AMM DMC-B787-A-30-21-00-20E-300B-A. REMOVED AND REPLACED RH ENGINE ANTI-ICE PRSOV AND OPS CHECK GOOF REF AMM 30-21-08.', 'CALA2026010612708', '01/04/2026', 'CALA', '37812');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('INBOUND CREW REPORTING OILY/WET SOCK SMELL ON DESCENT TO SAN, APU NOT RUNNING AT TIME OF EVENT.  RAN APU FOR SEVERAL MINUTES AT SEVERAL TEMP LEVELS. NO SMELL NOTED IN COCKPIT. FOUND OIL DEBRIS IN ENGINE NR2 NOSE SPINNER CONE. REMOVED SPINNER CONE COVER IAW AMM 72-11-01-000-801-A. SECTION A. (2) REPLACED FAN SHAFT COVER PACKING IAW AMM REF 72-15-00. AWAITING IDLE POWER TEST.  #2 ENG FAN SHAFT COVER PACKING. COMPLETED LEVEL A DECONTAMINATION OF THE ECS REF AMM TASK 21-00-00-615-802- A, NO OIL ODOR OBSERVED DURING ENTIRE ENG RUN, #2 ENG, BLEED ON, PACKS ON- HOT-COLD, MID.', 'CALA2026010612689', '01/04/2026', 'CALA', '11775');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('DIRTY SOCK SMELL FL290 EPR 1.19  N1 74 PERCENT N2 83 PERCENT PERFORMED INSPECTION FOR ODOR EVENT REF AMM 05-50-00-810-831-A. TYPE 10 MISC. DETERMEMDED TO BE MOST LICKLEY, CHECKED PACK INLETS AND E & E COMPARTMENTS NO EVIDANCE OF ANY DEFECTS AT THIS TIME. SCENT WAS REPORTED NOT STRONG AND DISAPATED IN A FEW MIN. NO HISTORY PRESENT. A/C OK FOR SERVICE AT THIS TIME.', 'CALA2026010612690', '01/05/2026', 'CALA', '1420');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('LAV E EMERGENCY LIGHT STUCK ON UPON ARRIVAL TO AC FA REPORTS LAV E CALL LIGHT COULD NOT BE EXTINGUISHED. FOUND CALL SWITCH STICKING WHEN PRESSED. REPLACED LAV E CALL SWITCH. LIGHT AND SWITCH BOTH OPERATE NORMALLY AT THIS TIME. REF AMM 33-27-00-960-802', 'CALA2026010612691', '01/04/2026', 'CALA', '62748FAL');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('EPSU BATTERY FWD L FAULT OF EMERGENCY LIGHTING SYSYTEM. BATT FAULT ATA 33-51-38 REMOVED AND REPLACED FORWARD LEFT BATTERY OF THE EMERGENCY POWER SUPPLY UNIT (EPSU) AMM 33-31-38, OPS CHECK OK.', 'CALA2026010612692', '01/05/2026', 'CALA', '2426');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('LIGHT ABOVE EMERGENCY EXIT 21F IS FLASHING LIKE ABOVE EMERGENCY EXIT DOOR IS FLASHING. EMERGENCY LIGHT IS STILL WORKING. PER TECH SIDEWALL LIGHT C/B PULLED TO STOP FLASHING. TOMC APPROVED MEL 3302B COMPLIED WITH MEL 3302B. EMERGENCY LIGHT IS STILL WORKING. PULLED RIGHT SIDWALL LIGHTS BREAKER ON THE P92 PANEL.  REMOVED AND REPLACED LIGHT ASSEMBLY REF AMM 33-21-00-960-805, OPS CHECK GOOD.', 'CALA2026010612693', '01/02/2026', 'CALA', '42747');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('1R DOOR DIFFICULT TO ARM/DISARM REMOVED DEBRIS FROM 1R ENTRY/SERVICE DOOR AND PERFORMED OPERATIONAL TEST REF AMM TASK 52-11-00-715-128 WITH GOOD RESULTS. OK FOR FURTHER SERVICE.', 'CALA2026010612694', '01/03/2026', 'CALA', '29451');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('CRACK FOUND AT LH SIDE NUMBER 3 WINDOW FRAME HOLE #3 AT 3 O''CLOCK POSITION.   ACCOMPLISHED REPAIR AT L/H #3 WINDOW FRAME E-F PER ESR 6-13332-WI-P3 AND ECRA 5310-08764.', 'CALA2026010612698', '01/03/2026', 'CALA', '28773');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FWD LAV A FIRE ALARM WENT OFF IN CRUISE FOR 2 -3 MINUTES. NO SMOKE/FIRE INDICATIONS. STOPPED. VERIFIED NO INDICATIONS OF FIRE ON LAV A TRASH WAHL TEMP PLATE RECORDER. REPLACED SMOKE DETECTOR PER AMM 26-14-01-400-801-003 INSTALLATION SEL TEST PASSED PARTS USED:  60-2500-3-0009,QTY :1', 'CALA2026010612699', '01/04/2026', 'CALA', '33526');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FWD CARGO RIGHT ZEE CHANNEL IS CORRODED FROM BS 500A TO 500I AT NUT PLATE HOLES AND OTHER AREAS.   REMOVED AND REPLACED FWD CARGO RH ZEE CHANNEL FROM 500A TO 500I PER SRM 51-40-02-0G-0 AND DWG#143A7500', 'CALA2026010612700', '01/04/2026', 'CALA', '31600');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('CABIN SEAT TRACK UPPER SURFACE FOUND CORROSION AT FR36 TO FR37, +Y1552.5.   REPAIRED PER ERA 631138-14 REV ORIGINAL. (1387885)', 'DALA2026010600088', '01/06/2026', 'DALA', '0857');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FRAME 20 AT STR 7L AFT SIDE HAS TOOLING DAMAGE.   REPAIRED PER ERA 628335-14 REV. ORIGINAL. (1386845)', 'DALA2026010600089', '01/05/2026', 'DALA', '0784');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('TOOLING DAMAGE ON BEAM AT BRACKET INSTALLED BETWEEN STATIONS 28/29 STATION 953 BOTH HOLES.   REPAIRED PER ERA 631298-14 REV ORIG. (1387787)', 'DALA2026010600090', '01/06/2026', 'DALA', '2021');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('BRACKET INSTALLED BETWEEN FRS 23/24 STATION 953 HAS TOOLING DAMAGE AT AFT HOLE.   REPAIRED PER ERA 631298-14. (1388009)', 'DALA2026010600091', '01/06/2026', 'DALA', '2021');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FORWARD SIDE OF FRAME 61 TOOLING DAMAGE ON FRAME @ P''2.   REPAIRED PER ERA 631298-14 REV. ORIG. (1387239)', 'DALA2026010600092', '01/05/2026', 'DALA', '2021');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FORWARD SIDE OF FRAME 61 TOOLING DAMAGE ON BRACKET @ P''3.   REPAIRED PER ERA 631298-14 REV. ORIG. (1387242)', 'DALA2026010600093', '01/05/2026', 'DALA', '2021');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FORWARD SIDE OF FRAME 61 TOOLING DAMAGE ON BRACKET @P1.   REPAIRED PER ERA 631298-14 REV. ORIG. (1387245)', 'DALA2026010600094', '01/05/2026', 'DALA', '2021');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FORWARD SIDE OF FRAME 61 TOOLING DAMAGE ON STIFFENER CHANNEL JUST FORWARD OF 61 BETWEEN P ''1/P''2.   REPAIRED PER ERA 631298-14 REV. ORIG. (1387247)', 'DALA2026010600095', '01/05/2026', 'DALA', '2021');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FRAME 61 TOOLING DAMAGE ON STIFFENER AT P''2 BETWEEN 61/62 INBOARD SIDE OF STIFFENER.   REPAIRED PER ERA 631298-14 REV. ORIG. (1387248)', 'DALA2026010600096', '01/05/2026', 'DALA', '2021');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AFT SIDE OF FRAME 61 TOOLING DAMAGE ON STIFFENER AT P3 BETWEEN 61/62 OUTBOARD SIDE OF STIFFENER.   REPAIRED PER ERA 631298-14 REV. ORIG. (1387249)', 'DALA2026010600097', '01/05/2026', 'DALA', '2021');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('CHECK DOOR PRESSURE 1R.  SERVICED DOOR ASSIST BOTTLE PER A330 AMM 52-15. (7507210)', 'DALA2026010600098', '01/05/2026', 'DALA', '1915');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FLT 872 SLC-JFK (ETOPS)  PER TECH SUPPORT REQUEST REPLACE RELAY-APURV CMND (21HV).; REMOVED AND REPLACED RELAY APURV CMND (21HV) OPS CHECK GOOD.IAW ESPN-20-46-50.  OPEN', 'YENA2026010200008', '01/04/2026', 'YENA', '10254');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FLT 348 LAS-JFK. (ETOPS). " COCKPIT TRIM VALVE INOPERATIVE.  REMOVED AND REPLACED TRIM AIR VALVE (12HK) IAW AMM 21-63-51. OPS CHK GOOD. NO FAULTS NOTED AT THIS TIME. GROUND VERIFICATION REQ FOR MDDR  605305 COCKPIT TRIM FAULT. OPS CHK OF THE COCKPIT & CABIN TEMP CONTROL SYS WAS ACCOMPLISHED IAW AMM 21-63-00. NO FAULTS NOTED AT THIS TIME. ACFT OK FOR CONT SVC.', 'YENA2026010500009', '01/04/2026', 'YENA', '11397');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FLT # 348 LAS- JFK (ETOPS).   GROUND VERIFICATION REQUIRED DUE TO REMOVAL AND REPLACEMENT OF FDU NR 1.  PERFORMED OPC OF ENGINE 1 FIRE AND OVERHEAT DETECTION SYS & OPS CHKD ENG 1 LOOP  & SQUIB IAW AMM 26-12-00. BOTH OPC GOOD. NO FAULTS.', 'YENA2026010200007', '01/03/2026', 'YENA', '11955');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FLT # 289 JFK-SAN (ETOPS).  HOT AIR VALVE CONCIDERED INOPERATIVE.  HOT AIR PRESS REGULATING VLV - N703 AND UP CLOSED POSITION .  OPEN', 'YENA2026010500010', '01/04/2026', 'YENA', '11397');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FLT 1408 CDG- JFK (ETOPS). " DUE TO REMOVAL AND REPLACEMENT OF CARGO FIRE BOTTLE 4010-WX, CARTRIDGE 4011-WX REQ. REPLACEMENT.; REMOVAL AND REPLACMENT OF CARTRIDGE 4011-WX IN REF W/ AMM 26-23-41. OPC GOOD. NO DEFECTS NOTED."', 'YENA2026010500012', '01/04/2026', 'YENA', '10303');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FLT # 872 SLC - JFK (ETOPS) CORRECT TOTAL TIME AND TOTAL CYCLES (SUPPLEMENTAL INFORMATION)', 'YENA2026010500008', '01/04/2026', 'YENA', '10254');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FLT 1189 JFK -SAN (ETOPS). AIR PACK 1 REG FAULT ECAM  DURING CRUISE QRH REFERENCED ( ECAM INDICATION 3) ON BLEED PAGE A, PACK OUTLET TEMPERATURE.  REMOVED AND REPLACED BYPASS VALVE WITH IAW AMM 21-61-53 OPS CHKD GOOD.', 'YENA2026010500013', '01/05/2026', 'YENA', '12274');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('(AIRCRAFT NOT GROUNDED) AFT MEGA PHONE SIREN FUNCTION INOP.  / REMOVED AND REPLACED AFT MEGA PHONE W/REF TO AMM 25-64-00-710-801, OPERATIONAL TEST GOOD. "', 'WX0A2026010532693', '01/05/2026', 'WX0A', '68016');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('RIGHT PITOT HEAT CAUTION MSG.   REMOVED AND REPLACED RT ADSHC IAW AMM 30-31-15-000/400-801. OPS CHECK GOOD. CYCLED AC AND RT PITOT HEAT NO FAULT.', 'VNAA2026010611101', '01/03/2026', 'VNAA', '15317');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('CHA OPS REPORTS A BURN/ELECTRICAL SMELL IN FLIGHT DECK OF 552. BATT STILL ON / COMPLIED WITH FIM 21-21-00-810-806-A01. COULD NOT REPLICATE BURN SMELL. OPS CHECK GOOD AT THIS TIME', 'VNAA2026010611102', '01/05/2026', 'VNAA', '15328');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('DENT BELOW CAPTAINS WINDSHIELD FROM BIRDSTRIKE BETWEEN FS210 AND FS 220 NEAR STR 12, IN THE FORM OF A IRREGULAR PENTAGON SIDES MESSURING  10" X 4-5/8"X 5-1/2" X 8" X 2-15/16" AND  0.25" DEEP AT THE DEEPEST POINT. PERFORMED PERMANENT REPAIR IAW REO 690-53-11-2103 AND REO 690-53-11-2108.', 'VNAA2026010611103', '01/02/2026', 'VNAA', '15352');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('DIVERSION ENGINE 3 OIL QUANTITY LOSS.  INSPECTED #3 ENG AND FOUND OIL LEAKING FROM #3 IDG. DEACTIVATION BLANKING PLATE, REMOVED BLANKING PLATE AND FOUND DRIVE SEAL PLUG MISSING &AMP; INSTALLED DRIVE SEAL PLUG PER MEL 24-11-01A. RAN ENG IAW AMM 71-00-00, LEAK CHECK OK.', 'UIEA2026010300003', '01/03/2026', 'UIEA', '29256');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('MED KIT UNUSABLE, COULD NOT REMOVE THE TAMPER SEAL(<P>R/R MED KIT REF AMM 25-64-50/201. NO FURTHER DEFECTS NOTED. CLOSED DMI 245220</P>)', 'UIEA2026010200002', '01/02/2026', 'UIEA', '38091');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('SPOILERS MESSAGE. OUTBOARD SPOILER ON CAPTAIN SIDE FULLY DEPLOYED @ FL 350. ON DESCENT THROUGH FL 190 THE SPOILER RETRACTED.(<P>REMOVED AND REPLACED SPOILER 2 PCA IAW AMM 27-61-02-024-001 AND 27-61-02-424-023. OPS AND LEAK CHECKS GOOD. ALSO REPLACED SPOILER CONTROL MODULE 1L PER AMM TASK 27-61-00. SPOILER/SPEEDBRAKE OPERATIONAL TEST, NO DEFECTS NOTED&NBSP;</P>)', 'UIEA2025123101363', '01/02/2026', 'UIEA', '25221');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('MLG DISAGREE, ONLY NOSE GEAR INDICATING DOWN, RAN QRH PROCEDURE, PULLED LANDING GEAR MANUAL RELEASE HANDLE TO DEPLOY GEAR, GEAR DEPLOYED WITH MANUAL RELEASE HANDLE.  (FLIGHT 4674 - FILED CLOSED)ARRIVED AT AIRCRAFT AND INTERROGATED PSCU PLEASE SEE ATTACHED FILE FOR CODES LISTED. AFTER CLEARING IN REF TO CRJ 200 FIM 32-60-07. PSCU PERFORMED A SYSTEM TEST AND RECEIVED CODE DO_43?. FDR DOWNLOAD WAS C/W WITH HAVING FINDINGS OF ALL GEARS RELEASED FROM UPLOCKS BUT ONLY NOSE GEAR EXTENDED DOWN DURING NORMAL EXTENSION. MLG UPLOCKS RELEASED AT COUNTER 1103453.0 AND THE NLG UPLOCKS RELEASES AT 1103455.0. THE NLG DOWN LOCK ENGAGED AT COUNTER 1103463.0 AND THE MLG DOWNLOCKS NEVER ENGAGED. AT COUNTER 1103482.0 IS WHEN THE GEAR DISAGREE WARNING HAPPENED. PERFORMED GVI OF LG HARNESSES AND SENSORS AND FOUND NO OBVIOUS DAMAGED. PLEASE REF EAML 1788364 FIR DEFERRAL OF LANDING GEAR EXTENSION SYSTEM.', 'SWIA2026010500002', '01/02/2026', 'SWIA', '7780');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('LEFT THRUST REVERSER UNLOCKED IN CLIMB.  REF FIM 78-30-00  FIG. 103 FOR TROUBLE SHOOTING  (FLIGHT 5029)  DEFERRED PER MEL 78-30-1 MX ACTION C/W AIRCRAFT OK FOR CONTINUED SERVICE', 'SWIA2026010500003', '01/03/2026', 'SWIA', '7961');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('STRONG HYD SMELL ON TAKEOFF. PACK 1 OFF ISOLATED SMELL.  APPARENT CABIN SOURCE CABIN AIR SUPPLY VENTS, VISIBLE SMOKE / HAZE NO, MEDICAL ATTENTION REQUIRED NONE', 'GTIA2025010539236', '01/04/2026', 'GTIA', '5861');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('L1 BULLHORN WILL NOT TEST-REMOVED AND REPLACED L1 MEGAPHONE IAW AMM 25-65-51 OPS CHECK GOOD MOC 120719', 'GTIA2025010539237', '01/04/2026', 'GTIA', '5999');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FA REPORTS FWD MEGAPHONE INOPERATIVE.  R & R FWD MEGAPHONE IAW AMM 25-65-51.', 'GTIA2025010539238', '01/05/2026', 'GTIA', '12102');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AFT CABIN MEGAPHONE DOES NOT TRANSMITT.  R & R AFT CABIN MEGAPHONE IAW AMM 25-65-51 OPS CHECK GOOD', 'GTIA2025010539239', '01/05/2026', 'GTIA', '12035');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AFT MEGAPHONE INOPERATIVE.  R & R AFT MEGAPHONE IAW SPIRIT AIRLNES EMERGENCY EQUIMENT NK 320-233EQ', 'GTIA2025010539235', '01/04/2026', 'GTIA', '5387');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('R2 JUMPSEAT FLASHLIGHT INOPERATIVE.   FLASHLIGHT AND HOLDERS,  FLIGHT DECK OR CABIN.   R&R R2 JUMPSEAT FLASHLIGHT IAW AMM 25-60-00. THIS CLEARS MDDR 125298 PLACARED REMOVED. OPS TEST OK', 'GTIA2025010539233', '01/02/2026', 'GTIA', '4264');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FA L2 DOOR JUMPSEAT EMERG FLASHLIGHT FLASHING RED. . R & R THE FLASHLIGHT AT L2 JUMPSEAT.  AMM 25-63-00', 'GTIA2025010539234', '01/03/2026', 'GTIA', '5954');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FOUND EXTERIOR LH FWD OVERWING EMERGENCY LIGHT INOPERATIVE.   REPLACED THE LAMP LH EXTERIOR FWD OVERWING EMERGENCY LIGHT REF. AMM 33-51-04. OPS CHECK GOOD AT THIS TIME.', 'SWAA2026010557332', '01/01/2026', 'SWAA', '42622');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('EMERGENCY EXIT SIGN MID CABIN NOT IN PLACE,  NEEDS TO BE INSTALLED.  INSTALLED MID CABIN EXIT SIGN LENS PER AMM 33-51-02', 'SWAA2026010557567', '01/01/2026', 'SWAA', '33937');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AIRCRAFT IN BASE MAINTENANCE: CORROSION TO RIGHT HAND ELEVATOR FRONT SPAR SUPPORT CLIP AT ELEVATOR STA 176.64 AND STABILIZER BL 83.05. REPLACED SUPPORT CLIP PER SRM 51-40-02.', 'AALA202601061227', '01/06/2026', 'AALA', '31265');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('EMER EXIT ROW OTT SIGN CAME OFF DURING DEPLANING.  SECURED EMER EXIT ROW OTT SIGN COVER PER S.I.P.', 'SWAA2026010557566', '01/01/2026', 'SWAA', '64115');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('RIGHT AFT SECTION OF CABIN EMERGENCY LIGHTS ARE INOPERATIVE.  REMOVED AND REPLACED AFT R/H EMERGENCY LIGHT BATTERY PACK AND CHARGER ASSY PER AMM 33-51-06.', 'SWAA2026010558278', '01/01/2026', 'SWAA', '60219');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('R/H AFT SECTION OF CABIN EMERGENCY LIGHTS ARE INOPERATIVE.   REMOVED AND REPLACED AFT RT EMERGENCY LIGHT BATTERY PACK AND CHARGER ASSY PER AMM 33-51-06.', 'SWAA2026010557378', '01/01/2026', 'SWAA', '60219');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('R1 DOOR ESCAPE SLIDE REQUIRES ADJUSTMENT.   ADJUSTED THE SLIDE IAW AMM 25-66-00-201-NG.', 'SWAA2026010557564', '01/01/2026', 'SWAA', '32752');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FLIGHTDECK FLASHLIGHT DOES NOT TEST.   REMOVED AND REPLACED FLIGHTDECK FLASHLIGHT ASSY. IAWAMM 25-64-00. OPS CHECK GOOD.', 'SWAA2026010557364', '01/01/2026', 'SWAA', '42686');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FLIGHT DECK EMERGENCY FLASH LIGHT WILL NOT TEST.   REMOVED FLIGHT DECK EMERGENCY FLASHLIGHT BATTERY AND INSTALLED A SERVICEABLE BATTERY - FLASH LIGHT TEST NORMAL IAW AMM 24-64-00', 'SWAA2026010557436', '01/01/2026', 'SWAA', '67477');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AIRCRAFT IN BASE MAINTENANCE: CORROSION TO RIGHT HAND ELEVATOR FRONT SPAR SUPPORT CLIP AT ELEVATOR STA 66.54 AND STABILIZER BL 83.05. REPLACED SUPPORT CLIP PER SRM 51-40-02.', 'AALA202601062948', '01/06/2026', 'AALA', '31265');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AIRCRAFT IN BASE MAINTENANCE: CORROSION TO RIGHT HAND ELEVATOR FRONT SPAR SUPPORT CLIP AT ELEVATOR STA 121.59 AND STABILIZER BL 83.05. REPLACED SUPPORT CLIP PER SRM 51-40-02', 'AALA202601069133', '01/06/2026', 'AALA', '31265');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AIRCRAFT WAS GROUNDED: SMELL OF MELTED PLASTIC NOTICED IN THE COCKPIT AS WELL AS AFT CABIN. #1 FA SHUT OFF OVEN IN FORWARD GALLEY AND SMELL DISSIPATED. NOTHING FURTHER NOTED. AFTER COMPLETING J/C 26L00021001 SOF TROUBLESHOOTING FOUND NUMBER ONE OVEN COULD BE THE CAUSE OR ODOR. REPLACED OVEN PER AMM 25-35-19.', 'AALA202601064833', '01/04/2026', 'AALA', '5789');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AIRCRAFT IN BASE MAINTENANCE: REPLACE HINGE ARM 5 ELEVATOR ON RH HORIZONTAL STABILIZER. MAINTENANCE REPLACED HINGE ARM 5 ELEVATOR ON RH HORIZONTAL STABILIZER IAW A320FAM AMM 55-16-42-000-001-A AND A320FAM AMM 55-16-42-400-001-A.', 'AALA202601061266', '01/02/2026', 'AALA', '5745');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('EMERGENCY EXIT LIGHT LENS DAMAGE LEFT SIDE AT ROW 11.   C/W EA M-21-133-00720 SECURED LENS.', 'SWAA2026010557649', '01/02/2026', 'SWAA', '32456');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('SMELL OF ELECTRICAL CIRCUIT IN CABIN NO SMELLS IN COCKPIT. SMELL WAS MID CABIN SOURCE UNKNOWN NO SMOKE JUST SMELL. BOTH ENGINE BLEEDS ON BOTH PACKS AUTO. APU OFF.   FOUND LT RECIRC FAN CIRCUIT BREAKER OPEN; REMOVED AND REPLACED LT RECIRC FAN IAW AMM 21-25-02; OPS TEST GOOD; NO CABIN ODOR NOTED. PERFORMED CONDITIONAL INSPECTION FOR FUMES IN CABIN IAW AMM 05-51-56; NO DEFECTS NOTED.', 'SWAA2026010557829', '01/03/2026', 'SWAA', '37006');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('R2 DOOR SLIDE FELL OUT OF BOX.   REPACKED AFT SERVICE DOOR SLIDE IAW MT 725-61-06. AC OK FOR SERVICE', 'SWAA2026010557431', '01/01/2026', 'SWAA', '32507');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AIRCRAFT IN BASE MAINTENANCE: MAINTENANCE REPLACE HINGE ARM 2 ELEVATOR ON RH HORIZONTAL STABILIZER. REPLACED HINGE ARM #2 ELEVATOR ON RH HORIZONTAL STABILIZER IAW A320 FAM AMM  55-16-42-000-001-A AND IAW A320 FAM AMM 55-16-42-400-001-A.', 'AALA202601067871', '01/02/2026', 'AALA', '5745');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FWD FA JUMPSEAT FLASHLIGHT WILL NOT TEST.   REMOVED AND REPLACED FWD FA FLASHLIGHT BATTERY IAW AMM 25-64-00. OPS CHECKED GOOD.', 'SWAA2026010557910', '01/03/2026', 'SWAA', '67756');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('ROW 16 OVERHEAD EMERGENCY LIGHT COVER BROKEN.   R & R EMERGENCY LIGHT COVER PER AMM. 33-51-03 OPT CHECK GOOD.', 'SWAA2026010557660', '01/02/2026', 'SWAA', '36678');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('LEFT EMERGENCY LIGHTING CHARGER C/B POPPED. P18-3 (A10).   R & R LEFT EMERGENCY LIGHTING BATTERY PACK AND CHARGER PER 33-51-06.', 'SWAA2026010558360', '01/02/2026', 'SWAA', '36976');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('LEFT EMERGENCY LIGHTING CHARGER C/B POPPED. P18-3 (A10).   R & R LEFT EMERGENCY LIGHTING BATTERY PACK AND CHARGER PER 33-51-06.', 'SWAA2026010557554', '01/02/2026', 'SWAA', '36976');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('L1 DOOR EMERGENCY EXIT SIGN COVER BROKEN.   PERFORMED EA M-21-133-00720 OK TO CONTINUE ON TLD SECURED L1 LOWER EMER EXIT SIGN.', 'SWAA2026010557819', '01/02/2026', 'SWAA', '29851');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FLASHLIGHT BELOW AFT RIGHT SIDE JUMPSEAT INOPERATIVE.  AFT EMERGENCY FLASHLIGHT OP CHECK GOOD PER AMM 25-64-00.', 'SWAA2026010557652', '01/02/2026', 'SWAA', '63589');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('TRAY TABLE BROKEN ROW 14A.   RE-INSTALLED TRAY TABLE 14A OTBD ARM TO TABLE PER CMM 25-22-46.', 'SWAA2026010557659', '01/02/2026', 'SWAA', '36653');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('LEFT FWD EMERGENCY EXIT ASSIST STRAP COVER LOOSE.   OK TO CONTINUE ON MEL 25-10-01 SP1B.   SECURED LT FWD EMERGENCY EXIT ASSIST STRAP COVER IAW AMM 52-22-51.', 'SWAA2026010557835', '01/02/2026', 'SWAA', '67492');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('EMERGENCY EXIT LIGHT COVER MISSING.   REPLACED COVER PER SIP.', 'SWAA2026010557578', '01/02/2026', 'SWAA', '35965');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('POTABLE WATER HAS BLEACH ODOR.   DRAINED AND RESERVICED POTABLE WATER. REPLACED WATER FILTERS IN FORWARD AND AFT GALLEYS PER AMM 25-31-00.', 'SWAA2026010557656', '01/02/2026', 'SWAA', '67967');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('EMERGENCY LIGHT BATTERY PACK M1695 REQUIRES REPLACEMENT.  BATTERY DISCHARGED.  REMOVED, INSTALLED NEW, AND PERFORMED OPS CHECK OF EMERGENCY LIGHT BATTERY PACK M1695 IAW AMM 33-51-06-960-805. OPS CHECKED GOOD.', 'SWAA2026010557468', '01/01/2026', 'SWAA', '42385');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('NR 1 THRUST REVERSER DISAGREE MESSAGE ON TAKE OFF ROLL.  CREW ABORTED TAKEOFF APPROX 40 KNOTS.    FOUND NR 1 ENG T/R ICU VALVE FAILED ON CMC. R & R NR 1 ICU IAW AMM 78-33-01-00/400-801-A. LEAK CHECK GOOD. OPS CHECK GOOD. NO DEFECTS AT THIS TIME.', 'HNAA2026010600005', '01/05/2026', 'HNAA', '145115');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('BLEED 2 LEAK ON DEPARTURE.  FOUND BLOWN COUPLING COMING OFF OF PACK NR 2 DUAL TEMP CONTROL VALVE.  R & R COUPLING IAW AMM 21-60-01. PERFORMED BLEED AIR SYSTEM OPS CHECK IAW AMM 36-00-00, NO FURTHER DEFECTS NOTED AT THIS TIME, AIRCRAFT OK FOR SERVICE.', 'HNAA2026010100002', '01/01/2026', 'HNAA', '145783');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FO''S STOWAGE BOX FOR OXYGEN MASK WILL NOT TEST PROPERLY. C/A: REPLACED FO''S OXYGEN MASK STOWAGE BOX PER A320 AMM 35-12. CKS OK. (LP: 8088495)', 'DALA2026010600099', '01/04/2026', 'DALA', '903');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('ATO - AT THROTTLE UP DUE TO A F/CTL GND SPLR 5 FAULT ECAM WARNING MESSAGE.   RESET SYSTEM WITH MCC AND CONTINUED. (LP: 6590614)', 'DALA2026010600100', '01/05/2026', 'DALA', '1752');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('DIVERTED TO JFK DUE TO A PRESSURIZATION ISSUE. AVIONICS VENT, SKIN AIR OUTLET VALVE APPEARS TO HAVE FAILED PARTIALLY OPEN. CORRECTIVE ACTION: REPLACED THE 22HQ, SKIN AIR OUTLET VALVE. (LP: 8069838)', 'DALA2026010600101', '01/05/2026', 'DALA', '1520');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FLT#1791, LGA-PBI. "ODOR EVENT ABOUT 15000 APU NOT ON VMC CONDITION; COMPLIED WITH INFORMATION NOTICE 2017-T015M, STEPS 1&2. IDENTIFIED ODOR TYPE 9 PER TSM 05-50-00-810-085-B. DECONTAMINATION A WAS ACCOMPLISHED 21-00-00-615-802. (HEPA FILTERS REPLACED). AIRCRAFT IS OK FOR SERVICE."', 'YENA2026010600014', '01/04/2026', 'YENA', '04647');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('EVALUATED 14EA SPOT OF CORROSION ON COCKPIT COPILOT''S FLOOR DOUBLER AS MARKED AND REMOVED DAMAGE BY BLENDING. DEEPEST MEASURED(LOCATED BETWEEN FR 9-8): L=6.1", W=1", MATERIAL LOSS= 0.015", ORIGINAL THICKNESS= 0.040", MAX. ALLOWABLE MATERIAL LOSS= 0.008"(20%), REMAINING THICKNESS= 0.025". DAMAGE FOUND TO BE OUT OF LIMITS. REF SRM 53-10-10/AD04.', 'R61A2026010500002', '01/05/2026', 'R61A', '17000224');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('WHILE IN HEAVY CHECK. FOUND LIGHTNING STRIKE DAMAGE ON FUSELAGE SKIN BETWEEN FR 1-2 AND STGR 2L-2R', 'R61A2026010500001', '01/05/2026', 'R61A', '17000224');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('DURING FLIGHT MGB CHIP LIGHT ILLUMINATED.  PILOT ATTEMPTED TWO ATTEMPTS AT BURNING THE CHIP.  LIGHT REMAINED ON SO PILOT ELECTED TO MAKE AN UNSCHEDULED LANDING AT A NEARBY AIRPORT.', '2026FA0000002', '01/04/2026', '', '21230');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FA REPORTS EMERGENCY LIGHT ABOVE SEATS 27ABC ILLUMINATES ON LANDING INTERMITTENTLY. GROUNDED - YES. PERFORMED OPS CHECK OF EMERGENCY LIGHTS PER 33-51-00-710-801 NO DEFECTS NOTED. LIGHTS ABOVE 27ABC OPERATE NORMALLY. OK FOR SERVICE.', 'ASAA2026010563567', '01/05/2026', 'ASAA', '36355');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FA REPORTS L1 DOOR DIFICULT TO OPEN AND CLOSE. GROUNDED - YES. PERFORMED L1 FWD ENTRY DOOR SYSTEM TEST- OPEN/CLOSE TEST FAIL. REF AMM = AMM 52-11-00. BALVAREZ 1057044 01/03/2026FOUND UPPER L1 DOOR HINGE NEEDING LUBRICATION. GREASED UPPER HINGE. PERFORMED FORWARD ENTRY DOOR SYSTEM TEST, FOUND DOOR OPEN AND CLOSE TORQUES WITHIN LIMITS. 384 IN/LB OPEN FORCE, 525 IN/LB CLOSE FORCE. REF AMM 52-11-00. OPS CHECK GOOD.', 'ASAA2026010463574', '01/04/2026', 'ASAA', '30543');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('DISPATCH MSG- EMERGENCY EXIT LIGHT. INSPECTED AND FOUND FAULT CODE 3350F00Q. REMOVED AND REPLACED EMER BATTERY FOR EPSU 102WL2 IAW AMM A350-33-51-32. OPS CK GOOD. (LP# 8399754)', 'DALA2026010600102', '01/04/2026', 'DALA', '0735');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AFTER LANDING DISPATCH MESSAGE "CABIN EMER EXIT LIGHT". FAULT CODE 3350F00Q PERFORMED RESET OF CIDS1,2 & BITE TEST OF EPSU, STILL NO HELP. RE RACKED BATTERY PACK (102WL2) OF EPSU, TEST OK. MSG CLEARED PER TSM A350-A-33-51-XX-07001-412A-A & AMM A350-A-25-23-66-01ZZZ-520Z-A. (LP# 8399756)', 'DALA2026010600104', '01/05/2026', 'DALA', '0735');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('ROW 1 & 2 DF EMERGENCY PHOTOLUMINESCENT STRIP INOP. ITEM DEFERRED PER MEL 33-32 AUTH# 010128-C EXP 01/13/2026. PENDING CORRECTIVE ACTION.', 'SIMA202601052001', '01/02/2026', 'SIMA', '17000529');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('CABIN ALT HIGH WARNING ON EICAS WHILE DESCENDING. CABIN ALT REACHED 11,500 RAN THE ASSOCIATED CHECKLIST, CONTINUED DESCENT NO OTHER EICAS PRESSURE MESSAGE APPEARED. FA 1 REPORTED HISSING SOUND FROM L1 DOOR BEFORE WE ADVISED THE FAS OF THE CABIN HI ALT. EMERGENCY DECLARED PERFORMED CABIN DEPRESSURIZATION PER FIM TASK 21-31-00-810-818-A. DID THE PRESSURIZATION PER THE AMM TASK 21-31-00-720-802-A. FCV FOR PACK 1 AND PACK 2 WAS NOT OPENING. PERFORMED VISUAL INSPECTION OF THE LH AND RH PACK PER AMM 21-51-21. FOUND RH PACK DUCT TEAR. REMOVED AND REPLACED PACK 2 OUTLET DUCT IAW AMM 21-51-21AND PACKS OPERATIONAL CHECK GOOD IAW AMM 27-51-00-710-801.', 'SIMA202601052002', '01/02/2026', 'SIMA', '17000054');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES (TO_CLOB('DURING HEAVY MAINTENANCE:  TAIL CONE SKIN BETWEEN FR83-84 & ABOVE S15L CORRODED,  PERMANENT REPAIR; REFERENCES: /1/ A321 SRM TASK 53-51-11-50-A ITEM 5 /2/ A321 SRM TASK 53-51-11-283-006 /3/  SRM TASK 53-51-11-300-002.  /5/ AIRBUS DOSSIER 81714282 /6/ ECA 331 /7/ MX/MCC EMAILS /8/ HOLE PITCH TEMPLATE /9/ TO ANNOTATE (ADDITIONAL DIMENSIONS). DESCRITIPTION: ON 12/22/2025, AIRCRAFT N903JB (MSN 05783) BOS WAS FOUND WITH CORROSION DAMAGE ON THE TAIL CONE SKIN BETWEEN FR83-84 & STGR 15L. SEE REF /4/ DA')
|| TO_CLOB('MAGE PICTURES FOR DETAILS. PER REF /1/ SRM FIGURE, THE SKIN PANEL IS 0.055” THICK AND MADE OF ABS5043A018/3.1364T42. AFTER BOS MX CLEANED THE AREA AND PERFORMED FURTHER INSPECTION, THE CORROSION DAMAGE IS CONFIRMED TO BE AFFECTING AN AREA OF 8.000” L X 1.6875” X  W, THE EXTERNAL SKIN AND NO OTHER DAMAGE FOUND ON ANY OTHER STRUCTURAL COMPONENTS. THE REF /2/ SRM ADL WAS REVIEWED AND FOUND TO BE OUT OF LIMITS. THE REF /3/ SRM REPAIR WAS ALSO REVIEWED AND FOUND TO BE NOT APPLICABLE DUE TO THE REPAIR')
|| TO_CLOB(' BEING AT THE EDGE OF THE SKIN PANEL. AIRBUS WAS CONTACTED VIA REF /5/ DOSSIER ALONG WITH A REPAIR PROPOSAL TO PERFORM A CUT OUT & INSTALL A REPAIR DOUBLER FOLLOWING REPAIR PRINCIPLE OF REF /3/ SRM REPAIR (SEE REF 4 PDF FOR DETAILS) AND AIRBUS APPROVED THE PROPOSED REPAIR SCHEME PER REF /5/ DOSSIER MSG /007. BOS MX CONFIRMED THEY CANNOT PERFORM THE FREEZE PLUG REPAIR ON HOLE #47 AS AIRBUS STATED IN REF /5/ MESSAGE /034. MCC DECIDED TO REPOSITION THE AIRCRAFT VIA MX-FERRY UNDER REF /7/ AFTER INST')
|| TO_CLOB('ALLING REPAIR PARTS (FILLER AND DOUBLER) PER A321 SRM 53-51-11-300-002 WITH THESE DEVIATIONS: 1. INSTALL FASTENERS PN CR3222-X-XX  A.DO NOT INSTALL ANY FASTENER IN HOLE #47  2. OMIT SURFACE PROTECTION APPLICATIONS  3. APPLY SPEED TAPE OVER THE REPAIR AREA PER A321 SRM 51-77-12-911-001 .PER AIRBUS REF /5/ MESSAGE /054, IF THE PITCH BETWEEN HOLE 56-57 IS NO LARGER THAN 6D SPACING (0.954 INCHES), THEN THE CURRENT FASTENER LAYOUT IS ACCEPTABLE WITH THE FOLLOWING PROVISIONS AS: 1. FASTENER HOLES ARE ')
|| TO_CLOB('WITHIN TABLE 3 (SOLID RIVETS) AND TABLE 4(BLIND RIVET) OF A321 SRM 51-44-11 GUIDELINES. 2. THE FREEZE PLUG REPAIR ON HOLE #47 IS COMPLETED AS PER REF/5/ MSG 042 GUIDELINES. 3. REPAIR CAN BE COMPLETED PER A321 SRM 53-51-11-300-002 WITH THE DEVIATION OF THE CUT OUT BEING AT THE EDGE OF THE SKIN AND THE FASTENER LAYOUT AS PRESENTED. NOTE THAT DOUBLER MATERIAL CLAD2024T3 WITH THICKNESS OF 0.063 INCH WAS CONSIDERED AS ACCEPTABLE IN REF/5/ MSG /019, IN CASE 0.56 GAGE WAS NOT AVAILABLE, AS PER REF/3/ S')
|| TO_CLOB('RM INSTRUCTIONS. EC A25-1179-01 ISSUED INSTALLING THE REPAIR PARTS WITH CR3223-*-** AT BOS TO GET THE AC READY FOR REPOSITION. EC A25-1179-02 IS ISSUED TO REMOVE THE TEMPORARY REPAIR (EC A25-1179-01), PERFORM BUSHING REPAIR ON HOLE #47 PER 51-73-12, AND COMPLETE ADDITIONAL AIRBUS-PROVIDED WORK VIA REF /5/. SUBSTANTIATION:THIS REPAIR IS ON THE TAIL CONE SKIN WHICH IS PRIMARY STRUCTURE & PSE PER SRM 51-11-12 TABLE 17 AND IS CLASSIFIED AS MAJOR. THIS EC IS APPROVED AS PER AIRBUS INSTRUCTIONS IN REF')
|| TO_CLOB('/5/ MSG /048 AND /054. AIRCRAFT IS NOT TO RTS UNTIL WE RECEIVE FINAL RDAF HARD COPY FROM AIRBUS.*** REV 01*** /10/ AIRBUS RDAF  81714282-004-2025 A /11/ EA 160-2025-012 REV IR DESCRIPTION: ON 12/31/2025 AIRBUS PROVIDED REF/10/ RDAF APPROVING THE PERMANENT REPAIR INSTRUCTIONS AS PER REF TD/81714282/081/2025#A COMPLETED BY STS ENGINEERING IN MLB WITHOUT DEVIATION. PERMANENT REPAIR INSTRUCTIONS INCLUDED EXTENSION OF THE CUTOUT TO REMOVE THE DAMAGED HOLE AS SHOWN IN DAMAGE REPORT  AND A321 SRM 51-27')
|| TO_CLOB('-11. PERFORM HFEC OF THE SKIN TRIMMED EDGE AND SURROUNDING SURFACE PER SA NTM 51-10-08 TO CONFIRM NIL CRACKING.  DVI PER SA NTM 51-90-00 TO CONFIRM NIL ADDITIONAL DAMAGES THAT NEED TO BE CONSIDERED. ENSURE EDGE MARGIN AND PITCH REQUIREMENTS PER A321 SRM 51-47-00 ARE MET, AND INSTALL OF EXTERNAL DOUBLER REPAIR AS PREVIOUSLY INSTRUCTED CONSIDERING THE LARGER CUT OUT. THIS REVISION OF EC A25-1179-01 IS ISSUED TO ACCOMPLISH PERMANENT REPAIR INSTRUCTIONS OF REFERENCE DAMAGE AS PER REF/10/ RDAF AND RE')
|| TO_CLOB('F/11 STS EA. SUBSTANTIATION: THIS PERMANENT REPAIR IS APPROVED PER REF /10/ RDAF AND IS CLASSIFIED AS MAJOR. (E/C: A25-1179-02)'), 'YENA2026010600015', '01/01/2026', 'YENA', '05783');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('POSSIBLE FUME EVENT DURING FLT. ENCOUNTER LIGHT TO MODERATE TURBULENCE FOLLOWED BY A STRONG SYNTHETIC ODOR. EMERGENCY DECLARED & O2 MASKS DAWNED. SEEMED TO ONLY BE SMELLED IN FLT DECK. OIL IN PACK SORT OF ODOR.  (FLIGHT 5612), INSPECTED ACFT FOR EVIDENCE OF FLUID LEAKAGE.  INSPECTED ENG OIL CAPS & APU OIL CAP FOR SECURITY & OIL SPILLAGE.  NO DEFECTS NOTED.  TROUBLESHOT POSSIBLE FUME EVENT IN COCKPIT IAW FIM 21-20-00.   UPON INSP OF APU BAY, FOUND EVIDENCE OF LIGHT OIL SPILLAGE.  CLEANED UP SPILLAGE & RAN APU TO INSPECT FOR LEAKS.  NO LEAKS NOTED. PERFORMED RUN OF  ENGS AT BOTH IDLE & 88% N2 FOR A MIN OF 10 MINS.  DURING ENG RUNS, ISOLATED BLEEDS 1,& 2, APU BLEED, PACK 1, & 2.  OPS PACKS AT BOTH HOT & COLD.  FOUND NO EVIDENCE OF VISIBLE SMOKE COMING FROM COCKPIT OR CABIN VENTS REGARDLESS OF PACK/BLEED CONFIG.  FOUND NO NOTICEABLE ODOR COMING FROM COCKPIT OR CABIN VENTS REGARDLESS OF PACK/BLEED CONFIG.  NO 30 DAY HISTORY.  ACFT OK FOR SERVICE.', 'SWIA2026010600005', '01/05/2026', 'SWIA', '17000864');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AFT GALLEY FLASHLIGHT (FO SIDE) INOPERATIVE.  SECURED AFT GALLEY FO SIDE INBD FLASHLIGHT & PERFORMED FLASHLIGHT CHECK PER AMM 35-64-00. OPS CHECK GOOD.', 'SWAA2026010658116', '01/04/2026', 'SWAA', '60188');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('SEAT 11D OVER RECLINES INTO EXIT ROW.  SECURED RECLINE LOCK IAW CMM 25-21-42. NO FURTHER DEFECTS NOTED FOR SEAT 11D.', 'SWAA2026010658063', '01/04/2026', 'SWAA', '32517');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('ESCAPE SLIDE FWD  SERVICE DOOR NEEDS REPACKING.   PERFORMED INSPECTION OF FWD GALLEY SERVICE DOOR ESCAPE SLIDE PER AMM 25-66-01. FOUND NO DEFECTS. OK FOR SERVICE.', 'SWAA2026010658252', '01/04/2026', 'SWAA', '36731');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('CREW REPORT FWD FA FLASHLIGHT INOPERATIVE.   REPLACED FWD FA FLASHLIGHT BATTERY IAW AMM 25-64-00', 'SWAA2026010658120', '01/04/2026', 'SWAA', '68117');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FA REPORTS AFTER GALLEY FIRST OFFICER SIDE FLASHLIGHT INOPERATIVE.   R & R THE FLASHLIGHT IAW AMM 25-64-00', 'SWAA2026010658245', '01/04/2026', 'SWAA', '67966');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AFT CABIN FLASHLIGHT INOPERATIVE.   REMOVED AND REPLACED THE FLASHLIGHT ASSY IAW AMM SIP', 'SWAA2026010658127', '01/04/2026', 'SWAA', '42688');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FWD INBD FLASHLIGHT WILL NOT TEST.  POSITIONED FWD INBD FLASHLIGHT IN CRADLE IAW AMM 25-64-00, OPS CHECK GOOD.', 'SWAA2026010658113', '01/04/2026', 'SWAA', '67795');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FWD GALLEY EMERGENCY FLASHLIGHT NOT CHARGING.  R & R THE FLASHLIGHT BATTERY IAW AMM 25-64-00-200-801-MAX-01.  FLASHLIGHT CHECKED WITH FLASHING OR PUSH TO TEST - LED INDICATOR.', 'SWAA2026010658246', '01/04/2026', 'SWAA', '36984');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('MID CABIN EXIT SIGN ON CEILING LOOSE.  SECURED EXIT SIGN PER MM 33-51-01', 'SWAA2026010657914', '01/03/2026', 'SWAA', '42529');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FO SIDE EMERGENCY EXIT PLASTIC COVER FELL OFF.   REPLACED THE RT OVERWING EXIT EMERGENCY LIGHT ASSEMBLY IAW AMM 33-51 04. OPS CHECKED GOOD.', 'SWAA2026010657828', '01/03/2026', 'SWAA', '33927');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('EMERGENCY AREA LIGHT LENS MISSING ABOVE SEAT ROW 8 ABC.   REPLACED EMERGANCY AREA LIGHT LENS IAW AMM 33-51-03.', 'SWAA2026010657905', '01/03/2026', 'SWAA', '32460');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FORWARD ENTRY GIRT BAR DIFFICULT TO DISARM.   ADJUSTED GIRT BAR HOOKS PER SIP', 'SWAA2026010657802', '01/03/2026', 'SWAA', '37043');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('LIGHT COVER BROKEN AT ROW 10 CABIN AISLE EMERGENCY LIGHT HOUSING MOUNTED IN THE OVERHEAD BIN BULLNOSE.  OK TO CONTINUE IAW MEL 33-15-02 SP1.  REMOVED AND REPLACED ROW 10 DEF EMERGENCY LIGHT LENS COVER REFERENCING AMM 33-51-03. OPS CHECK GOOD.', 'SWAA2026010657926', '01/03/2026', 'SWAA', '36728');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('ABOVE AISLE EMERGENCY LIGHTS INOP. AT ROW 5, 10, AND 14DEF. ( INTERIOR EMERGENCY EXIT LIGHTING SYSTEM; EMERGENCY AISLE LIGHTS )	REMOVED AND REPLACED BATTERY PACK AT ROW 11 IAW AMM 33-51-06 OPS CHECK GOOD. OK FOR SERVICE THIS CLEARS MEL.', 'SCNA20260106009', '01/03/2026', 'SCNA', '39952');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('ROW 17 AISLE EMERGENCY EXIT LIGHT INOP AND LENS MISSING.  COVE BULLNOSE PARTIALLY REMOVED TO GAIN ACCESS AT ROW 17 REF AMM 25-21-71.  REMOVED ROW 17 AISLE EMER. LIGHT ASSY & OPS CHECKED GOOD.   LIGHT POSITION. REINSTALLED ROW 17 LIGHT ASSY REF AMM 33-51-03. REINSTALLED COVE BULLNOSE IAW AMM 25-21-71. REMOVED AND REPLACED M1671 BATTERY PACK IAW AMM 33-51-06. ROW 17 AISLE EMER LIGHT ILLUMINATES. LENS ASSY STILL NEEDS REPLACED IAW AMM 33-51-03-960-803.', 'SCNA20260106010', '01/05/2026', 'SCNA', '37244');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('ROW 21 AISLE EMERGENCY EXIT LIGHT INOP AND LENS MISSING.  COVE BULLNOSE PARTIALLY REMOVED TO GAIN ACCESS AT ROW 21 IAW AMM 25-21-71.  REMOVED ROW 21 AISLE EMER. LIGHT ASSY & OPS CHECKED GOOD.   REINSTALLED ROW 21 LIGHT ASSY IAW AMM 33-51-03. REINSTALLED COVE BULLNOSE IAW AMM 25-21-71. REMOVED & REPLACED M1671 BATTERY PACK REF AMM 33-51-06. ROW 21 AISLE EMERGENCY LIGHT ILLUMINATES. LENS ASSY STILL NEEDS REPLACED IAW AMM 33-51-03-960-803.', 'SCNA20260106011', '01/05/2026', 'SCNA', '37244');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('RIGHT AFT SIDE/WING EMERGENCY LIGHT FOR OVERWING DOOR INOPERTAIVE.  R & R M1671 BATTERY PACK IAW AMM 33-51-06.  EMERGENCY LIGHT OPS CHECKS GOOD IAW AMM 33-51-00.', 'SCNA20260106012', '01/05/2026', 'SCNA', '37244');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('RIGHT EMERGENCY LIGHT INOPERATIVE.   R & R M1671 BATTERY PACK IAW AMM 33-51-06.  EMERGENCY LIGHT OPS CHECKED GOOD IAW AMM 33-51-00.', 'SCNA20260106013', '01/05/2026', 'SCNA', '37244');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('RED TAKEOFF CONFIG LIGHT AND TAKE OFF WARNING DURING TLCC WITH FLAPS 5 AND CONFIGURED FOR TAKEOFF NR 1 LEADING EDGE FLAP TRANSIT LIGHT DURING EXTENSION OR RETRACTION.  R & R NR 1 KRUGER FLAP NR 1 PROX SENSOR IAW AMM 27-88-11-400-802.  OPS CHECKED, LIGHTS OPERATE AS NORMAL ACFT OK FOR SERVICE.', 'SCNA20260105006', '01/03/2026', 'SCNA', '32608');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('LOUD NOISE ,AIR RUSHING ON THE CA SIDE WINDOW. AIRPLANE PRESSURIZATION NOT ASSURED. REMOVED & REPLACED L2 WINDOW ASSY IAW AMM 56-12-11. OPS & LEAK CHECKED GOOD.', 'SCNA20260105007', '01/04/2026', 'SCNA', '34254');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('RIGHT EMERGENCY EXIT AFT SIDEWALL LIGHT INOPERATIVE.  R & R THE EMERGENCY LIGHT IAW AMM 33-21-00. OPS CHECKED GOOD.', 'SCNA20260106008', '01/03/2026', 'SCNA', '33976');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('COMPLETE LOSS OF HYD SYS 2 IMMEDIATELY FOLLOWING GEAR EXTENSION. HYD 2 LOW MESSAGE FOLLOWED BY HYD 2 LO PRESS MESSAGE. DECLARED EMERGENCY, LANDED WITHOUT INCIDENT. FOUND LEAKAGE IN RT MLG WHEEL WELL HOSE FLEX LIME. REMOVED AND REPLACED 2 HOSE FLEX LINES.', 'R61A2026010200003', '01/02/2026', 'R61A', '17000188');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('COULD NOT SELECT THE GEAR HANDLE TO THE UP POSITION ON TAKEOFF. DECLARED EMERGENCY, LANDED WITHOUT INCIDENT. REPLACED SPDA NR 1 DC POWER R MODULE.', 'R61A2026010300004', '01/03/2026', 'R61A', '17000177');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FLIGHT 2307. FLIGHT ATTENDANT UNABLE TO DISARM FROM INSIDE R2 DOOR. REMOVED FROM SERVICE. INSPECTED AND FOUND TO DEBRIS JAMMING THE R2 DOOR. CLEANED AREA AND REMOVED OBJECTS INSPECTED AREA NO DAMAGE FOUND OPERATED DOOR AS NORMAL. NO DEFECTS NOTED. RETURNED TO SERICE. NO PARTS REPLACED.', 'QXEA2026010500004', '01/03/2026', 'QXEA', '17000651');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FLIGHT 2035. ON APPROACH RECEIVED A  HYD 2 LO QTY FOLLOWED BY THE HYD 2 LO PRESS MESSAGE. EMERGENCY DECLARED WITH ATC. LANDED SAFELY AND WAS TOWED INTO THE GATE. NO ADVERSE PASSENGER REACTION. REMOVED FROM SERVICE. REPLACED NR 2 ENGINE DRIVEN HYDRAULIC PUMP.  TIME SINCE NEW 6769 HOURS. DURING CHECKS THE LEAK CONTINUED AND WAS ISOLATED TO A HOSE. BOTH OF THOSE WERE REPLACED. FILTERS FOR THE CASE DRAIN AND THE PRESSURE FILTER WERE REPLACED. CHECKS GOOD AND AIRCRAFT RELEASED FOR SERVICE.', 'QXEA2026010500003', '01/03/2026', 'QXEA', '17000945');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AIRCRAFT IN BASE MAINTENANCE: FWD ELT DOES NOT POWER ON DURING SELF TEST. MAINTENANCE REPLACED FWD PORTABLE ELT I.A.W. AMM DMC-B787-A-25-63-01-999-921A-A AND PERFORMED OPERATIONAL TEST OF PORTABLE EMERGENCY LOCATOR TRANSMITTER I.A.W. AMM DMC-B787-A-25-63-01-999-320A-A. OP''S CHECK GOOD.PARTS CHANGE INDICATED -   TT # 1037769  SN OFF 24-2776.', 'AALA202601060628', '01/04/2026', 'AALA', '40647');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('PRE-TAKEOFF, TAXI, & TAKEOFF NORMAL. AFTER LIFTING & CLIMBING, AUTOPILOT WOULD NOT ENGAGE WHEN TURNED ON.  CONTINUED FLT.  DURING CLIMB, DISPLAY 2 STARTED PULSING ON & OFF ABOUT A 2 SEC REP RATE.   APPROACHING TARGET ALTITUDE,  RUDDER TRIM OUT OF ALIGNMENT, RUDDER TRIM SHOWED NORMAL RANGE ON MFD 3,  CLINICIAN ASSISTED PERFORMING QRH TRIM RUNAWAY. 2 BLUE CAS MESSAGES: AUTOPILOT INOP & YAW DAMPER INOP,  CHOSE RED TRIM RUNAWAY WARNINGS. UNABLE TO ESTABLISH WHY OUT OF TRIM, & PUSHER ACTIVATED & STALL WARNINGS APPEARED ON PFD, DECLARED EMERGENCY. SUCCESSFUL LANDING. ORIGINAL WAS KAAO, DIVERSION WAS KICT.  REMOVED, CLEANED AND RESEATED RELAYS.', 'QMLA2026010620001', '01/04/2026', 'QMLA', '1413');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('RIGHT PYLON PANEL, 419ML, HAS 4 CHAFED AREAS OUT OF LIMITS.   REPAIRED', 'JR2R20260105962', '01/05/2026', 'JR2R', '17000559');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('RIGHT PYLON PANEL, 429ML, HAS 3 CHAFED AREAS OUT OF LIMITS.   REPAIRED', 'JR2R20260105956', '01/05/2026', 'JR2R', '17000559');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AFT PASSENGER DOOR PNEUMATIC FOUND TO BE SAFETIED IN THE DISARM POSITION. THE PNEUMATIC ASSY WAS RE-ARMED IAW E-175 AMM 52-12-51-614-801-A.', 'MASA202601065001', '01/05/2026', 'MASA', '17000559');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('LEFT FWD FLOOR EVACUATION SLIDE RESERVOIR FOUND TO BE NOT WITHIN PRESSURE LIMITS', 'KCSA202601061000', '01/06/2026', 'KCSA', '26396');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('RIGHT FWD EXTERNAL EMERGENCY LIGHT INOPERATIVE AND SERVICE DOOR/GALLEY EMERGENCY LIGHTS INOPERATIVE. REMOVED AND REPLACED BPS NR 2. OPS CHECK SAT.', 'JJBA20260105001', '01/02/2026', 'JJBA', '14500938');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('18CD LOWER EXIT IDENTIFIER LIGHT INOPERATIVE. FOUND 18CD LOWER EXIT IDENTIFIER LIGHT CONNECTIONS LOOSE, RESECURED LOWER EXIT IDENTIFIER. OPS CHECK SAT.', 'JJBA20260105002', '01/03/2026', 'JJBA', '14500811');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('RIGHT WING FWD EMERGENCY LIGHT INOPERATIVE. REMOVED AND REPLACED BULB. OPS CHECK GOOD.', 'JJBA20260105003', '01/01/2026', 'JJBA', '14500943');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('R3 EMERGENCY FLASHLIGHT BATTERY DEAD. REPLACED EMERGENCY FLASHLIGHT BATTERY IAW AMM 25-64-00-902-037. OPS CHECKED GOOD.', 'IXXA202601052001', '01/02/2026', 'IXXA', '26273');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('NR 1 PYLON UPPER SKIN IS CHAFED AT OTBD SIDE AT FAN COWL AND T/R SEAM.', 'IXXA20260106002', '01/05/2026', 'IXXA', '25448');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('ENTRY DOOR SLIDE WARNING ALARM ACTIVATED PASSING 20000'' AND REMAIN ON UNTIL PASSING 14000 CHECKED RIG OF DOOR UNLOCK LIMIT SWITCH 9WN PER AMM 52-73-13. NO DEFECTS FOUND. PERFORMED OPERATIONAL CHECK OF SLIDE RELEASE WARNING SYSTEM IAW AMM 52-73-00. OPS NORMAL AT THIS TIME.', 'IPXA2026010651195', '01/05/2026', 'IPXA', '0839');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('LEFT AFT FUSELAGE BS 1459-1461 (02EA) FASTENERS AFT OF BUTT SEAM BS 1459 ABOVE STR 20   AND DOUBLER THAT HAVE (02) POSSIBLE CRACKS INDICATION UNDER FASTENERS RUNNING   PARALLEL OF THE DOUBLER DURING NDT HFEC INSPECTION  COMPLIED WITH EA # F5330-T0385962 TITTLE: FUSELAGE -PLATES & SKINS- SECTION 46,   FUSELAGE SKIN REPAIR AT LAP SPLICE & BUTT 1460, S-19L TO S-22L', 'FDEA202601050005', '01/05/2026', 'FDEA', '24368');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AIRCRAFT WAS GROUNDED.   DURING HEAVY CHECK EPSU BATTERY TEST FLAGGED BAT/EPSU (12WL) EMER R -AIRCRAFT REMOVED FROM SERVICE.   REMOVED AND INSTALLED SERVICEABLE BATTERY IN POSITION 12WL. IAW AMM 33-51-38-400-002-A. OPS CHECK GOOD. /END/.', 'F3LA202601050346', '01/04/2026', 'F3LA', '07472');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('EPSU BATTERY FAILED CIDES TEST.   REMOVED AND REPLACED EPSU BATTERY 11WL IAW AMM 33-51-38-400-002-A. CIDES TEST OPS CHECK GOOD.', 'F3LA202601050343', '01/04/2026', 'F3LA', '10790');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AFT ESCAPE SLIDE (7503MM) REMOVED DUE TO FAIL EPSU TEST.   REMOVED AND REPLACED AFT ESCAPE SLIDE (7503MM) REF AMM 25-62-44-400-803-A. PERFORMED CIDES TEST OK.', 'F3LA202601050344', '01/04/2026', 'F3LA', '10790');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('EPSU BATTERY FAILED EPSU CIDS TEST.   REMOVED AND REPLACED EPSU BATTERY 10WL IN REF WITH AMM 33-51-38-400-002-A. CIDS TEST OPS CHECK GOOD.', 'F3LA202601050345', '01/04/2026', 'F3LA', '10790');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('EPSU BATTERY FAILED CIDS TEST.   REMOVED AND REPLACED EPSU BATTERY 13WL IN REF WITH AMM 33-51-38-400-002-A. CIDES TEST OPS CHECK GOOD.', 'F3LA202601050342', '01/04/2026', 'F3LA', '10790');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FUEL FUMES COMING OUT OF NURSE''S STATION SEAT BELT SLOT. REPAIRED BY REMOVING ROLLOVER ACCESS PANEL AND APPLIED SEALANT AROUND THE INERTIAL REEL RESTRAINT BRACKET', 'EVCA20260105001', '01/03/2026', 'EVCA', '53124');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('UPON MAIN CABIN DOOR CLOSURE FROM INSIDE OF AIRCRAFT COUNTER SPRING BROKE. CABIN DOOR IS CLOSED MANUALLY FROM OUTSIDE AND WILL FREE FALL OPEN WHEN UNLATCHED.   GAINED ACCESS TO MED COUNTERBALANCE SPRING. COMPLETED GVI AND NOTED FWD SPRING IS BROKEN. REMOVED REEL ASSY, SHAFT STOP, RETAINER CLIP, ARBOR ASSY. DISASSEMBLED COUNTERBALANCE SPRING AND INSTALLED NJA SUPPLIED NEW SPRING,  REINSTALLED REEL ASSY, SHAFT STOP, RETAINER CLIP, ARBOR ASSY. PERFORMED COUNTERBALANCE SYSTEM RIGGING PROCEDURE, ADJUSTED COUNTERBALANCE SPRING AND CABLE TO CORRECT TENSION. MED OPS CHECKED GOOD. NO FURTHER DISCREPANCIES NOTED. RESTORED ALL GAINED ACCESS TO ORIGINAL CONFIG. IAW AMM 52-10-50.', 'DXTA2026010606426', '01/03/2026', 'DXTA', '6800113');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('CREW DONNED OXYGEN MASKS AT 4000 FT. DUE TO A DIRTY SOCK-SWEET ODOR DURING THE APPROACH. COULD NOT DUPLICATE. NO SOURCE OF ODOR WAS FOUND. PERFORMED LEVEL B DECONTAMINATION. (LP 8120872)', 'DALA2026010600118', '01/05/2026', 'DALA', '11082');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('CORROSION ON BOX BEAM (2EAS) ALSO COMMON ANGLE ( 2EAS) STA 1673 ON LBL 56 AND RBL 56 AT W4.   BOX BEAM ALSO COMMON ANGLE (2EAS) BS 1673 ON LBL 56 AND RBL 56 AT W4.   REPLACED IAW SRM 51-40-02-0G AND DWG 146N5246 REV. A. (1386998)', 'DALA2026010600106', '01/05/2026', 'DALA', '30839');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('L2 HANDLE PAN IS HEAVILY GOUGED.   REMOVED AND REPLACED L2 DOR HANDLE PAN IAW B757 SRM 51-40-02 PARA 4. DOOR RIG TO BE DONE ON AMES 2040-0191-2L STEP 26, B757 SRM 52-10-01-1A-1. (1387281)', 'DALA2026010600107', '01/05/2026', 'DALA', '29378');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('IN REFERENCE TO NRC 437 WIP 6, (UT) MEASUREMENT THICKNESS WAS ACCOMPLISHED ON WEB SURFACE (DECK PLATE ) BTW STA 1681.8 AND LBL 25 AT W4, WITH ORIGINAL THICKNESS IS 0.071IN AND MINIMUM REMAINING THICKNESS IS 0.030IN THEREFORE IT''S OUT OF LIMITS PER B757-200 SRM 53-60-51-1A PROCEDURE 2 ALLOWABLE DAMAGE 2. PAR. 2. C. TABLE 101. DETAIL III. TABLE 102. CORRECTIVE ACTION: SUMMARY OF NRC 00689 , CORROSION LEVEL 2 ; DECK PLATE BTW STA 1681.8 AND LBL 25 AT W4 WAS REPAIRED PER B757-200 SRM 53-60-51- 2R REPAIR 2 ALTERNATIVE II. (1387762)', 'DALA2026010600108', '01/06/2026', 'DALA', '30839');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('L4 KNUCKLE KNOCKER WON''T EXTEND WHEN SLIDE ARMED.   REMOVED DEBRIS FROM AROUND KNUCKLE KNOCKER. OPS OK. (8143184)', 'DALA2026010600109', '01/04/2026', 'DALA', '32984');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('DTA MONITOR INSPECTION LOG REF ERA 631131-14, FUSELAGE SKIN  BS 760 - 780, STR 14L-16L / EXISTING REPAIR. REF ERA 631131-14AD. (1386791)', 'DALA2026010600111', '01/05/2026', 'DALA', '33391');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('WHEN FLIGHT ATT TRIED TO ARM DOOR THE EXIT PLACARD CAME OFF.   ATTACH EXIT SIGN. (8546930)', 'DALA2026010600112', '01/05/2026', 'DALA', '29385');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('ON SVC CHECK,  FOUND ROWS 36-44 EMERGENCY LIGHT INOPERATIVE.   R & R BATTERY PACK M734 IAW AMM 33-51. OPS CHECKED GOOD. (7689139)', 'DALA2026010600113', '01/05/2026', 'DALA', '27624');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('L2 MOORING LINE LOOSE.   SECURED L2 MOORING LINE IAW AMM 25-66. (8402304)', 'DALA2026010600114', '01/05/2026', 'DALA', '32991');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('CREW PERFORMED GO AROUND AND ALTERNATE GEAR EXTEND DUE TO RIGHT GEAR NOT SHOWING DOWN AND LOCKED.   R & R RT MLG DOOR ACTUATOR, RT MLG EXTENSION / RETRACTION FLOW FUSES, RT MLG CTR DOOR HINGE, RT AFT HINGE BEARINGS, AND RT MLG TILT ACTUATOR.', 'DALA2026010600115', '01/06/2026', 'DALA', '32994');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('LEFT AFT ENTRY DOOR EICAS MSG ILLUMINATED MOMENTARILY ON T/O ROLL ABOVE 80 KTS.   T/S IAW FIM 52-71-00-815-802. CLEANED PROXIMITY SENSORS FOR L4 DOOR AND PERFORMED BITE TEST OF PSEU PER B757 FIM 32- 09-03. (8374702)', 'DALA2026010600116', '01/05/2026', 'DALA', '26500');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('LEFT CTR ENTRY DOOR EICAS AND ENTRY DOOR ANNUNCIATOR LIGHT ILLUMINATED AFTER LANDING AND DURING TAXI. DOOR WAS CHECKEDCLOSED/UNARMED.   R & R L2 PASSENGER DOOR WARNING SENSOR IAW AMM 52-71 AND ADJUSTED IAW SAME. OPS CHECKED NORMAL. (8432800)', 'DALA2026010600117', '01/01/2026', 'DALA', '25034');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FLIGHT 8658, ENROUTE: SMF - CEC   AIR TURNBACK,  RECURRING AMBER PROP HEAT L CAS MESSAGE MIDWAY TO CEC DURING ICING CONDITIONS. AIRCRAFT RETURNED TO SMF. NO EMERGENCY WAS DECLARED. LANDED WITHOUT FURTHER INCIDENT.   MAINTENANCE REPLACED THE LT NR 3 PROP LEAD. OPS CHECK GOOD.', 'COEA2026010601759', '01/05/2026', 'COEA', '0015');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('MAIN CABIN BS 344 FLOORBEAM LBL 47 - 55 CORRODED ON UPPER SURFACE.  REPAIRED THE FLOORBEAM IAW SRM 53-10-51-2R-10. CAT A REPAIR.', 'CALA2026010712743', '01/02/2026', 'CALA', '31636');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('L1 ENTRY LOWER INNER CHORD CRACKED.  REMOVED AND REPLACED L1 LOWER INNER CHORD IAW DWG 141A8110 REV E AND SRM 51-40-02.', 'CALA2026010712744', '01/02/2026', 'CALA', '31636');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('BULK CARGO, BS 1480, LOWER SIDEWALL, S26 - 27L, FRAME HAD A DENT.  ACCOMPLSHED REPAIR IAW EA 757-5360-13-A4239, FIGURE 1 - 7,  WITH NO DEVIATIONS IAW EC/RA 5360-02081 ACCOMPLISHED MAJOR REPAIR AND C/W ALL RII STEPS IAW GMM 09-25-05.', 'CALA2026010712745', '01/04/2026', 'CALA', '32589');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FWD CARGO LEFT ZEE CHANNEL WAS CORRODED, BS 500A - 500I.  R & R FWD CARGO LEFT ZEE CHANNEL IAW SRM 51-40-02-0G-0, AND DWG 143A7500.', 'CALA2026010712746', '01/04/2026', 'CALA', '31600');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('3D AND 4D PROXIMITY LIGHT LENS BROKEN.  R & R THE LIGHT ASSY,  GOOD FOR SVC, IAW IFM 25-26-36, AND  DWG 2500DD15922.', 'CALA2026010712747', '01/05/2026', 'CALA', '36408');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('RAM AIR TURBINE BLADES DAMAGED WHEN CARRYING OUT RAT DEPLOYMENT TEST.   HUB REMOVED IAW AMM 29-21-01/401. RAT HUB ASSY INSTALLED IAW AMM 29-21-01-434-078. SPEED SENSOR TEST IAW AMM 29-21-15-835-001 AND SYSTEM TEST IAW AMM 29-21-00-735-001 CARRIED OUT, NO FAULTS. SYSTEM GOOD.', 'CALA2026010712748', '01/05/2026', 'CALA', '30028');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('WINDOW LIGHTS FROM 11FED TO 20FED INOPERATIVE.  SUSPECT OVERWING EMERGENCY EXIT WINDOW LIGHT AT 20F FAULTY.  REMOVED AND REPLACED FWD RT OVERWING EXIT WINDOW LIGHT IAW AMM 33-21-01A. SYSTEM OPS CHECK NORMAL.', 'CALA2026010712749', '01/06/2026', 'CALA', '30578');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AFT WET AREA FLOOR SUPPORT AT Y-765, FR 64-66 WAS CORRODED ON UPPER FLANGE.  R & R AFT WET AREA FLOOR SUPPORT IAW SRM 51-42-11/001.', 'CALA2026010712750', '01/06/2026', 'CALA', '1671');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('MAIN CABIN L/H FLOOR SUPPORT, Y254 BETWEEN FR 68-70 WAS CORRODED ON UPPER SURFACE.  R & R MAIN CABIN LT FLOOR SUPPORT IAW SRM 51-42-11/001.', 'CALA2026010712751', '01/06/2026', 'CALA', '1671');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('MAIN CABIN LT FLOOR SUPPORT Y512 BETWEEN FR 66-70 WAS CORRODED ON UPPER SURFACE.   R & R MAIN CABIN LT FLOOR SUPPORT IAW SRM 51-42-11/001.', 'CALA2026010712752', '01/06/2026', 'CALA', '1671');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('MAIN CABIN RT FLOOR SUPPORT, Y-765 BETWEEN FR 66-68 WAS CORRODED ON UPPER SURFACE.   R & R THE RT FLOOR SUPPORT IAW SRM 51-42-11/001.', 'CALA2026010712753', '01/06/2026', 'CALA', '1671');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('MAIN CABIN RT FLOOR SUPPORT Y-512 BETWEEN FR 68-70 WAS CORRODED ON UPPER SURFACE.  R & R THE RT FLOOR SUPPORT IAW SRM 51-42-11/001.', 'CALA2026010712754', '01/06/2026', 'CALA', '1671');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('RIGHT WING LOWER SKIN BTWN RIBS 19-20 ON S9R AROUND THE OTBD MOST FASTENER CRACKED,  CRACK LENGTH .250".   REPAIRED THE RT WING OTBD LOWER SKIN PANEL IAW EC/RA 5725-01166 AND ESR-WI : 2024055-5-13318.', 'CALA2026010712755', '01/06/2026', 'CALA', '28773');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('EMERGENCY LIGHT AMBER EICAS MESSAGE PRESENT.   PERFORMED EMERGENCY LIGHT QUICK BITE TEST & IT FAILED WITH MSG 33-11729-CLASS 29, WELS CONTROL UNIT LAMP DRIVER PWR CIRCUIT FAILED. EMERGENCY LIGHTS AT SEAT ROWS  48 TO 52 ARE INOPERATIVE. SWAPPED WELS CONTROL UNIT 29 & 27. FAULT WENT AWAY & ALL LIGHTS WERE OPS AND QUICK BITE TEST PASSED.  RETURNED CONTROL UNITS TO ORIGINAL LOCATIONS & FAULT RETURNED. REPLACED WELS CONTROL UNIT 29. LOADED CORRECT SOFTWARE AND PERFORMED OPS CHECK. OPS CHECK FAILED AND FAULT REMAINED.  LET WELS BATTERIES CHARGE, PERFORMED FULL GROUND TEST BITE TEST IAW 33-51-00-07A-343A-A. TEST PASSED. PERFORMED OPS CHECK OF LIGHTS AND ALL PREVIOUSLY AFFECTED LIGHTS ROWS 48-52 ARE NOW OPS & FAULT IS NO LONGER ACTIVE. IAW AMM 33-51-07-01A-720A-A & FIM 33-50-F1-E9A-421A.', 'CALA2026010712756', '01/06/2026', 'CALA', '34829');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('ENG 2 LAGS BY 10 SECS WHEN SPOOLING TO 40 PCT N1. ABOVE 40PCT IT  ACCELERATES NORMALLY INFO FROM FLIGHT CREW.  ON DESCENT N1 WOULD NOT GO ABOVE 29%, T/O AND CRUISE WAS NORMAL.  ENGINE WAS NOT SHUT DOWN BUT FLOWN AT REDUCED THRUST , MAY HAVE HEARD A STALL BUT UNSURE. NO ENGINE FLUCTUATIONS CHECKED EXCEEDANCE PAGE PER AMM 71-00-00-740-801-F00.   NO EXCEEDANCE NOTED.   CREW REPORTS DURING TAXI ENGINE LAGGING 10 SECONDS BEHIND #2 UP TO 40%. ABOVE 40% OPS NORMAL. ON DECENT ENGINE WOULD NOT COME ABOVE 29%. BORO REQUIRED DUE TO POSSIBLE STALL. REF 71-00-00-210-801-F00 FOR INSPECTION. FLAGGED SDR. UPDATED SRD. DUE TO #2 ENGINE BEING REMOVED AND REPLACED, DISCREPANCY HAS BEEN TRANSFERRED TO AC 8803 REF LP:7521707', 'CALA2026010712757', '01/05/2026', 'CALA', '30463');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('TAKEOFF REJECTED AT 50KTS DUE TO BRAKE SYSTEM 2 FAULT. BRAKE TEMPS ABOUT 300 DEGREES.  PERFORM CHECKS OF TIRES AND BRAKES AND ENSURE NO ISSUES NOTED. LOW SPEED REJECTED TAKEOFF BY CREW. BRAKES TEMPS REMAINED IN NORMAL RANGE PERFORMED CHECK OF TIRES AND BRAKES. NO DEFECTS NOTED PER AMM 32-42-00.', 'CALA2026010712787', '01/05/2026', 'CALA', '1266');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('SHORT FINAL SMELLED SMOK E. AFTER LANDING ECAMS AIR PACK 1 OVERHEAT AND SMOKE DET FAULT. CREW DEBRIEF AND SMOKE.   PER CP SMELL WAS DETECTED IN FLIGHT DECK WHICH THEY TOUGHT WAS SOMETHING BURNING IN AN OVEN.  LT PACK SHUT DOWN AND FAULT APPEATED. NO SMELL DETECTED BY FAS IN FORWARD CABIN.  SLIGHT SMELL DETECTED BY AFT FA FOR A FEW SECONDS WHICH MAY BE UNRELATED.  PACK ONE INOP AND HAS HISTORY. MEL 2152Y ITEM REJECTED. NEEDS TSM FOR CABIN ODOR PERFORMED. ITEM LOCKED TO CONFIRM FINDINGS. PERFORMED CABIN TEMP CONTROLLER OPS CHECK AND CABIN PRESSURE CONTROLLER OPS CHECKS. NO FAULTS NOTED REF AMM 21-63-00 AND AMM 21-31-00 REPLACED PACK OUTLET TEMPERATURE SENSOR (13HH) AS PRECAUTIONARY REF AMM 21-61-15/401. REQUIRES OPS. CHECK PER AMM 21-61-15-400-001-A FOUND PACK 1 ACM HAS NO AIRFLOW AT PACK 1 RAM-AIR OUTLET (SEIZED). REMOVED ACM REF AMM 21-52-21-000-001-A.  RAN PACKS FOR 1 HOUR COULD NOT DUPLICATE SMELL SMOKE. OPS CHECK GOOD NO LEAK FOUND REF AMM 21-52-21, CABIN TEMP TEST PASSED', 'CALA2026010612722', '01/04/2026', 'CALA', '1586');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AFTER STARTING APU & DISCONNECTING GROUND POWER, CREW & PAX SAW & SMELLED SMOKE. WAS WHITE & HAD A BURNING ELECT ODOR. APU SHUTDOWN AUTOMATICALLY & CREW POWERED DOWN ADDITIONAL SYS.  PERFORMED APU MAGNETIC CHIP DETECTOR INSP,  FOUND METAL ON COMPRESSION BEARING & DRAIN CHIP DETECTOR.  REMOVED APU IAW AMM 49-11-01-004-001. INSTALLED APU UP TO & INCLUDING STEP F(43) IAW AMM 49-11-01-404-246.  C/W RII REQUIREMENTS FOR INSTALLATION  OF APU UP TO & INCLUDING STEP F(43) IAW AMM 49-11-01-404-246.  PERFORMED APU INSTALLATION FROM STEP F(43) IAW AMM 49-11-01-404-246 TO COMPLETION. PERFORMED OPS & LEAK CHKD IAW AMM 49-11-00-802-001. NO LEAKS OR FAULTS NOTED. OK TO CONTINUE C/W RII INSP OF APU OPS. & LEAK CHKD GOOD.', 'CALA2026010612723', '01/05/2026', 'CALA', '30354');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('COCKPIT FUMES SMELLED STRONGLY OF DIRTY SOCK TYPE ODOR. BOTH ENGINES SHOWING OIL QTY 24/24 BOTH ENGINES WERE RUN WITH CREW IN FLIGHT DECK, NO EVIDENCE OF BAD OR CHEMICAL ODOR DURING PACKS OPERATION WITH RECIRC FANS ON AND OFF, FLIGHT DECK, E/E AND A/C BAYS WERE INSPECTED NO EVIDENCE OF BURNING OR DAMAGE EQUIPMENT NOTED, WITH APU RUNNING  AND PACKS ON WITH RECIRC FANS ON AND OFF NO EVIDENCE OF BAD ODOR NOTED FOLLOWING AMM 05-51-58-800-801-C3. ALL ENGINE PARAMETERS OK SMOKE/ODOR IN THE FLIGHT DECK - CONDITIONAL INSPECTION PERFORMED IAW AMM 05-51-58-800-801-C3, ACFT BACK TO SERVICE.', 'CALA2026010712724', '01/05/2026', 'CALA', '26929');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('SMOKE CLASS 2 MSG. CREW STATES NO SMOKE OR ODOR PRESENT IN CABIN. PERFORMED CFDS TEST OF SMOKE SYSTEM IN REF TO AMM 26-10-00-740-801-A, CHECK OKAY. NO FAULT ON LOWER ECAM.', 'CALA2026010712725', '01/05/2026', 'CALA', '12947');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FLIGHT ATTENDANT REPORTE BURNING RUBBER ODOR AFT GALLEY.  PERFORMED SMOKE/ ODOR IN FLIGHT DECK/ CABIN CONDITIONAL INSPECTION TASK O5-51-26-800-801-C NO FOUL ODOR NOTICE AIRCRAFT BACK TO SERVICE.', 'CALA2026010712726', '01/06/2026', 'CALA', '31582');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('EMERGENCY LIGHTS - OPERATIONAL CHECK EMERGENCY LIGHTS OPERATIONAL CHECK - EMERGENCY LIGHTS SEAT ROWS 8-14 INOP. REPLACED EMERGENCY LIGHT BATTERY SUPPLY M2505 PER AMM TASK 33-51-06-960-805. OPERATIONAL TEST GOOD.', 'CALA2026010712727', '01/06/2026', 'CALA', '31646');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('BEFORE DEP EICAS STAT MSG DOOR EPAS SENSOR L2 DOOR EPAS MODULE 2L AND DOOR ENTRY IND 2L DISPLAYED MM42-02474 RDC 15 GROUND TEST BUT STILL ACTIVE AFTER THAT EMER PWR ASSIST SYS CONNECTOR PLUG CLEANED AND TEST PASSED MSG CLEARED AND FAULT NOT ACTIVE', 'CALA2026010712728', '01/05/2026', 'CALA', '68622');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('DOOR 4L EMER LIGHT BATTERY M33407 CAPACITY CHECK FAIL.  DOOR 4L EMER LT BATTERY M33407 REPLACE AND TEST NORMAL IAW AMM 33-51-06.', 'CALA2026010712729', '01/07/2026', 'CALA', '28678');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('DOOR L3 EMER LIGHT BATTERY M33400 CAPACITY CHECK FAIL.  DOOR L3 EMER LT BATTERY M33400 REPLACED AND TEST NORMAL IAW AMM 33-51-06.', 'CALA2026010712730', '01/07/2026', 'CALA', '28678');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('R1 DOOR EXT EMERGENCY LIGHT FOUND DIM.  R1 DOOR EXT EMERGENCY LIGHT LAMP AND BATTERY CHARGER REPLACED AND TESTED NORMAL IAW AMM 33-51-05 AND AMM 3 3-51-06.', 'CALA2026010712731', '01/07/2026', 'CALA', '28678');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('L3 DOOR EMERGENCY LIGHT BATTERY M33405 CAPACITY CHECK FAILED.  THE BATTERY M33405 WAS REPLACED AND TESTED NORMAL IAW AMM 33-51-06.', 'CALA2026010712732', '01/07/2026', 'CALA', '28678');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('SMOKE LAVATORY SMOKE 1 HOUR PRIOR TO LANDING. NO SIGN OF SMOKE OR FIRE IN ANY LAVATORY. GROUNDED - YES. RESET CIDS SDF AND PERFORMED OPS TEST OF ALL LAVATORY SMOKE DETECTION SYSTEMS PER AMM 26-17-00. OPS TEST OK. NO FAULTS NOTED. OK FOR SVC.', 'ASAA2026010262645', '01/02/2026', 'ASAA', '09127');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FLOOR LIGHTING IN FWD GALLEY UNDER GALEY CART DO NOT ILLUMINATE. GROUNDED - YES. INSTALLED FLOOR LIGHTING IN FWD GALLEY UNDER CARTS PER AMM 33-51-21-400-801-A OPS CHECK OK. OK FOR SVC.', 'ASAA2026010362669', '01/03/2026', 'ASAA', '1672');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AIRCRAFT IN BASE MAINTENANCE: R/H OVERWING EMERGENCY EXIT LIGHTS INOP. MAINTENANCE REPLACED CABIN EMERGENCY POWER SUPPLY UNIT IAW AMM 33-51-38. OPS CHECK GOOD. SEE FCXP N/R 26L00005005/007 S/N 181.', 'AALA202601061032', '01/05/2026', 'AALA', '1043');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AIRCRAFT IN BASE MAINTENANCE: R/H OVERWING EMERGENCY EXIT LIGHTS INOP. MAINTENANCE REPLACED EPSU 12WL IAW AMM 33-51-38.', 'AALA202601067854', '01/05/2026', 'AALA', '1043');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AIRCRAFT WAS NOT GROUNDED: WHILE ACCOMPLISHING PS CHECK FOUND INTERIOR EMERGENCY LIGHTS INOP AT SEATS 3D,4D,5D,13D,14D,15D,13H,14H,15H,17D,18D,19D,17H,18H AND 19H. MAINTENANCE FOUND CONNECTOR DISCOUNTECTED AND RECONNECTED ALL LIGHTS OPS NORMAL PER AMM 33-51-00.', 'AALA202601060546', '01/05/2026', 'AALA', '31479');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FLT # 223 JFK-LAX (ETOPS). CLASS II MSG ENG 1 FADEC.; RESET ENG 1 FADEC IAW AMM 73-22-00-710-040. NO CLASS II MSG ON ECAM. OK FOR SVC."', 'YENA2026010700017', '01/06/2026', 'YENA', '11336');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AIRCRAFT WAS GROUNDED: 2L SLIDE DISARMED DURING FLIGHT. HANDLE IS DOWN BUT WILL NOT STAY IN THE ARMED POSITION. MAINTENANCE REINSTALLED SLIDE INDICATOR SWITCH AND ADJUSTED PER AMM 52-73-11 ALSO HANDLE OPERATION FOUND SATISFACTORY.', 'AALA202601065119', '01/05/2026', 'AALA', '1371');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FLT 301 FLL-LAX (ETOPS). FWD CABIN TEMP CONTROLABLE TURNED TO MAX HEAT AND TEMP WOULD NOT MOVE OFF 60 DEGREES AFT CABIN TOO HOT AT 72 WON`T COOL DOWN.  ACCOMPLSIHED CABIN TEMP CONT TEST IAW 21-63-00 OPS CK NORMAL, CABIN TEMPS RESPOND NORMAL, WITH HOT AIR VALVE, ON.  RECLASSIFIED MEL RELATED TO THIS ISSUE, REF LOG PG 4430994.', 'YENA2026010700018', '01/06/2026', 'YENA', '11397');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AIRCRAFT IN BASE MAINTENANCE: BROKEN PLATE EMERGENCY EXIT DOOR 843 IN PASSENGER CABIN. MAINTENANCE REPLACED HATCH CONTROL HANDLE PLATE ON EMERGENCY EXIT DOOR 843 IN PASSENGER CABIN IAW AMM 52-21-11-000-002-A STEP 4.A(1) ITEM (D),(E) AND AMM 52-21-11-400-002-A STEP 4.A (5) AND STEP 4.B (1) ITEM (A) THRU (D) EXCEPT ITEM (B).', 'AALA202601066090', '01/05/2026', 'AALA', '1764');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FLT # 1189 JFK-SAN (ETOPS).   ENGINE NR 2 HIGH VIBRATION ECAM ON CLB OUT OF 20,000. IAW CREW LASTED BRIEFLY - NO VIBRATION EVENT REST OF FLIGHT ACCOMPLISHED TSM 71-00-00.  NO DEFECTS NOTED ACFT OK FOR FLIGHT.', 'YENA2026010700020', '01/07/2026', 'YENA', '11838');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('CABIN TEMP EXCESSIVE (38C)  FOUND MAINT MSG 21304, FLIGHT DECK TRIM AIR VALVE DEFECTIVE. R & R F/D TRIM AIR VALVE AND OPS CHECK OK IAW AMM 21-61-10-401, AIPC 21-61-10-08 & FIM TASK 21-61-01-810-819.', 'UIEA2026010600004', '01/06/2026', 'UIEA', '37565');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('OVERHEAD EMERGENCY LIGHT BY ROW 16 INOPERATIVE.   R & R EMERGENCY LIGHT POWER UNIT NR 3 IAW AMM 33-50-01.OPS CHKD GOOD.', 'SIMA20260106001', '01/06/2026', 'SIMA', '17000630');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('THIS IS A SUPPLEMENTAL CORRECTIVE ACTION FOR ROW 1 & 2 DF EMERGENCY PHOTOLUMINESCENT STRIP INOP. ITEM DEFERRED PER MEL 33-32. AUTH# 010128-C EXP 01/13/2026. RAR PHOTOLUMINESCENT STRIP AT ROW 1FD IAW AMM 33-50-21. MEL RESTORED.', 'SIMA202601072001', '01/02/2026', 'SIMA', '17000529');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('L2 EXTERIOR SLIDE EMERGENCY LIGHT INOPERATIVE.  FOUND FUSE IN AFT LT POWER SUPPLY INOPERATIVE.', 'SCNA20260107014', '01/06/2026', 'SCNA', '40865');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('ROW 6ABC AREA EMERGENCY LIGHT INOPERATIVE.  REMOVED AND REPLACED ROW 6ABC AREA EMERGENCY LIGHT LAMP IAW AMM 33-51-03-960-801, OPS CHECKED GOOD.', 'SCNA20260107015', '01/06/2026', 'SCNA', '40865');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('RBL 12. COCKPIT FLOORBEAM PREVIOUS REPAIR IS CRACKED AT BS 280. .REPAIRED RBL 12 COCKPIT FLOORBEAM AT BS 280 IAW SRM 53-11-43-201-003-A01.', 'REXA2025010701080', '01/07/2026', 'REXA', '15197');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('EMERGENCY LIGHT GUARD/SPRING STICKS DISARMING LIGHTS. CYCLED SWITCH MULTIPLE TIMES, FOUND NO DEFECTS. SWITCH GUARD SEATS NORMALLY. OPERATIONAL CHECK IN ACCORDANCE WITH B767 AMM 33-51-00 NOTED NO FAULTS.', 'IXXA202601060002', '01/06/2026', 'IXXA', '24632');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('EMERGENCY LIGHTS TURNED ON IN FLIGHT, PULSING ON AND OFF IN RANDOM INTERVALS. UPON LANDING, LIGHTS STAYED ON, BUT WOULD NOT TURN OFF IN THE ARM POSITION', 'DXTA2026010706440', '01/04/2026', 'DXTA', '50500777');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AT 31000'' WE NOTICED A FURLING HAZE IN THE CABIN. IT DID NOT SMELL SMOKY BUT RESEMBLED A PROFESSIONAL STERILE SMELL.  CALLED FODM AND THE HAZE DISSIPATED. HE CONTACTED MX MGR AND WAS DIRECTED TO DIVERT TO KFLL AS THEY FELT THE DUCTS NEEDED MORE PURGING FROM THE PREVIOUS SMOKE EVENTS.  IAW EMB CC RECOMMENDATIONS C/W FIM 21-20-00-810-801-A,  SMOKE/ABNORMAL ODOR IN COCKPIT WITH NO NFF. INTERROGATED CMC FOR ANY UNUSUAL FUALT HISTORY WITH.   GAINED ACCESS TO BOTH PRSOV''S, ECS VALVES, VCS, & AFT CABIN BLEED DUCTS & ACCOMPLISHED A GVI WITH NFF. C/W LMM 72-00-01-810-829, HIGH OIL CONSUMPTION ON BOTH ENGS WITH NO DEFECTS NOTED.  NO OIL OR LEAKS NOTED AT ANY DRAINS OR ACROSS ENG ASSYS, NO UNUSUAL ODORS NOTED IN CABIN DURING THE RUNS,  CC ADVISED TO RELEASE AND MONITOR THE ACFT NO DEFECTS NOTED AT THIS TIME.', 'DXTA2026010706438', '01/04/2026', 'DXTA', '50500328');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FLT CREW REPORTED DOOR OPEN CAS, LINXUS SHOWS CABIN DOOR OPEN FAULT  ID 2230 AND CHECK DOOR FAULT  ID 2265.   DOWNLOADED AND REVIEWED ARES DATA TO CONFIRM THE DOOR IN-FRAME AFT PROX SWITCH / SC002 WAS INDICATING DOOR OPEN IN FLT. THE WIRING TO THE PCB HAS CONTINUITY AND THE RIGGING OF THE DOOR WAS FOUND TO BE GOOD. REMOVED DOOR IN-FRAME AFT PROX SWITCH SC002 AND INSTALLED NEW PROX SWITCH S2800-1257 IAW AMM 52-70-25 POST MX / CHECKS GOOD NO DEFECTS NOTED.', 'DXTA2026010706436', '01/04/2026', 'DXTA', '7000095');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('RIGHT BRAKE WAS GRABBING ON TAXI OUT. BRAKE GRABBED AT DIFFRENT TAXI SPEEDS AND WHEN TURNING TO THE RIGHT AND LEFT. AND GRABBING SOUND CAN BE HEARD. CORRECTIVE ACTION: TAXIED AIRCRAFT ON RAMP, TAXI WAY AND AT MODERATE SPEED ON THE RUNWAY FOR 10 MINUTES. LEFT AND RIGHT BRAKES PERFORMED SMOOTHLY WITH NO GRABBING OR OTHER ABNORMALITIES. BRAKES ALSO FUNCTION PROPERLY DURING RAPID DECELERATION AND STEERING BY BRAKE.  PARKING BRAKE HOLDS ON ENGINE RUN. HYDRAULIC ACCUMULATOR IS SERVICED PER PLACARD. VISUAL EXAMINATION OF BRAKES AND PLUMBING SHOW NO DEFECTS.  BRAKE PIN WEAR IS LIKE NEW CONDITION.  EMBRAER CONTACT CENTER AGREED THAT THIS COULD BE AN OCCURRENCE WHERE THE PLANE NEEDED A POWER CYCLE FOR THE SYSTEM TO RESET..', 'DXTA2026010706430', '01/04/2026', 'DXTA', '50500887');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AFTER TAKEOFF AND DURING CLIMB OUT THE ANTI-ICE SYSTEMS WERE SELECTED ON (IN ICING CONDITIONS).  THE CYAN "L COWL A/ICE FAULT" CAS CAME ON.  CHECKLIST PROCEDURES WERE NOTED.  THE ANTI-ICE BLEED SYNOPTIC SHOWED THE LEFT ENGINE ANTI-ICE BLEED VALVE IN AMBER WHILE THE COWL INSELF WAS DEPICTED GREEN.  THE LEFT ENGINE ANTI-ICE SYSTEM WAS CYCLED SEVERAL TIMES, EACH TIME POSTING THE SAME CAS MESSAGE. CORRECTIVE ACTION: REMOVED AND REPLACED ANTI-ICE VALVE AND SHUTOFE, PERFORMED LEAK AND OPS CHECK-NO LBAKS, OPS CHECK GOOD. NO CAS MESSAGE DISPLAYED, REF BOMBARDIER GL-6000 AMM 30-21-01.', 'DXTA2026010706444', '01/05/2026', 'DXTA', '9649');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('DURING EXTERIOR PREFLIGHT LIGHT CHECK PUT THE EMERGENCY LIGHTS IN THE ON POSITION AND OBSERVED THE EMERGENCY LIGHTS FLASHING. SHUT POWER OFF TO AIRCRAFT AND TURNED EVERYTHING BACK ON AND OBSERVED THE EMERGENCY LIGHTS ON WITH THE SWITCH IN THE ARM POSITION.   PERFORMED FIM 33-50-00-810-802-A, FOUND NR 2 EMERGENCY BATTERY FAILED TO CHARGE. REMOVED AND REPLACED NR 2 EMERGENCY BATTERIES IAW AMM 33-52-01, OPS CHECK GOOD IAW AMM 33-52-00.  REMOVED NR 2 BATTERY  REPAIRED BATTERY INSP.', 'DXTA2026010706443', '01/05/2026', 'DXTA', '50500244');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('YELLOW BLEED 1 FAIL CAS WHILE WAITING FOR TAKEOFF. PERFORMED THE QRH PROCEDURE AND WAITED AN ADDITIONAL 15 MIN WITH THE SWITCH IN AUTO, CAS WOULD NOT CLEAR.   ARRIVED AT AIRCRAFT AND PERFORMED CMC DOWNLOAD, THEN REMOVED LT PRSOV ACCESS PANEL ON PYLON AND PHYSICALLY CHECKED VALVE. VALVE STICKS AND IS HARD TO MOVE: TROUBLESHOT USING FIM-36-11-00-810-809-A - FAILURE OF LH PRSOV AND REPLACED VALVE SUCCESSFULLY OPS CHECKED IAW PHENOM 300 AMM 36-11-01. AIRCRAFT RESTORED TO ORIGINAL CONFIGURATION.', 'DXTA2026010706447', '01/05/2026', 'DXTA', '50500385');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('BEFORE LANDING WE RECEIVED AMBER CAS MESSAGE AUTOBRAKE FAIL & ASSOCIATED INFO MESSAGE 32 BRAKE - PRESS TRANSDUCER INOP WITH TWO ASSOCIATED MAINTENANCE MESSAGES ABOUT LEFT OUTBOARD AND RIGHT OUTBOARD TRANSDUCERS BEING INOP. CORRECTIVE ACTION: RECIEVED MODIFIED BRAKE CONTROL UNIT (PN: 90008495-3, SN: JAN20-5437). GAINED ACCESS TO AIRCRAFT AND REMOVED RH KIDNEY PANEL FOR ACCESS TO BCU. REMOVED AND REPLACED BRAKE CONTROL UNIT IAW GL7500 AMP REF. 32-43-01. PERFORMED OPERATIONAL TEST OF THE BRAKE CONTROL UNIT IAW GL7500 AMP REF. 32-43-01, OPS CHECK GOOD. CLOSED RH KIDNEY AND AVIONCS BELLY PANEL. RETURNED AIRCRAFT BACK TO NORMAL CONFIG.PN OFF: 90008495-3 SN OFF: MAY23-5817 PN ON: 90008495-3 SN ON: JAN20-5437', 'DXTA2026010706455', '01/05/2026', 'DXTA', '70190');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('R/H FWD HORIZONTAL STABILIZER LOWER SPAR CAP FOUND CRACKED INBOARD OF FINLET ATTACH BRACKET  NDT SERVICES FOR RH HORIZONTAL STABILIZER LOWER SPAR CAP CRACK- INSPECTION OF CUT IN SPAR MADE DURING REPAIR. REFER TO 250031-28 FOR ORIGINAL REPAIR RD215-55-47.  R/H LOWER SPAR CAP HFEC INSPECTION C/O BY APEX INSPECTIONS ON ATTACHED APEX INSP. WO#20251104JR2 IAW DHC RD215-55-47ISSUE 1 GENERAL NOTE 8. NO DEFECTS NOTED', '4GIA202601060001', '01/06/2026', '4GIA', '1089');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AIRCRAFT IN BASE MAINTENANCE: BROKEN PLATE EMERGENCY EXIT DOOR 833 IN PASSENGER CABIN. MAINTENANCE REPLACED HATCH CONTROL HANDLE PLATE ON EMERGENCY EXIT DOOR 833 IN PASSENGER CABIN IAW AMM 52-21-11-000-002-A STEP 4.A(1) ITEM (D),(E) AND AMM 52-21-11-400-002-A STEP 4.A (5) AND STEP 4.B (1) ITEM (A) THRU (D) EXCEPT ITEM (B).', 'AALA202601069362', '01/05/2026', 'AALA', '1764');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AIRCRAFT WAS GROUNDED: REPEATED FUMES IN THE COCKPIT. **SUPPLEMENTAL REPORT FOR (AALA202601052621): SUBMITTED 01/05/2025 BY DFW: ACCOMPLISHED TROUBLESHOOTING IAW JC 08L00021001 AND FOUND DEICING FLUID NEAR APU INLET ACCOMPLISHED PROCEDURES IN JOB CARD TO REMOVE SMELL, NO FUMES NOTED AFTERWARDS**(CLOSED).', 'AALA202601062621', '01/03/2026', 'AALA', '33330');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('ANTI-SKID FAILURE ON TAXI', '2026FA0000005', '01/04/2026', '', '525B0217');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('DURING POST FLIGHT WALK AROUND FOUND FUEL LEAKING FROM LEFT WING AFT SPAR FWD OF LMLG, SHUT DOWN THE  APU AND FUEL STOPPED LEAKING. VERIFIED FUEL LEAK AT APU FUEL SHUTOFF VALVE V96 AND THAT WITH FUEL PUMPS ON AND APU OFF "FSV  CLOSED" THE FUEL HAS STOPPED LEAKING.  APPLIED MEL TO INOP APU FUEL VALVE CLOSED.  REMOVED AND REPLACED APU FUEL SHUTOFF VALVE ACTUATOR REF AMM 28-25-02-4. OPS AND LEAK CHECKED GOOD. THIS CLEARS MEL. A/C OK FOR SERVICE.', 'FDEA202601060006', '01/06/2026', 'FDEA', '61205');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('RH LOBE INTERIOR BETWEEN BS 1720 AND STR 17 HAS CREASE BEAM WITH CRACK 2 INCH   APROX. ACCOMPLISHED REPAIR ON ADDITIONAL DAMAGE FOUND: CRACK IN THE HOLE AT AFT PRESSURE   BULKHEAD STA 1720 PER FEDEX E.A.#: F-5310-T0385818 P1 WITH TITLE: FUSELAGE - MAINFRAME -   BS 1720 AFT PRESSURE BULKHEAD - HOLE FOUND WITH CRACK INDICATION AT S-17R AND   REPAIR ON CREASE BEAM OUTER CHORD WITH CRACK STA 1713, STR-17R WAS ACCOMPLISHED   PER FEDEX E.A.#: F-5310-T0385818 P1 WITH TITLE: FUSELAGE - MAINFRAME - R4 DOOR LOWER   SILL / CREASE BEAM - OUTER CHORD ORIZONTAL FLANGE CRACK AT STA 1713, S-17R', 'FDEA202601060007', '01/06/2026', 'FDEA', '23895');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('ENG. #2 NACELLE STRUT AFT ACCESS PANEL 443LL INSIDE SKIN AREA IS WITH CORROSION AREA WITH CORROSION AT ENG. #2 NACELLE STRUT AFT ACCESS PANEL 443LL INSIDE SKIN AREA   WAS REPAIRED PER FEDEX E.A. #: F-5430-T0385801 P1 WITH TITLE: NACELLES / PYLONS - - SKIN /   PLATES / PANELS - #2 PYLON I/B SIDE SKIN PANEL CORROSION REPAIR AT PP STA 187.', 'FDEA202601060008', '01/06/2026', 'FDEA', '23895');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('DURING MX PRE-FLIGHT, FOUND L1 EMERGENCY EXIT SIGN  DIM.  AMM 33-51-01-2  FOUND L1 EMERGENCY EXIT SIGN HAS 7 BULBS OUT.  REMOVED AND REPLACED 7 FAULTY BULBS AS PER ABOVE    OPS CHECK GOOD.  A/C OK FOR SERVICE.', 'FDEA202601060009', '01/06/2026', 'FDEA', '24176');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('DURING MX PRE-FLIGHT, FOUND R1 EMERGENCY EXIT SIGN  DIM.   AMM: 33-51-01-2  FOUND R1 EMERGENCY EXIT SIGN HAS 9 BULBS OUT.  REMOVED AND REPLACED 9 FAULTY BULBS AS PER ABOVE  REF.  PART NUMBER 0L3071BPEGPL.  OPS CHECK GOOD.  A/C OK FOR SERVICE.', 'FDEA202601060010', '01/06/2026', 'FDEA', '24176');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('SHIP 649 4R DOOR SLIDE LOW PRESSURE. CORRECTIVE ACTION: REPLACED DOOR 4R SLIDE PER W/C 2566-9001-4R. (8145187)', 'DALA2026010700120', '01/06/2026', 'DALA', '24389');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('R1 DOOR SLIDE ARM LIGHT MISSING.   REPLACED SLIDE ARM LIGHT CAP ASSEMBLY. OPS CKS GOOD. REF AMM 52-11. (8079118)', 'DALA2026010700123', '01/05/2026', 'DALA', '26501');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('EMERGENCY EXIT LIGHTS ON SEATS 15 THRU 20 DEF ARE INOP.   REMOVED AND REPLACED LT PWR SUPPLY M11613 PER B757 AMM 3351, FOUND WIRE SHORT FROM CONNECTOR D11270 PIN 9 TO D4480 ON (L35) EMER SLIDE LT REF 757 WDM 33-51-21 GAINED ACCESS TO EMERGENCY LIGHTS IN FLOOR CHANNEL, @ ROW 20 RT FOUND EMERGENCY PATH WIRE SHORTING OUT TO FLOOR TRACK. REPAIRED WIRE REF 757 SWPM. RPLCD FUSES BOTH PWR SUPPLIES M11613 & M11612. ALL OPS CKS GOOD. (6581257)', 'DALA2026010700124', '01/06/2026', 'DALA', '32981');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('ON TAKEOFF ROLL AT APPORX. 130KTS, INTERMITTENT L AFT ENTRY EICAS MESSAGE. MTX NOTIFIED, INITIALS J.G. MESSAGE IS REPEAT WRITEUP. EICAS MSG CLEARED AFTER 2-3 SECONDS ON T/O ROLL.  FOUND 4L DOOR SENSOR S10097 OUT OF ADJUSTMENT. ADJUSTED DOOR SENSOR IAW B757 AMM 52-71. OPS CHK NML. (8374710)', 'DALA2026010700125', '01/06/2026', 'DALA', '26500');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('ATB/DE- DUE TO TRAILING EDGE FLAP ASYM MESSAGE.   REPLACED RIGHT FLAP POSITION TRANSMITTER.', 'DALA2026010700126', '01/06/2026', 'DALA', '24395');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('DURING MAINT. INSP. CARGO DET AIR STATUS MSG DISPLAYED AFTER PNEUMATICS ON.  DEFERRED IAW MEL 26-14-1. C/W MEL MTC PROCEDURE 26-14-1. REPETATIVE INSPECTION IAW MEL MTC PROCEDURE 26-14-1 REQUIRED W/ LOG ENTRY PRIOR TO EACH DEPARTURE. CODE 11. MBCB 1/16/25 A/C REMAINS ETOPS 180 PLACARD INSTALLED.    REMOVED #2 CARGO SMOKE DETECTOR BLOWER M719 IAW AMM 26-16-02. OPS CHECK GOOD. CARGO DET AIR MSG CLEARED. DI REMAINS OPEN PENDING REPLACMENT OF #1 CARGO SMOKE DETECTOR BLOWER. A/C VERIFIED ETOPS 180.    REPLACED #1 CARGO SMOKE DETECTOR BLOWER M718 IAW 26-16-02. OPS CHECK GOOD. CARGO DET AIR MSG CLEARED. AFT DET FAN MAIN MSG CLEARED. THIS CLEARS DI 69507. PLACARD REMOVED. NO REACTIVATION PROCEDURES REQUIRED.  A/C VERIFIED ETOPS 180.  AIRCRAFT RETURNED TO SERVICE.', 'ABXA20260106003', '01/06/2026', 'ABXA', '25575');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('MAIN CARGO FIRE EICAS MESSAGE/WARNING. LOOP 1.  DEFERRED MAIN CARGO LOOP 1 IAW ABX MEL 26-16-2-1.  MX MUST RE-INSPECT PRIOR TO EACH DEPARTURE. MX PROCEDUE C/W.  PLACARDS INSTALLED.  A/C REMAINS NO ETOPS.  AIRCRAFT RETURNED TO SERVICE.', 'ABXA20260106004', '01/06/2026', 'ABXA', '28098');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AIRCRAFT WAS GROUNDED: AN EMERGENCY WAS NOT DECLARED DUE TO: AFTER TAKEOFF RIGHT FUEL BYPASS LIGHT ILLUMINATED, FUEL WAS ONLY BEING FEED FROM THR RIGHT WING FUEL TANK. AIRCRAFT AIR INTERRUPTED BACK TO AND LANDED SAFELY AT CVG. REMOVED AND REPLACED FUEL FILTER (AALA202601064177) AND REMOVED AND REPLACED FUEL PRESSURE SWITCH (AALA202601060136). OPERATIONAL CHECK AND IDLE LEAK CHECKS GOOD. PERFORMED HIGH POWER TEST, PER AMM 71-00-00-700-813-F00. FUEL BYPASS LIGHT DID NOT ILLUMINATE DURING TEST. FUEL BURNED EVENLY FROM LEFT AND RIGHT TANKS.', 'AALA202601060136', '01/03/2026', 'AALA', '30082');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AIRCRAFT WAS GROUNDED: AN EMERGENCY WAS NOT DECLARED DUE TO: AFTER TAKEOFF RIGHT FUEL BYPASS LIGHT ILLUMINATED, FUEL WAS ONLY BEING FEED FROM THR RIGHT WING FUEL TANK. AIRCRAFT AIR INTERRUPTED BACK TO AND LANDED SAFELY AT CVG. REMOVED AND REPLACED FUEL FILTER (AALA202601064177) AND REMOVED AND REPLACED FUEL PRESSURE SWITCH (AALA202601060136). OPERATIONAL CHECK AND IDLE LEAK CHECKS GOOD. PERFORMED HIGH POWER TEST, PER AMM 71-00-00-700-813-F00. FUEL BYPASS LIGHT DID NOT ILLUMINATE DURING TEST. FUEL BURNED EVENLY FROM LEFT AND RIGHT TANKS.', 'AALA202601064177', '01/03/2026', 'AALA', '30082');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AIRCRAFT WAS NOT GROUNDED: LAVATORY-D DOOR HARD TO OPEN. INSTALLED MISSING SCREW FOR LAVATORY-D DOOR ROLLER. PER CMM 25-40-64.', 'AALA202601063248', '01/03/2026', 'AALA', '31215');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FOUND SEAT TRACK CORRODED AT BS 1351 RBL 88.50.   THE REWORKED AREA REPAIRED AS PER PRI631223 (1388318)', 'DALA2026010700129', '01/06/2026', 'DALA', '29711');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FOUND SEAT TRACK CORRODED AT STA 1219 TO STA 1241 RBL 88.50.   THE REWORKED AREA REPAIRED AS PER PRI631223-14 (1388333)', 'DALA2026010700130', '01/06/2026', 'DALA', '29711');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FOUND SEAT TRACK CORRODED AT STA 1307 TO STA 1329 RBL 88.50.   THE REWORKED AREA REPAIRED AS PER PRI631223 -14 REV.0. (1388354)', 'DALA2026010700131', '01/06/2026', 'DALA', '29711');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AIRCRAFT WAS NOT GROUNDED: FLIGHT ATTENDANTS REPORTS THE GIRT BAR ON THE FORWARD SERVICE DOOR STICKS IN THE HOOKS. LUBRICANTED R1 DOOR GIRT BAR SPRING CLIPS. PER AMM 25-66-01. OPERATIONAL CHECK GOOD.', 'AALA202601062271', '01/02/2026', 'AALA', '31250');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FCTL- MISSED APPROACH WITH GO AROUND INTO MAD DUE TO LE DISAGREE EICAS MESSAGE. CREW C/W QRH AND LANDED WITHOUT INCIDENT.   TS PER FIM AND OPS CK SYS. A/C RTS.(7573844)', 'DALA2026010700132', '01/04/2026', 'DALA', '29715');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('ATO- TO CONFIG / PARKING BRAKE WARNING MESSAGE 40 KNOT ABORT.   CLEANED PARKING BRAKE SWITCH AND PARKING BRAKE VALVE ELECTRICAL CONNECTOR.(8566902)', 'DALA2026010700133', '01/05/2026', 'DALA', '29699');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AIRCRAFT WAS GROUNDED: EMERGENCY POWER SUPPLY UNIT BATTERY EMERGENCY LIGHT FAULT. REMOVED AND REPLACED EMERGENCY POWER SUPPLY UNIT AND EMERGENCY POWER SUPPLY UNIT BATTERY AT L/H OVERWING EXIT PER AMM 33-51-38.', 'AALA202601079179', '01/05/2026', 'AALA', '1203');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('(LOG 7807161) EMER LIGHTS ABOVE SEAT 3,11, AND 15ABC AND L/H FWD EMER EXIT DOOR EXTERIOR LIGHT INOP.', 'DALA2026010700151', '01/05/2026', 'DALA', '31935');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AIRCRAFT WAS NOT GROUNDED: IN FLIGHT LEFT AFT FUEL PUMP LOW PRESSURE LIGHT DOES NOT ILLUMINATE WHEN PUMP TURNED OFF. **SUPPLEMENTAL REPORT FOR (AALA202601059132) SUBMITTED ON 1/5/2026 BY DFW: REPLACED NUMBER 1 TANK AFT LOW PRESSURE SWITCH. PER AMM 28-42-11**(CLOSED).', 'AALA202601074145', '01/01/2026', 'AALA', '29549');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('(LOG 1388946) CRACK FOUND ON FLOOR SUPPORT BETWEEN STA 312-328 LBL 45. REMOVED AND REPLACED FLOOR SUPPORT BETWEEN STA 312-328 LBL 45, WL 208 IAW B737 SRM 51-40-02-0G AND BOEING DWG. 141A5400 REV: -. H.', 'DALA2026010700152', '01/06/2026', 'DALA', '37288');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('(LOG 8501402) R1 DOOR OVERHEAD EMERGENCY EXIT LIGHT + ROWS 1,2,3, + 4 SEAT EMERGENCY EXIT LIGHTS INOP. REPLACED ASSOCIATED EMERGENCY LIGHTS BATTERY PACK PER B737 AMM 33-51. OPS CHECK GOOD.', 'DALA2026010700153', '01/07/2026', 'DALA', '32008');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('(LOG 8221259) 14D EMERGENCY AISLE LIGHT INOP. UPON INSPECTION FOUND LOOSE CONNECTOR OF ELECTRICAL HARNESS RESECURED CONNECTOR REF B737 AMM 20-10. EMERGENCY LIGHT OPS NML.', 'DALA2026010700154', '01/06/2026', 'DALA', '31946');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FCNT / DE- DECLARED AN EMERGENCY INTO SEA DUE TO FLAP ASYMMETRY.   REPLACED LEFT AND RIGHT FLAP POSITION TRANSMITTERS AND FLAP POSITION INDICATOR. FLAP OPS CHECKS NORMAL.', 'DALA2026010700155', '01/05/2026', 'DALA', '30345');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AIRCRAFT WAS GROUNDED: R1 DOOR SLIDE IS LOOSE AND PARTIALLY DEPLOYED. REMOVED AND REPLACED NEW R1 DOOR ESCAPE SLIDE. PER J/C 09L20025004.', 'AALA202601074174', '01/06/2026', 'AALA', '44459');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FUMES/FIRE - CREW REPORTED A BURNING SMELL IN CABIN DURING BOARDING. CORRECTIVE ACTION: FOUND PASSENGER BAG ON FIRE IN FWD CARGO. SAME REMOVED. R/R RECIRCULATION FILTERS. (L/P# 7699338)', 'DALA2026010700156', '01/03/2026', 'DALA', '55374');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('ON WALK AROUND FOUND THE RT WING MISSING THE ANTI ICE DUCT CLOSING PANEL. PERFORMED THE TIME LIMITED REPAIR PER ERA 631497-14 REV.ORIG SEC I. TERMINATING ACTION REQUIRE WITHIN 2 CYCLES. FROM FLIGHT# 496 STATION DFW DATE 04JAN2026. FWD TO MON. REQUIRE P/N C01625612-004 STOCK# 83-3600-3-0002 ASSOCIATED ER/A 14-631497 ADDED FOR AC 8139. INSTALLED RT WING ANTI ICE TELESCOPIC DUCT CLOSING PLATE PER A220 AMP 36-16. C/W ERA 631497-14 SECTION II: PERMANENT REPAIR. (LP# 7974888)', 'DALA2026010700157', '01/05/2026', 'DALA', '50058');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AIRCRAFT WAS GROUNDED: IN FLIGHT WHEN BALANCING FUEL THE RIGHT AFT MAIN FUEL PUMP LOW PRESSURE LIGHT DOES NOT ILLUMINATE. REMOVED AND REPLACED RIGHT HAND AFT MAIN PUMP LOW PRESSURE SWITCH. PER AMM 28-42-11. OPERATIONAL AND LEAK CHECK GOOD.', 'AALA202601070159', '01/06/2026', 'AALA', '29559');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AFT SIDE OF FRAME 60 BRACKET SEPARATED FROM FRAME AT P''3.   REPAIRED PER ERA 631298-14. (1389558)', 'DALA2026010700138', '01/07/2026', 'DALA', '2021');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FR60 SHEAR TIE CLIP BETWEEN STR4L AND 5L GOUGED IN 2 AREAS.   REPAIRED PER ERA 628335-14 REV O. (1388978)', 'DALA2026010700139', '01/06/2026', 'DALA', '0784');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AIRCRAFT WAS NOT GROUNDED: THE EMERGENCY EXIT PATHWAY FLOOR LIGHT AT SEAT 24C IS BROKEN AND HANGING BELOW THE SEAT BOTTOM TRIM, WITH WIRES EXPOSED. REPLACED SHROUD ASSEMBLY BELOW SEAT 24C EMERGENCY EXIT PATHWAY LIGHT. PER AMM 33-51-11.', 'AALA202601075684', '01/06/2026', 'AALA', '29511');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FORWARD SIDE OF FRAME 60 TOOLING DAMAGE ON BRACKET AT AFT FASTENER HEAD @P''2.   REPAIRED PER ERA 631298-14 REV. ORIG. (1389855)', 'DALA2026010700140', '01/07/2026', 'DALA', '2021');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AIRCRAFT IN BASE MAINTENANCE: LEFT HAND OVERWING EXIT UPPER STOP PAD ON DOOR ROTATED OUT OF POSITION. REINSTALLED DOOR STOP BEARING PLATE ON LEFT HAND OVERWING EXIT DOOR. PER AMM 52-22-01.', 'AALA202601077042', '01/02/2026', 'AALA', '31218');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AFT SIDE OF FRAME 64 TOOLING DAMAGE ON FRAME AT P''2.   REPAIRED PER ERA 631298-14. (1389926)', 'DALA2026010700141', '01/07/2026', 'DALA', '2021');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AFT SIDE OF FRAME 60 TOOLING DAMAGE ON BRACKET @P1.   REPAIRED PER ERA 631298-14 REV. ORIG. (1388891)', 'DALA2026010700142', '01/06/2026', 'DALA', '2021');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AFT SIDE OF FRAME 60 TOOLING DAMAGE ON FRAME LOWER EDGE @P2.   REPAIRED PER ERA 631298-14 REV. ORIG. (1388910)', 'DALA2026010700143', '01/06/2026', 'DALA', '2021');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AIRCRAFT IN BASE MAINTENANCE: WORN STOP ON AFT SIDE OF FORWARD DOOR LEFT HAND EMERGENCY EXIT OVERWING DOOR. INSTALLED DOORSTOP BEARING PLATE ON LEFT HAND FORWARD DOOR AFT SIDE OVERWING EXIT DOOR. PER AMM 52-22-01.', 'AALA202601074945', '01/04/2026', 'AALA', '31218');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AFT SIDE OF FRAME 60 TOOLING DAMAGE ON BRACKET LOWER EDGE @P2.   REPAIRED PER ERA 631298-14 REV. ORIG. (1388916)', 'DALA2026010700144', '01/06/2026', 'DALA', '2021');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FORWARD SIDE OF FRAME 60 TOOLING DAMAGE ON BRACKET JUST BELOW CHANNEL AT P3.   REPAIRED PER ERA 631298-14 REV. ORIG. (1388998)', 'DALA2026010700145', '01/06/2026', 'DALA', '2021');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('TOOLING DAMAGE FWD SIDE LT FRAME 54 STR L7.   REPAIRED PER ERA 631298-14 REV. ORIG. (1389000)', 'DALA2026010700146', '01/06/2026', 'DALA', '2021');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AIRCRAFT IN BASE MAINTENANCE: L1 DOOR GIRT MATERIAL BECAME PULLED LOOSE AT BOTTOM AREA OF DOOR. RESECURED FORWARD LEFT ENTRY DOOR NUMBER 1 EMERGENCY SLIDE GIRT MATERIAL. PER AMM 25-66-01-401.', 'AALA202601075289', '01/02/2026', 'AALA', '31199');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FORWARD SIDE OF FR 64 AT STRINGERS 1R BRACKET ITEM #73 NOTED WITH TOOLING DAMAGE ON FWD VERTICAL EDGES.   REPAIRED PER A330 SRM 53-11-00. (1388678)', 'DALA2026010700147', '01/06/2026', 'DALA', '0784');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('SHIP 3312 TOOLING DAMAGE ON SHEAR TIE AT FRAME 60 FWD SIDE AT STRINGER 2L. CORRECTIVE ACTION: REPAIRED PER A330 SRM 53-11. (1388744)', 'DALA2026010700148', '01/06/2026', 'DALA', '0784');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('SHIP 3352 35B AISLE EMERGENCY LIGHT INOP. CORRECTIVE ACTION: REPAIRED WIRING PER A330 AMM 33-51. (7920418)', 'DALA2026010700149', '01/07/2026', 'DALA', '0614');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('SHIP 3352 33B AISLE EMERGENCY LIGHT INOP. CORRECTIVE ACTION: REPAIRED WIRING PER A330 AMM 33-51. (7920419)', 'DALA2026010700150', '01/07/2026', 'DALA', '0614');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AIRCRAFT IN BASE MAINTENANCE: RIGHT HAND OVERWING EXIT HAS DOOR STOP PAD ROTATED ON THE MOUNT OF THE DOOR. REINSTALLED DOOR STOP BEARING PLATE ON RIGHT HAND OVERWING EXIT DOOR. PER AMM 52-22-01.', 'AALA202601076883', '01/02/2026', 'AALA', '31218');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FOUND CABIN SEAT TRACK IB CHORD CORROSION AT STA 1480 RBL 54.75.   DAMAGE SEAT TRACK REMOVED FROM STA1427-STA1480 RBL54.75 AND REPAIRED AS PER B767-400 SRM53-00-52. (1380040)', 'DALA2026010700127', '01/01/2026', 'DALA', '29711');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('DURING SVC CHK FOUND 2L EXT EMERGENCY LIGHT INOP.   T/S PER WDM 33-51, FOUND FUSE #2 ON M738 POWER SUPPLY ASSY AT FAULT. R/R FUSE, OPS CHK GOOD PER B767-300 AMM 33-51. (8390727)', 'DALA2026010700128', '01/02/2026', 'DALA', '30198');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AIRCRAFT IN BASE MAINTENANCE: CABIN FLOORBOARD SUPPORT CRACKED AT BS 540 RBL 2. INSTALLED NEW ANGLE. PER AARD 51-00-05-1, AIPC 53-42-11-66 AND SRM 51-40-02', 'AALA202601073559', '01/03/2026', 'AALA', '31218');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FA REPORTS LIGHT FLASHING EXIT ROW 16ABC. GROUNDED - YES. (RESOLVED ON W/O: 2084861 TASKCARD: N/R-00001 ) REMOVED AND REPLACED OVERWING LIGHT ASSY IAW AMM 33-21-00-960-805, LOADED SOFTWARE IAW AMM 23-42-03-470-801.PERFORMED EMERGENCY LIGHT OPERATIONAL CHECK IAW AMM 33-51-00-710-801 AND EMERGENCY LIGHT OPS TEST IAW AMM 33-51-00-720-801, BOTH CHECK AND TEST PASSED. THIS CLEARS MEL 33-2A. PLACARD REMOVED. SEAMC BRIAN NOTIFIED.', 'ASAA2026010463545', '01/04/2026', 'ASAA', '64152');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FA REPORT L1 DOOR DIFFICULT TO OPEN. GROUNDED - YES. ACCOMPLISHED L1 SERVICE DOOR SYSTEM TEST OPEN/CLOSE TORQUE VALUES ARE IN W/N LIMITS- OPS CHECK GOOD IN REF. IN REF. AMM 52-41-00.', 'ASAA2026010563597', '01/05/2026', 'ASAA', '35191');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('1R DOOR DIFFICULT TO DISARM. GROUNDED - YES. FOUND DEBRIS ON LOWER DOOR FRAME, CLEANED AND LUBED. OPS TEST PER AMM 52-10-00-710-805-A. OPS TEST GOOD. OK FOR SVC.', 'ASAA2026010662710', '01/06/2026', 'ASAA', '1316');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('L1 DOOR ARMING/DISARMING LEVER DIFFICULT TO OPERATE. GROUNDED - YES. CLEANED UP 1L ARMING/DISARMING LEVER AND OPERATION NORMAL IAW AMM 52-11-00.', 'ASAA2026010662711', '01/06/2026', 'ASAA', '1565');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('(AIRCRAFT NOT GROUNDED) DIRTY SOCK SMELL FILLED CABIN DURING IDLE DESCENT. ODOR REPORTED BY ALL FLIGHT ATTENDANTS AND SOME PASSENGERS.  COMPLIED WITH T/C 21-000-002. THIS ACTION CLEARS MDDR 224997. REF LP 2163487 FOR COMPLETION REQUIREMENTS OF T/C 21-000-002. ODOR NO LONGER PRESENT IN CABIN WITH APU OPERATING. PER T/C 21-000-002, T/C 21-000-003 REQUIRES COMPLETION IN 10 CALLENDAR DAYS. REF. L/P 2163478 FOR ODOR EVENT IN FLT.', 'WX0A2026010732694', '01/06/2026', 'WX0A', '4508');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('(AIRCRAFT NOT GROUNDED) WHILE PERFORMING EPSU CAP TEST RECIVIED MAINTENANCE MESSAGE ""BAT/EPSU(13WL)AFT L.   REMOVED AND REPLACED EPSU BATTERY 13WL IAW AIRBUS AMM 33-51-38-000-002-A AND AMM 33-51-38-400-002-A, OPS CHECK GOOD.', 'WX0A2026010732695', '01/06/2026', 'WX0A', '4447');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('(AIRCRAFT GROUNDED) EPSU BATTERY 10WL FAILED EPSU BATTERY CAPACITY TEST.   R & R EPSU BATTERY 10WL IAW AMM 33-51-38-000-002-A / 400-002-A"', 'WX0A2026010732696', '01/07/2026', 'WX0A', '7913');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('DURING LIGHTNING STRIKE INSPECTION FOUND 1 BURNED RIVET ON FR24 1ST RIVET BELOW STR22L. BURN DAMAGE IS 3/8 L X 3/8 W X 0.073 D AND OUT OF LIMITS PER SRM 53-00-00 REPAIR 03.DAMAGE IS OUT OF LIMITS AND THE STRUCTURALLY SIGNIFICANT ITEM IS CLISSIFIED AS A MAJOR REPAIR.   (FILED OPEN)', 'SWIA2026010700006', '01/06/2026', 'SWIA', '17000410');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('IN ICING CONDITION RECIEVED ANTI ICE WING FAIL CAUTION. RAN QRH AND MESSAGE PERSISTED.  (FLIGHT 3792) OPEN', 'SWI2026F00045', '01/06/2026', 'SWIA', '17000192');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('OWE EMERGENCY LIGHTS INOPERATIVE.   REMOVED AND REPLACED EMERGENCY LIGHT BATTERY PACK REF AMM 33-51-06-960-806 AND OPS CHECK GOOD REF AMM 33-51-00-710-801.', 'SWAA2026010758020', '01/04/2026', 'SWAA', '42535');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('RIGHT WING NR 7 OTBD TRAILING EDGE FORWARD FLAP SUPPORT FAIRING CRACKED IN ZONE 2.   REMOVED & REPLACED RT NR 7 OTBD TRAILING EDGE FORWARD FLAP SUPPORT FAIRING IAW AMM 27-51-28.', 'SWAA2026010758235', '01/05/2026', 'SWAA', '32678');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('CEILING EMERGENCY LIGHT L01517 AFT OF MID02 LIFE RAFT IS INOPERATIVE.   REMOVED AND REPLACED CEILING EMERGENCY LIGHT L01517 AFT OF MID02 LIFE RAFT IAW AMM 33-51-03-960-802-MAX. OPS CHECKED GOOD.', 'SWAA2026010758277', '01/05/2026', 'SWAA', '67754');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AFT LT EMERGENCY EXIT LIGHTS INOPERATIVE.  R & R AFT LT EMERGENCY EXIT POWER SUPPLY CHARGER ASSY AND BATTERY PACK IAW AMM 33-51-06.', 'SWAA2026010759156', '01/04/2026', 'SWAA', '36976');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AFT LT EMERGENCY EXIT LIGHTS INOPERATIVE.   R & R AFT LT EMERGENCY EXIT POWER SUPPLY CHARGER ASSY AND BATTERY PACK IAW AMM 33-51-06.', 'SWAA2026010758066', '01/04/2026', 'SWAA', '36976');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('EMERGENCY LIGHTS INOPERATIVE.  R & R BATTERY PACK AT ROW 17 ABC AND ROW 11 DEF IAW AMM 33-51-06. OPS CHECKED GOOD.', 'SWAA2026010758008', '01/04/2026', 'SWAA', '29854');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('PER MOC DUE TO SRS REPORTS OF DOOR SLIDE BUSTLES NOT SECURED EXTERNAL GVI ONLY REPAIR AS REQUIRED.  PERFORMED GVI ON ALL 4 SLIDES ONLY L1 DOOR AFT GIRT BAR BRACKET HAD A BROKEN RIVET REPLACED BROKEN RIVET PER SRM 51-40-02', 'SWAA2026010758858', '01/06/2026', 'SWAA', '67486');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AFT FA FLASHLIGHT NOT BLINKING.  REMOVED AND REPLACED BATTERY. OPS CHECKED GOOD.', 'MASA2026010400105', '01/04/2026', 'MASA', '17000552');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AFT WET AREA CENTER SHEAR WEB BETWEEN FR86 - FR88 AND RBL11 - LBL11 CORRODED.  REPLACED.', 'JR2R20260107052', '01/07/2026', 'JR2R', '17000394');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FLIGHT 8737, ENROUTE GEG - YKM   AIR TURNBACK, DURING CRUISE, THE STAB DE-ICE FAIL ILLUMINATED. DUE TO ICING CONDITIONS, THE PILOT DECLARED AN EMERGENCY AND RETURNED TO GEG WITHOUT INCIDENT.   MAINTENANCE REMOVED THE EMPENNAGE PRESSURE SWITCH SV001 AND FOUND RESIDUAL MOISTURE WITHIN THE LINES. REMOVED THE WATER FROM THE SWITCH AND ASSOCIATED COMPONENTS AND REINSTALLED THE SWITCH. OPS CHECK GOOD.', 'COEA2026010702708', '01/06/2026', 'COEA', '0004');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AT CRUISE FLT AT FL380. L SIDE WINDOW HAD STARTED TO DELAMINATE THE HEATING ELEMENT. FOLLOWED QRH CHECKLIST & WINDOW WAS EXTREMELY HOT TO TOUCH AND APPROX 5IN AREA IS AFFECTED. UPON INSPECTION OF L2 WINDOW, REF AMM 56-11-00-206-068, FOUND BROWN COLORING, GROUPING OF BROWN BUBBLES, AND DELAMINATION ALONG THE BOTTOM AREA OF THE L2 WINDOW. ATTACHED PICTURES. ORDERED L2 WINDOW.  OPEN', 'IPXA2026010783023', '01/07/2026', 'IPXA', '25485');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('ON SATURDAY 1/3/2026, N198HB CYO198, DEPARTED KERI HEADING TO KECP. DURING CLIMB, THE PRESSURIZATION SYSTEM DUAL BLEED AIR WARNING LIGHTS ILLUMINATED. THE CAPTAIN DECIDED TO DIVERT/RETURN TO KERI. LOCAL MAINTENANCE WAS CALLED AND ENGINE RUNS WERE COMPLETED FOR A LEAK CHECK OF THE BLEED AIR SYSTEM. SECTIONS OF THE BLEED AIR TUBES IN THE TAIL SECTION WERE IDENTIFIED WITH THE TEMP SENSOR POSITIONED VERY CLOSE TO THE BLEED AIR TUBES. THE SENSOR SECTIONS WERE RE POSITIONED COMPARING PLACEMENT TO THE REST OF THE SYSTEM AND REFERENCING THE LEARJET M.M. ENGINE RUNS WERE COMPLETED AGAIN WITH NO ISSUES REPORTED. A TEST FLIGHT WILL BE COMPLETED BEFORE IT IS RETURNED TO SERVICE FOR FINAL DETERMINATION OF CONTINUING ISSUE.', 'G41A2026FA0000007', '01/03/2026', 'G41A', '60198');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('DURING MINOR PHASE INSPECTIONS, THE RH ENGINE OUTBOARD ENGINE MOUNT P/N: 5951048-2 WAS VISUALLY FOUND TO BE CRACKED. AFTER DEFECT WAS FOUND, ENGINE REMOVAL TOOK PLACE TO INSPECT THE REMAINING TWO ENGINE MOUNTS AND THE FWD. ENGINE TRUSS. NO VISUAL DEFECTS WERE NOTED AT THE TIME OF REMOVAL. EACH COMPONENT WAS SENT OUT TO BE SANDBLASTED AND NDI. NDI REPORT SHOWED THAT THE INBOARD ENGINE MOUNT P/N: 5951048-3 WAS ALSO CRACKED THE LENGTH OF THE WELD. THE FINAL REMAINING ENGINE MOUNT P/N: 5951048-1 HAD NO SIGNS OF CRACKS. LOG ENTRIES NOTE THAT ENGINES AND TRUSSES WERE REMOVED DURING THE PHASE 32 INSPECTIONS FOR NDI AND ALL THREE MOUNTS VISUALLY INSPECTED IN FEBRUARY 2019 WITH AN AIRCRAFT TOTAL TIME OF 7,519.6 AND NOT DUE AGAIN UNTIL 10,019.6 AIRCRAFT TOTAL TIME.', '2026FA0000006', '01/07/2026', '', '4250158');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('STAB TRIM RUNAWAY ON APPROACH / INTERROGATED MDC FOUND B1 CODE 007955 UNDER DIRECTION FROM MOC AND TROUBLESHOOTING IAW FIM 27-42-07-810-809-A01. REMOVED AND REPLACED MCU IAW AMM 27-42-07-000/400-801-A01. OPS CHECKS GOOD. MCU REMOVED  PN 7074-5 SN 1002', 'VNAA2026010811101', '01/06/2026', 'VNAA', '15387');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('ABOVE AISLE EMERGENCY LIGHTS INOP. AT ROW 5, 10, AND 14DEF.   REMOVED AND REPLACED BATTERY PACK AT ROW 11 IAW AMM 33-51-06 OPS CHECK GOOD. OK FOR SERVICE.', 'SCNA20260108016', '01/07/2026', 'SCNA', '39952');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('R1 DOOR EMERGENCY EXIT LIGHTS INOPERATIVE.   REMOVED FWD ENTRY LIGHT AND REMOVED BATTERY PACK AT M01674 IAW AMM 33-51-06. INSTALLED SERVICEABLE BATTERY PACK AT M01674 IAW AMM 33-51-06. PERFORMED SATISFACTORY OPS CHECK OF FWD BATTERY PACK AND R1 DOOR EMERGENCY EXIT LIGHTS IAW AMM 33-51-00.', 'SCNA20260108017', '01/07/2026', 'SCNA', '32409');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('UPON APPLICATION OF TAKEOFF POWER, A STRONG SMELL  OF WET/DIRTY SOCKS, ASSOCIATED WITH FUMES AND  BURNING OF TURBO OIL WAS PRESENT. THE SMELL FADED  WITH ALTITUDE AND WAS PRESENT AGAIN AFTER  DESCENDING THROUGH 14,000 FEET     PERFORMED GVI OF ENG NR 1 & 2, AND APU AND ALL  CHECKED GOOD WITH NO SIGNS OF ANY LEAKAGE. NO  HISTORY OF EXCESSIVE OIL CONSUMPTION ON ENGINES AND  APU. PERFORMED AC SYSTEM OIL SMOKE/FUME  CONTAMINATION REMOVAL, PURGE DUCT BURN OUT AND NO  SMOKE / ODOR NOTED.', 'FDEA202601070011', '01/07/2026', 'FDEA', '63105');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('MAIN CARGO FLOOR PANEL 242VFF HAS DAMAGE MARKED IN RED. FABRICATED NEW FLOOR PANEL 242VFF, MPN: 145T5876-114, RBL 74.25- RBL 86.25, STA 984.95-1087   IN REF. TO BOEING DWG 145T5876-114. SEE JPF FOR ALL THE WORK PERFORMED. THIS IS A   MAJOR REPAIR. INSTALLATION OF THIS PANEL WILL BE ACCOMPLISHED ON WO# 91550 SEQ# 114.', 'FDEA202601080012', '01/08/2026', 'FDEA', '43553');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('REPEAT WRITE-UP:  NR 2 PFD DISPLAYED ERRATIC AOA INDICATIONS.  ON TAKE-OFF AND INITIAL CLIMB OUT THE AOA WOULD DISPLAY RED AT 1.0 (FULL SCALE) AND THE LOW SPEED TAPE WOULD COME ALL THE WAY UP AND DISPLAY THE AIRSPEED RED. THIS ACTIVITY TAPERED OFF AND STOPPED AFTER CLIMBING ABOUT 3000''.  DURING CRUISE WITH NORMAL AOA AT 0.3, THE #2 PFD AOA WOULD OCCASIONALLY GO TO 0.0 FOR A FEW SECONDS.  ALL INDICATIONS ON THE NR 1 PFD WERE COMPLETELY NORMAL DURING ALL OF THIS.  NO STICK SHAKER OR AUDIBLE STALL WARNING CAME ON AT ALL.   REMOVED INOP AOA TRANSMITTER P/N: 856-0077:010 S/N: FK2281 AND REPLACED WITH CUSTOMER SUPPLIED NEW AOA TRANSMITTER P/N: 856-0077-010 S/N: FK2264 OPERATIONAL CHECK GOOD NO DEFECTS NOTED. REF: BOMBARDIER MM 34-24-07', 'DXTA2026010806473', '01/06/2026', 'DXTA', '6180');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('WHILE CLIMBING THROUGH FL340, RECEIVED PTRIM NML FAIL CAS MESSAGE. FOLLOWED QRH GUIDANCE. ACCOMPANIED WAS ALSO A GND SPLR FAIL MSG. CORRECTIVE ACTION: ARRIVED ONSITE, RECEIVED PART SHIPMENT AND GAINED ACCESS TO THE AIRCRAFT. REMOVED ACCESS PANELS AS REQUIRED TO FACILITATE FCE NR 2 REMOVAL. REMOVED ACCESS PANEL FOR FORWARD AILERON RIG PIN INSTALLATION AND INSTALLED RIG PIN. REMOVED SUSPECT INTERMITTENT FCE NR 2 AND INSTALLED RECEIVED REPAIRED UNIT. PERFORMED RIGGING, FOLLOW-ON AND OPS CHECKS WITH NO FURTHER DEFECTS NOTED. REMOVED RIG PIN FROM FORWARD AILERON QUADRANT AND CLOSED ALL PREVIOUSLY REMOVED PANELS. ALL WORK DONE WITH REFERENCE TO AMM 27-03-01.', 'DXTA2026010806460', '01/06/2026', 'DXTA', '50500402');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('IN A CLEAN CONFIGURATION, WITH FLAPS AND GEAR UP, AT FLIGHT LEVEL 410 AND A CRUISE POWER SETTING, WE RECEIVED AN AURAL HIGH-SPEED WARNING. THE AURAL WARNING LASTED APPROXIMATELY 15 SECONDS. AS SOON AS WE HEARD THE WARNING, THE THROTTLES WERE BROUGHT TO IDLE; HOWEVER, THE AIRCRAFT CONTINUED TO ACCELERATE. IN AN EFFORT TO SLOW THE AIRCRAFT, THE PILOT FLYING DEPLOYED THE SPEED BRAKES FOR APPROXIMATELY TEN SECONDS AT WHICH TIME THE ORAL WARNING SILENCED. UNFORTUNATELY, WE DO NOT REMEMBER THE INDICATED AIRSPEED, ONLY THE MACH NUMBER, WHICH INCREASED TO MACH 0.806.  TECHS PERFORMED THE OVERSPEED INSPECTION/CHECK. ALL 3 PHASES OF THE INSPECTION WERE PERFORMED. NO DEFECTS OR DISCREPANCIES RELATED TO AN OVERSPEED CONDITION ARE NOTED. ALL WORK PERFORMED PER AMM 05-50-04-200-801A', 'DXTA2026010806454', '01/05/2026', 'DXTA', '50500162');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('ON GEAR RETRACTION AS THE NLG ENTERED THE MLG WW COCKPIT CREW FELT & HEARD THE SPIN DOWN OF NOSE WHEEL THE TIME FRAME APPROXIMATELY A MINUTE.  IT WAS MUCH LOUDER THEN NORMAL & COULD FEEL EXCESSIVE VIBRATION  THROUGH PEDALS.  THIS IS A REPEAT WRITE UP.  AFTER PERFORMING THE TPC & NOTING NOSE TIRES WERE BOTH AT 163 PSI, AXLE JACKED NLG IAW MM 7-10- 07. PERFORMED A GVI OF NOSE WHEELS WITH NO OBVIOUS DEFECTS NOTED. PERFORMED REQUESTED SPIN-DOWN TEST  OF BOTH WHEELS.  REMOVED SUSPECTED FAULTY NR 1 NOSE WHEEL ASSY IAW MM 32-42-01. REMOVED SUSPECTED FAULTY NR 2 NOSE WHEEL ASSY IAW MM 32-42-01. DURING REMOVAL OF WHEELS, TECHS NOTED THE BREAK-AWAY TORQUES WERE 140 INCH IBS FOR THE NR 1 WHEEL, & 180 INCH LBS FOR THE NR 2 WHEEL. INSPECTED BEARINGS & NOTED GREASE APPEARED NORMAL IN COLOR & A SUFFICIENT AMOUNT PRESENT. CLEANED BEARINGS, BEARING SEALS, WHEELS, & AXLES WITH ONE DISCREPANCY NOTED; ONE GREASE SEAL, INBD SIDE NR 2 WHEEL, HAD A SMALL CUT.  PER MCC, THE LAST EVENT INVOLVED A RETORQUE AND WERE ADVISED THE BREAK-AWAY TORQUE AT THAT TIME WAS FOUND AT 500 INCH LBS FOR ONE OF THE WHEELS. THIS MAY HAVE DAMAGED THE WHEEL. PLEASE REPLACE THE WHEELS AT THIS TIME.  INSTALLED A REPAIRED NOSE WHEEL ASSY WITH TWO NEW BEARING SEALS, THE NR 1 POSITION IAW MM 32-42-01. INSTALLED AN OVERHAULED NOSE WHEEL ASSY WITH TWO NEW BEARING SEALS IN NR 2 POSITION IAW MM 32-42-01. VERIFIED A NORMAL SPIN DOWN OF BOTH WHEELS THAT WAS EQUAL WITH BOTH WHEELS. NO FURTHER ACTION IS REQUIRED.', 'DXTA2026010806446', '01/05/2026', 'DXTA', '6125');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('WHEN SETTING UP AIRCRAFT THE EMERG LIGHT ON MESSAGE DOESNT INITIALLY COME ON BUT AFTER A FEW MINUTES OF CHARGING THE LIGHT DOES COME ON COMPLETEING THE TEST.  IT APPEARS THAT ONE OF THE POWER PACKS  MAYBE LOSING THE CHARGE IF IT IS OFF FOR  AN EXTENDED. PERIOD OF TIME.  IT WAS CHECKED UPON LANDING AND WORKING FINE.   R & R NR 1 POWER SUPPLY & REPLACED WITH A NEW UNIT IAW AMM 33-53-09. OPS CHKD GOOD.  R & R NR 2 POWER SUPPLY & REPLACED WITH A TESTED UNIT IAW AMM 33-53-11. OPS CHKD GOOD.  R & R NR 3 POWER SUPPLY & REPLACED WITH A NEW UNIT IAW AMM 33-53-11. OPS CHKD GOOD.  R & R NR 4 POWER SUPPLY & REPLACED WITH A NEW UNIT IAW AMM 33-53-13. OPS CHECK GOOD.', 'DXTA2026010806434', '01/04/2026', 'DXTA', '70196');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AIRCRAFT IN BASE MAINTENANCE: CRACK IN PASSENGER CABIN FLOOR STRUCTURE INTERCOSTAL FROM BS 344 TO BS 360 AT LBL 12. REPLACED INTERCOSTAL PER AARD 51-00-05-1.', 'AALA202601086246', '01/05/2026', 'AALA', '31192');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AIRCRAFT IN BASE MAINTENANCE: CRACK IN PASSENGER CABIN FLOOR STRUCTURE INTERCOSTAL FROM BS 312 TO BS 328 AT LBL 48. REPLACED INTERCOSTAL PER AARD 51-00-05-1.', 'AALA202601089370', '01/05/2026', 'AALA', '31192');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AIRCRAFT IN BASE MAINTENANCE: CRACK IN PASSENGER CABIN FLOOR STRUCTURE INTERCOSTAL UPPER ANGLE AT BS 400 MINUS 6 INCHES, AT RBL 9.5. REPLACED INTERCOSTAL ANGLE PER AARD 51-00-05-1.', 'AALA202601088463', '01/04/2026', 'AALA', '31192');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AIRCRAFT IN BASE MAINTENANCE: CRACK IN PASSENGER CABIN FLOOR STRUCTURE INTERCOSTAL UPPER ANGLE AT BS 380 PLUS 6.5 INCHES, AT LBL 13. REPLACED INTERCOSTAL ANGLE PER AARD 51-00-05-1.', 'AALA202601083492', '01/04/2026', 'AALA', '31192');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('LEFT ENGINE THROTTLE LEVER. UPON RUNWAY LINE-UP, FIRST OFFICER ADVANCED THROTTLES, LEFT THROTTLE DID NOT ADVANCE BEYOND THE CONTROL LOCK POSITION. CONTROL LOCK WAS NOT ON, AND NO CAS MESSAGES WERE DISPLAYED.  PERFORMED VOLTAGE AND RESIISTANCE CHECKS OF CONTROL LOCK PROX SWITCH''S IAW WDM 22-30-01 WITH NO DEFECTS NOTED. DURING CONTROL LOCK OPS CHECKS FOUND AUTO THROTTLE INTERNAL LOCKING SOLENOID INTERMITTENT. REMVOED AUTO THROTTLE ASSEMBLY AND INSTALLED INSPECTED CONDITION AUTO THROTTLE ASSEMBLY IAW AMM 22-30-05. PERFORMED OPS AND FUNCTIONAL CHECKS IAW AMM 22-30-00 AND 71-00-00. OPS AND FUNCTIONAL CHECKS GOOD NO DEFECTS NOTED.', 'DXTA2026010806475', '01/06/2026', 'DXTA', '680A0259');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('NOTICED A WEIRD HUMMING AND NOTICABLE VIBRATION DESCENDING THROUGH FL300 AND CONTINUING OFF AND ON THROUGH 3000 FT. NOTICED IT WAS STRONGEST NEAR THE MIDDLE OF CABIN BELOW MIDDLE SEATS ON LT SIDE OF AIRPLANE. WAS STRONGER AT HIGHER AIRSPEEDS   INSPECTED THE LATERAL PANEL SEALS, WING ROOT FILLET PANEL SEALS & FWD WING TO FUSELAGE FAIRING SEALS. NOTED A LOOSE PIECE OF SEALANT ON LT WING ROOT FILLET PANEL & LATERAL PANEL SEAL WHERE THEY MEET. ALSO NOTED LOWER CENTER WING TO FUSELAGE FAIRING SEAL WAS NOT SECURE TO PANEL IN ANY SPOT, EXCEPT ONE LUMP TOWARDS MIDDLE OF RTV BUILT UP TO FILL THE VOID. SEAL WAS ALSO SLIGHTLY WAVY. HIGHLY SUSPECT THIS WAS CULPRIT OF HUMMING NOISE. APPLIED NEW SEALANT ON LT WING ROOT FILLET PANEL & LATERAL PANEL SEAL WHERE THEY MEET. CLEANED UP ALL OLD RTV & RESEALED & SMOOTHED OUT THE LOWER CENTER SECTION FWD WING TO FUSELAGE FAIRING SEAL  FWD WING TO FUSELAGE FAIRING SEAL RTV APPLICATION WC NO E50-53-0001 1 REV 2 DATED 07 AUG 2023. NO DEFECTS NOTED.', 'DXTA2026010806466', '01/06/2026', 'DXTA', '50500635');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('REPEAT WRITE UP. ON TAXI SPOILER FAULT AMBER CAS AND STAB TRIM FAULT CYAN CAS. B3-006880 AND B3-007230. ON FLIGHT CONTROL SYNOPTIC PAGE SHOWS LEFT OUT BOARD SPOILER AMBER CORRECTIVE ACTION: CONSULTED WITH MCC, FLEET TACTICAL MANAGER DIRECTED TO REPLACED LH OUTBD SPOILER PCU. REPLACED UNIT AND PERFORMED SUCCESSFUL OPERATIONAL AND LEAK CHECKS. ALSO BLED BOTH HYDRAULIC SYSTEMS AND SERVICED TO SPEC. WORK PERFORMED IAW CL 350S AMM 27-62-01, 27-62-00, AND 29-10-00.', 'DXTA2026010806463', '01/06/2026', 'DXTA', '20807');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('CRUISING AT FL430, AUTOPILOT KICKED OFF AND 4 OR 5 MESSAGES FLASHED WHICH WE WERE NOT ABLE TO COMMIT TO MEMORY. THE ONLY MESSAGE THAT REMAINED WAS SWPS FAULT. CHECKLIST WAS ACCOMPLISHED', 'DXTA2026010806462', '01/06/2026', 'DXTA', '50500894');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('ON DEPARTURE OUT OF BOS AFTER SELECTING GEAR UP, GOT A YELLOW CAS- GEAR DISAGREE RT & A YELLOW X RT GEAR INDICATION.  COMPLETED THE QRH PROCEDURE FOR. GEAR DISAGREE.  BEGAN TROUBLESHOOTING, GATHERED MANUALS, REFERENCES, & PRIOR HISTORY.  SUSPECT THAT THE ISSUE IS COMING FROM RT MLG DOWNLOCK SWITCH.  BEGAN WITH METERING CHECKS & PERFORMED CONTINUITY CHECKS ON BOTH  DOWNLOCK AND UPLOCK SWITCHES. BOTH SWITCHES, GROUND METERED GOOD. THEN RECONFIGURED ACFT BACK TO NORMAL CONDITION DUE TO EMERGENCY GEAR BOTTLE BEING OPERATED.AFTER. 4''0 THE RESETJACKED UP AIRCRAFT AND HOOKED UP ELECTRICAL AND HYDRAULIÃ‡ POWER. PERFORMED THE LANDING GEAR OPERATIONAL CHECKS. ONE OUT OF THE 15 GEAR SWING NOTICED WHEN HANDLE WAS SELECTED DOWN THE RH DOWN INDICATION WENT FROM GREEN TO AMBER BACK TO GREEN FOR ABOUT A SECOND, OTHER THAN THAT ALL OPERATIONAL CHECKS WERE GOOD. THEN GAINED ACCESS TO THE DOWN LOCK SWITCH AND BEGAN TO REMOVE THE / SEALANT. AFTER WAS ABLE TO REMOVE THE SWITCH FROM THE ACTUATOR HOUSING. INSPECTED THE HOUSING AND FOUND MOISTURE AND DEBRIS INSIDE. CONTINUED WITH REPLACING THE SWITCH. PER THE MANUAL IT SAYS TO PERFORM THE LANDING GEAR DOWNLOCK SWITCH TEST FOR THIS ACTUATORS PART NUMBER. CE-680A MM 32-30-15.NEXT STEP IS TO CONTINUE WITH THE LANDING GEAR DOWNLOCK SWITCH TEST AND PROCEED WITH THOSE FINDINGS. FOLLOWING CIRCUIT BREAKERS ARE PULLED: FLIGHT HOUR METER, L FUEL BOOST, R FUEL BOOST AND, IN THE BAGGAGE L BOOST PUMP, R BOOST PMP. PANEL 316AR IS TAGGED ON TOP OF CART NEXT TO AIRCRAFT. NEXT STEP IS TO CONTINUE WITH THE LANDING GEAR DOWNLOCK SWITCH TEST AND PROCEED WITH THOSE FINDINGS. FOLLOWING CIRCUIT BREAKERS ARE PULLED: FLIGHT,HOUR.METER, L FUEL.BOOST, R FUEL BOOST AND, IN THE BAGGAGE L BOOST-PUMP, R BOOST PMP. PANEL 316AR IS TAGGED ON TOP OF CART NEXT TO ACFT.CONTINUED & PERFORMED LANDING GEAR DOWNLOCK SWITCH CONTINUITY CHECKS GOOD. ALSO PERFORMED MEASUREMENT OF DOWNLOCK SWITCH / ACTUATION LEVER AND VERIFIED IT IS WITHIN SPEC WITH A MEASUREMENT OF .50 INCH AND A SPEC OF (.48INCH +/- .05 INCH). MOVED ON AND PERFORMED CONTINUITY CHECKS FROM DOWNLOCK SWITCH CONNECTOR PG012 TO WHEEL WELL DISCONNECT CONNECTOR GOOD, VERIFIED GROUNDS ARE GOOD AND NO OPENS OR SHORTS WHILE MANIPULATING HARNESS. NEXT PERFORMED / CONTINUITY CHECKS OF RH UP-LOCK SWITCH (SG008) FROM THE WHEEL WELL CONNECTOR THRU THE UP-LOCK SWITCH, CONTINUITY CHECKS FAILED, SWITCH HAS HIGH RESISTANCE ON ALL PINS IN BOTH UP AND LOCKED OR UN-LOCKED DIRECTIONS, NEEDS TO BE REPLACED. INFORMED TEXTRON AND MCC (ERIC HOLCOMB & BILL WILLIAMS2) OF FINDINGS, THEU ELECT TO REPLACE BOTH THE / DOWN-LOCK SWITCH AND UP-LOCK SWITCHES. PLACED PARTS ON ORDER. REMOVED DOWN-LOCK SWITCH(SG002) PN: 6-0373-3 SN: NA, AND INSTALLED, RIGGED, SEALED AND SAFE-TIED REPLACEMENT SWITCH PN: 6-0373-3 SN: NA. NEED TO CONTINUE WITH GEAR SWINGS AND OPERATIONAL CHECKS. WORK DONE IN REF TO 680A AMM CH 32-30-15. VOLT METER USED SN: 86140167 CAL DUE 14 JUL 2026 NEED TO REPLACE RH UP-LOCK SWITCH, RIG AND OPS CHECKS GEAR SWINGS (POO) NEED TO PERFORM OPERATIONAL CHECKS OF RH DOWN LOCK SWITCH GEAR SWINGS FOLLOWING CIRCUIT BREAKERS ARE PULLED: FLIGHT HOUR METER, L FUEL BOOST, R FUEL BOOST AND, IN THE BAGGAGE L BOOST PUMP, R BOOST PMP. PANEL 316AR IS TAGGED ON TOP OF CART NEXT TO AIRCRAFT. WHILE REMOVING THE RH UP LOCK SWITCH THE SCREWS WERE VERY-WORN ''AND CORRODED, CAUSING THE SCREWS TO STRIP WHEN ATTEMPTING TO TAKE OFF. HAD TO USE VICE GRIPS IN AN AREA WITH VERY LIMITED SPACE, AFTER SOME.TIME WAS ABLE TO REMOVE THE STRIP SCREWS.', 'DXTA2026010806450', '01/05/2026', 'DXTA', '680A0125');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('ATB - DUE TO A LOSS OF THE YELLOW HYDRAULIC SYSTEM (HYD Y RSVR LO LVL ECAM WARNING).   FOUND PACKING DAMAGED AND HANGING OUT OF THE EDP (3030GD) PRESSURE HOSE OF RETURN SIDE. REPLACED PACKING AND BACK-UP RING. (LP 8009002)', 'DALA2026010800159', '01/08/2026', 'DALA', '8191');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('CHAFE INTERNAL DOUBLER ON LH INBD TR CENTER BLANKET', 'R61A2026010500006', '01/08/2026', 'R61A', '17000367');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('DURING THE REF. B, ACCOMPLISHMENT RELATED TO REF. C, & D; HOLES AT LH FR20, HOLE 7 AND A UPPER CORNER WERE FOUND WITH CRACKS INDICATIONS. THIS CONDITION MUST BE REPORTED IAW SB 53-1379 REV. 00 TO AIRBUS. DUE TO IT, PERMANENT REPAIR PER ERO A32X-STR-53ERO-00470 REV 00, FR 20, DOUBLE JOGGLE DOOR STOP 7 AREA, CRACK INDICATIONS, AD 2022-08-08, SECTION 10.0, ACCOMPLISHED.', 'EE4Y2026080123722', '01/08/2026', 'EE4Y', '1130');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES (TO_CLOB('JUST PRIOR TO APPLYING TAKE OFF THRUST (JUST ABOVE IDLE THRUST) AND THE ANTI- ICE ON WE RECEIVED AT L HP VALVE CLOSED CAS MESSAGE. I APPLIED A HIGHER THRUST FOR TAXI AND THEN BROUGHT THE THROTTLES TO IDLE WHICH IS WHEN THE CAS MESSAGES CLEARED. CORRECTIVE ACTION: RESOLUTION: MCC HAS PROVIDED HISTORY, THE LH HP VALVE WAS REPLACED AND THE LH/RH DP SWITCHES WERE SWAPPED ON 12/16/25. SPOKE WITH THE CREW ABOUT THE DISCREPANCIES AND POSSIBLE VARIABLES THAT PLAYED. TECHS GAINED ACCESS TO AIRCRAFT AND P')
|| TO_CLOB('OWERED UP IAW AFM. PERFORMED ARES DOWNLOAD AND SENT OFF FOR REVIEW. TECHS STARTED BOTH THE LH AND RH ENGINES AND PERFORMED WING/STAB A/L CHECK IAW CES80A MM 30-10-00 AND 30-15-00 AND FOUND NO DEFECTS. IN ADDITION, PERFORMED THE NIA AOM ANTI-ICE CHECK AND WERE ABLE TO DUPLICATE THE PILOT WRITE UP. PERFORMED THIS TEST 3 ADDITIONAL TIMES AND NOTED THAT B/A SUPPLY TEMPS, WING TEMPS, STAB TEMPS, AND ENGINE TEMPS ALL MATCHED LH TO RH. WITH THE ENGINES AT IDLE, THE APU B/A OFF, AND A/I SELECTED THE HP ')
|| TO_CLOB('VALVE CLOSED L-R CAS WOULD POPULATE EACH TIME. VERIFIED WITH CAS PRESENT, APPLIED APU B/A TO SUPPLEMENT ECS SYSTER AND CAS WILL EXTINGUISH. VERIFIED WITH CAS PRESENT, APPLLED MINIMAL AMOUNT OF N1 AND CAS WILL EXTINGUISH. VERIFIED WITH CAS PRESENT, TURNED OFF A/L AND CAS WILL EXTINGULSH. THIS INDICATES THAT ALTHOUGH THE AIRCRAFT IS PASSING THE CHECKS WITHIN THE AFM AND AMM, TIIE SYSTEM IS WEAK AND THE ADDITLONAL DEMAND WITH LOW B/A PSI IS ALLOWED THE PRSOVS/DP SWITCHES TO REACT INCORRECTLY, SHUT ')
|| TO_CLOB('DOWN THE ENGINES AND REMOVED POWER FROM THE AIRCRAFT. TECHS CONTACTED MCC WITH OUR FINDINGS AND WERE ADVISED TO REPLACE THE LH PYLON PRSOV, RH PYLON PRSOV, AND RH HP PRSOV BASED ON FLEET HISTORY OF WEAK PRSOVS AND THE DP SWITCHES BEING SWAPPED ON THE LAST EVENT. TECHS HAD AIRCRAFT RELOCATED TO HANGAR AND REMOVED THE LH AND RH ENGINE UPPAR AND LOWER COWL AS REQUIRED. PERFORMED A GVI OF THE LH PYLON PRSOV, RH PYLON PROSV, AND RH HP VALVE WITH NO OBVIOUS DEFECTS NOTED. PERFORMED A GVI OF THE LH AND')
|| TO_CLOB(' RH DP SWITCHES WITH NO OBVIOUS DEFECTS NOTED. AWAITED PARTS. REMOVED FAULTY LH PYLON PRSOV P/N: 9914520-2 S/N: D2904 AND INSTALLED OVERHAULED PRSOV.VALVE P/N: 9914520-2 5/N: D0536 IAW CE6BOA AMM 36-10-10. / REMOVED FAULTY RH PYLON PRSOV P/N: 9914520-2 S/N: D2721 AND INSTALLED THE OVERHAULED PRSOV VALVE P/N: 9914520-2 S/N: D0554 JAW CE680A AMM 36-10-10. REMOVED FAULTY HP PRSOV P/N: 9914520-2 5/N: D2908 AND INSTALLED THE OVERHAULED HP PRSOV P/N: 9914520-2 S/N: D3299 IAW CE680A AMM 36-10-05 TECHS ')
|| TO_CLOB('HAD AIRCRAFT RELOCATED TO THE KJAC RAMP TO PERFORM ENGINE RUNS AND OPS CHECKS. POWERED UP AIRCRAFT IAW AFM AND STARTED BOTH THE LH AND RH ENGINES. PERFORMED THE WING/STAB A/I CHECKS IAW CE680A MM 30-10-00 AND 30-15-00 WITH NO DEFECTS NOTED. PERFORMED THE AOM ANTL-ICE CHECK AND STILL RECEIVED THE FAULTY CAS, ALTHOUGH INTERMITTENTLY. TECHS SHUT DOWN ENGINES AND REMOVED POWER FROM THE AIRCRAFT. DUE TO WEATHER RELOCATED AIRCRAFT INTO THE HANGAR. TECHS REMOVED THE LINES COMING OFF THE LH DELTA P SWIT')
|| TO_CLOB('CH AND FOUND MINOR AMOUNTS OF DEBRIS. CLEANED ALL CONTAINMENTS FROM LINES AND SWITCH AS ABLE. TECHS REMOVED THE LINES COMING OFF THE RH DELTA P SWITCH AND FOUND MINOR AMOUNTS OF DEBRIS. CLEANED ALL CONTAINMENTS FROM IINES AND SWITCH AS ABLE. CONTACTED MCC WITH FINDINGS. AS THE DRIVER FOR THE CAS MESSAGE AND DUE TO THE FACT THAT THE SWITCHES WERE SWAPPED ON THE LAST EVENT, TECHS WERE ADVISED TO REPLACE THE DELTA P SWITCHES, DUE TO BACKORDERED PARTS, TECHS RETURNED TO SLC TO HELP ON OTHER QS TAILS')
|| TO_CLOB('. CLOSED ALL ACCESS UNTIL TECHS RETURNED ON SITE. / ONCE SHIPPING BECAME AVAILABLE TECHS DISPATCHED FROM KSLC TO KIAC TO MEET THE PARTS. RECEIVED 2 EA SWITCHES IN A NEW CONDITION WITH ALL PAPERWORK MATCHING. REMOVED THE LH AND RH ENGINE UPPER/LOWER COWLS IAW CE680A MM 71-10-05. / REMOVED LH ENGINE DELTA P SWITCH P/N:1153P0104 S/N: 2252 AND INSTALLED NEW SWITCH P/N: 1153P0104 5/N:3008 IAW CEGBOA AMM 36-10-15. REMOVED RH ENGINE DELTA P SWITCH P/N: 1153P0104 S/N:2234 AND INSTALLED NEW SWITCH P/N: 1')
|| TO_CLOB('153P0104 S/N: 3032 IAW CE6BDA AMM 36-10-15. TECHS HAD AIRCRAFT RELOCATED TO THE KIAC RAMP TO PERFORM ENGINE RUNS AND OPS CHECKS. APPLIED POWER AND STARTED THE ENGINES IAW AFM. PERFORMED WING/STAB A/I CHECK IAW CE6S0A MM 30-10-0'), 'DXTA2026010606412', '01/02/2026', 'DXTA', '680A0319');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES (TO_CLOB('JUST PRIOR TO APPLYING TAKE OFF THRUST (JUST ABOVE IDLE THRUST) AND THE ANTI- ICE, ON WE RECEIVED A R HP VALVE CLOSED CAS MESSAGE. I APPLIED A HIGHER THRUST FOR TAXI AND THEN BROUGHT THE THROTTLES TO IDLE WHICH IS WHEN THE CAS MESSAGES CLEARED. CORRECTIVE ACTION: RESOLUTION: MCC HAS PROVIDED HISTORY, THE LH HP VALVE WAS REPLACED AND THE LH/RH DP SWITCHES WERE SWAPPED ON 12/16/25. SPOKE WITH THE CREW ABOUT THE DISCREPANCIES AND POSSIBLE VARIABLES THAT PLAYED. TECHS GAINED ACCESS TO AIRCRAFT AND P')
|| TO_CLOB('OWERED UP IAW AFM. PERFORMED ARES DOWNLOAD AND SENT OFF FOR REVIEW. TECHS STARTED BOTH THE LH AND RH ENGINES AND PERFORMED WING/STAB A/L CHECK IAW CES80A MM 30-10-00 AND 30-15-00 AND FOUND NO DEFECTS. IN ADDITION, PERFORMED THE NIA AOM ANTI-ICE CHECK AND WERE ABLE TO DUPLICATE THE PILOT WRITE UP. PERFORMED THIS TEST 3 ADDITIONAL TIMES AND NOTED THAT B/A SUPPLY TEMPS, WING TEMPS, STAB TEMPS, AND ENGINE TEMPS ALL MATCHED LH TO RH. WITH THE ENGINES AT IDLE, THE APU B/A OFF, AND A/I SELECTED THE HP ')
|| TO_CLOB('VALVE CLOSED L-R CAS WOULD POPULATE EACH TIME. VERIFIED WITH CAS PRESENT, APPLIED APU B/A TO SUPPLEMENT ECS SYSTER AND CAS WILL EXTINGUISH. VERIFIED WITH CAS PRESENT, APPLLED MINIMAL AMOUNT OF N1 AND CAS WILL EXTINGUISH. VERIFIED WITH CAS PRESENT, TURNED OFF A/L AND CAS WILL EXTINGULSH. THIS INDICATES THAT ALTHOUGH THE AIRCRAFT IS PASSING THE CHECKS WITHIN THE AFM AND AMM, TIIE SYSTEM IS WEAK AND THE ADDITLONAL DEMAND WITH LOW B/A PSI IS ALLOWED THE PRSOVS/DP SWITCHES TO REACT INCORRECTLY, SHUT ')
|| TO_CLOB('DOWN THE ENGINES AND REMOVED POWER FROM THE AIRCRAFT. TECHS CONTACTED MCC WITH OUR FINDINGS AND WERE ADVISED TO REPLACE THE LH PYLON PRSOV, RH PYLON PRSOV, AND RH HP PRSOV BASED ON FLEET HISTORY OF WEAK PRSOVS AND THE DP SWITCHES BEING SWAPPED ON THE LAST EVENT. TECHS HAD AIRCRAFT RELOCATED TO HANGAR AND REMOVED THE LH AND RH ENGINE UPPAR AND LOWER COWL AS REQUIRED. PERFORMED A GVI OF THE LH PYLON PRSOV, RH PYLON PROSV, AND RH HP VALVE WITH NO OBVIOUS DEFECTS NOTED. PERFORMED A GVI OF THE LH AND')
|| TO_CLOB(' RH DP SWITCHES WITH NO OBVIOUS DEFECTS NOTED. AWAITED PARTS. REMOVED FAULTY LH PYLON PRSOV P/N: 9914520-2 S/N: D2904 AND INSTALLED OVERHAULED PRSV.VALVE P/N: 9914520-2 5/N: D0536 IAW CE6BOA AMM 36-10-10. / REMOVED FAULTY RH PYLON PRSOV P/N: 9914520-2 S/N: D2721 AND INSTALLED THE OVERHAULED PRSOV VALVE P/N: 9914520-2 S/N: D0554 JAW CE680A AMM 36-10-10. REMOVED FAULTY HP PRSOV P/N: 9914520-2 5/N: D2908 AND INSTALLED THE OVERHAULED HP PRSOV P/N: 9914520-2 S/N: D3299 IAW CE680A AMM 36-10-05 TECHS H')
|| TO_CLOB('AD AIRCRAFT RELOCATED TO THE KJAC RAMP TO PERFORM ENGINE RUNS AND OPS CHECKS. POWERED UP AIRCRAFT IAW AFM AND STARTED BOTH THE LH AND RH ENGINES. PERFORMED THE WING/STAB A/I CHECKS IAW CE680A MM 30-10-00 AND 30-15-00 WITH NO DEFECTS NOTED. PERFORMED THE AOM ANTL-ICE CHECK AND STILL RECEIVED THE FAULTY CAS, ALTHOUGH INTERMITTENTLY. TECHS SHUT DOWN ENGINES AND REMOVED POWER FROM THE AIRCRAFT. DUE TO WEATHER RELOCATED AIRCRAFT INTO THE HANGAR. TECHS REMOVED THE LINES COMING OFF THE LH DELTA P SWITC')
|| TO_CLOB('H AND FOUND MINOR AMOUNTS OF DEBRIS. CLEANED ALL CONTAINMENTS FROM LINES AND SWITCH AS ABLE. TECHS REMOVED THE LINES COMING OFF THE RH DELTA P SWITCH AND FOUND MINOR AMOUNTS OF DEBRIS. CLEANED ALL CONTAINMENTS FROM IINES AND SWITCH AS ABLE. CONTACTED MCC WITH FINDINGS. AS THE DRIVER FOR THE CAS MESSAGE AND DUE TO THE FACT THAT THE SWITCHES WERE SWAPPED ON THE LAST EVENT, TECHS WERE ADVISED TO REPLACE THE DELTA P SWITCHES, DUE TO BACKORDERED PARTS, TECHS RETURNED TO SLC TO HELP ON OTHER QS TAILS.')
|| TO_CLOB(' CLOSED ALL ACCESS UNTIL TECHS RETURNED ON SITE. / ONCE SHIPPING BECAME AVAILABLE TECHS DISPATCHED FROM KSLC TO KIAC TO MEET THE PARTS. RECEIVED 2 EA SWITCHES IN A NEW CONDITION WITH ALL PAPERWORK MATCHING. REMOVED THE LH AND RH ENGINE UPPER/LOWER COWLS IAW CE680A MM 71-10-05. / REMOVED LH ENGINE DELTA P SWITCH P/N:1153P0104 S/N: 2252 AND INSTALLED NEW SWITCH P/N: 1153P0104 5/N:3008 IAW CEGBOA AMM 36-10-15. REMOVED RH ENGINE DELTA P SWITCH P/N: 1153P0104 S/N:2234 AND INSTALLED NEW SWITCH P/N: 11')
|| TO_CLOB('53P0104 S/N: 3032 IAW CE6BDA AMM 36-10-15. TECHS HAD AIRCRAFT RELOCATED TO THE KIAC RAMP TO PERFORM ENGINE RUNS AND OPS CHECKS. APPLIED POWER AND STARTED THE ENGINES IAW AFM. PERFORMED WING/STAB A/I CHECK IAW CE6S0A MM 30-10-00'), 'DXTA2026010606413', '01/02/2026', 'DXTA', '680A0319');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('APPROXIMATELY 30 MIN AFTER DEPARTURE AND PRIOR TO OCEANIC ENTRY, IRS-FMS DISAGREE AND IRS DIVERTED MESSAGES DISPLAYED IN SCRATCHPAD OF FMS. COMPANY ADVISED NOT TO CONTINUE IF MESSAGES DID NOT CLEAR. MESSAGES CLEARED INITIALLY BUT THEN DISPLAYED AGAIN. CORRECTIVE ACTION: REMOVED DEFECTIVE IRU 1 P/N HG2100BB03 S/N 56089586. REPLACED WITH CUSTOMER SUPPLIED REPAIRED IRU P/N HG2100BB03 S/N 56100941. COMPLIED WITH POST MAINTENANCE CHECKS. NO FURTHER DEFECTS TO BE NOTED. FINAL CHECK GOOD. ALL WORK DONE I/A/W CL350 AMM 34-45-01, 34-45-00', 'DXTA2026010806442', '01/04/2026', 'DXTA', '20636');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('MAIN DOOR WILL RAISE INTO CLOSED POSITION BUT DOOR HANDLE WILL NOT MOVE TO LOCK THE DOOR. ALSO TRIED CLOSING THE DOOR FROM THE OUTSIDE AND THE OUTER DOOR LATCH WOULD NOT MOVE EITHER. PERFORMED A FULL SHUTDOWN WITH DISCONNECTING BOTH BATTERIES. THE DOOR IS STILL NOT LATCHING. CORRECTIVE ACTION: PERFORMED MULTIPLE OPS CHECKS OF DOOR FROM EXTERIOR AND INTERIOR WITH SATISFACTORY RESULTS. PERFORMED CLEANING OF HANDLE MECHANISM INTERIOR AND EXTERIOR. NO FURTHER MX REQUIRED AT THIS TIME. ALL WORK PERFORMED IN REF WITH CE700 AMM 52-10-00 AND SPM 20-52-10 AND 20-52-20.', 'DXTA2026010806476', '01/07/2026', 'DXTA', '7000095');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('WHEN TESTING THE EMER LIGHTS, SWITCH IN THE ARM POSITION NO EMERGENCY LIGHTS ARE ON INSIDE OR OUTSIDE. IN THE ON POSITION THE LIGHTS WORK. DID THE CHARGE PROCEDURE TWICE AND STILL DID NOT TEST IN THE ARM POSITION.   REMOVED SUSPECTED FAULTY #1 EMERGENCY BATTERY AND INSTALLED AS RECIEVED SERVICEABLE #1 EMERGENCY BATTERY. PERFORMED EMER BATT CHARGE. OPS CHECKS GOOD WITH NO OTHER DEFECTS NOTED AT THIS TIME. ALL WORK WAS PERFORMED I.A.W. CESSNA 660A MM 33-50-06, 33-50-06 AND 33-50-00', 'DXTA2026010806461', '01/06/2026', 'DXTA', '680A0324');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('STRUT INVESTIGATED DURING DISASSEMBLY PROCESS FOR POTENTIAL CAUSES OF LEAKAGE. LOWER BEARING T SEAL EDGES SHOW SIGNS OF SHREDDING AND PINCHING. BACKUPS INSTALLED BACKWARDS AND ONE BROKEN. LOWER BEARING INNER T-SEAL BACKUPS INSTALLED BACKWARDS. PISTON PLUG O-RING DAMAGED IN MULTIPLE PLACES. LOWER TORQUE KNEE CLEVIS PIN DID NOT HAVE REQUIRED WASHER INSTALLED. HYDRAULIC FLUID CONTAINED BLACK PARTICULATES.', '2026FA0000009', '01/08/2026', '', 'FL1341');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('PANEL 613AR HAS INNER BRACKET WORN. REMOVED AND REPLACED WITH NEW FROM STOCK INNER BRACKET ON PANEL 613AR.', 'JJBA20260108007', '01/02/2026', 'JJBA', '14500878');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('RIGHT EMERGENCY WINDOW HAS GOUGES FROM AFT SPRING TAB. REMOVED DAMAGE AND RESTORED SURFACE PROTECTION', 'JJBA20260108008', '01/06/2026', 'JJBA', '14500878');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('RIGHT SILL PLATE FR 53-59 HAS CORROSION. REMOVED AND REPLACED 1EA RH SILL FR 53-59 RBL 16', 'JJBA20260108009', '01/08/2026', 'JJBA', '14500878');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('CENTER OMEGA BEAM FLOOR BEAM GUSSET HAS CORROSION AT MULTIPLE LOCATIONS ON TOP SURFACE BETWEEN FR 59 TO 62. INSTALLED NEW FROM STOCK CENTER OMEGA BEAM GUSSET AT FR59-62.', 'JJBA20260108010', '01/08/2026', 'JJBA', '14500878');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('RIGHT INBD FLAP INBD LEADING EDGE HAS DAMAGE. REPAIRED DAMAGE TO RH IB FLAP IB LEADING EDGE.', 'JJBA20260108011', '01/06/2026', 'JJBA', '14500878');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FWD RT EXTERIOR EMERGENCY LIGHT INOPERATIVE. REMOVED AND REPLACED FWD RT EXT EMERGENCY LAMP. OPS CHECK SAT', 'JJBA20260108012', '01/08/2026', 'JJBA', '14500817');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FWD WET AREA LT FLOOR GUSSET AT FR 16 HAS CORROSION. PERFORMED REPAIR ON LH FLOOR GUSSET.', 'JJBA20260108004', '01/08/2026', 'JJBA', '14500878');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FWD WET AREA RT FLOOR SUPPORT AFT OF SERVICE DOOR HAS CORROSION AT FR 23. REMOVED AND REPLACED RH FLOOR SILL AFT OF SERVICE DOOR', 'JJBA20260108005', '01/08/2026', 'JJBA', '14500878');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('FWD WET AREA 1EA LH OMEGA BEAM GUSSET HAS CORROSION FROM FR 23 TO FR 27, HAS CORROSION. INSTALLED SEAT TRACKS LH FROM FR 25 TO FR 30', 'JJBA20260108006', '01/08/2026', 'JJBA', '14500878');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('ACFT WAS GROUNDED AS A RESULT OF THIS SDR REPORTABLE EVENT.REF LP 478558 ITEM #1. FLT/CTL FLAPS LOCKED ECAM WHEN SELECTING FLAPS 2 IN FLIGHT DURING ARRIVAL.  ACFT GROUNDED.  PERFORMED TSM 27-51-00-810-A REF LP478559 #1 FOUND BOTH LH AND RH #1 FLAP ACTUATORS FULL OF WATER. REPLACED LH WING FLAP ACTUATOR 1(6205CM) PER AMM 27-54-49-400-001-A AND AMM 27-54-49-000-001-A. REF LP478562 ITEM 1 AND REPLACED RH WING FLAP ACTUATOR 1 (6255CM) PER AMM 27-54-49-400-001-A AND AMM 27-54-49-000-001-A REF LP478561 ITEM #2. AC OK FOR SERVICE.', 'F3LA202601080347', '01/06/2026', 'F3LA', '08976');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AIRCRAFT WAS NOT GROUNDED: EMERGENCY ACCUMULATOR NITROGEN PRESSURE BELOW LIMITS. MAINTENANCE SERVICED EMERGENCY ACCUMULATOR NITROGEN PRESSURE IAW AMM 32-44-11.', 'AALA202601026113', '01/02/2026', 'AALA', '1354');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AIRCRAFT IN BASE MAINTENANCE: THE CABIN FLOORBOARD SUPPORT CRACKED AT BS 540 LBL2. INSTALLED NEW ANGLE. PER AARD 51-00-05-1, AIPC 53-42-11-66 AND SRM 51-40-02.', 'AALA202601073134', '01/03/2026', 'AALA', '31218');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('DURING CRUISE FROM KTEX TO KGPI, THE CREW NOTED THE MAIN/EMERGENCY BRAKE PRESSURE TO BE DROPPING.  THE CREW DECIDED TO DIVERT TO KAPA.  DURING APPROACH, THE CREW NOTED A MAIN BRAKE FAIL CAS WITH A TRIPPED ECB.  THE ECB TRIPPED IMMEDIATELY AFTER THE FIRST ATTEMPT TO RESET IT.  THE CREW MADE A SUCCESSFUL LANDING WITHOUT FURTHER INCIDENT.  TECHNICIANS REPLACED THE PARKING BRAKE VALVE P/N 959.47.51.129 S/N OFF 0336, S/N ON 0347, AND THE BRAKE PUMP MOTOR P/N 960.30.01.173 S/N OFF 0431, S/N ON 0235 MOD B.', '6CBA2026010826001', '01/07/2026', '6CBA', '513');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('DURING TAXI OUT, RIGHT ELEVATOR INDICATOR IS NOT SHOWING FULL DEFLECTION DURING CONTROL CHECK.  AIRCRAFT RETURNED TO BLOCKS (BTB).  DEFERRED ELEVATOR INDICATION IN REF WITH MEL 27-08-1.  REMOVED AND REPLACED RH ELEVATOR POSITION TRANSMITTER IAW B767 AMM 27-38-01. OPS CHECK GOOD. THIS CLEARS DI 69550.  AIRCRAFT RETURNED TO SERVICE.', 'ABXA20260107005', '01/07/2026', 'ABXA', '24729');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AIRCRAFT WAS GROUNDED: AN EMERGENCY WAS DECLARED DUE TO: AFT ENTRY DOOR LIGHT ILLUMINATED AT ALTITUDE. AIRCRAFT DIVERTED TO AND LANDED SAFELY AT LIT.  **SUPPLEMENTAL REPORT WILL BE SUBMITTED**(OPEN).', 'AALA202601070393', '01/06/2026', 'AALA', '31073');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('DURIING TAXI OUT, TE FLAP DISAGREE CAUTION AND TRAILING EDGE LIGHT UPON SELECTION OF FLAPS 5 FOR TAKEOFF.  AIRCRAFT RETURNED TO BLOCKS. (BTB).  TROUBLESHOOT TO MANUAL OVERRIDE BYPASS VALVE STUCK OPEN. CLEANED THE ELECTRICAL CONNECTOR AND CYCLED LEVER MULTIPLE TIMES. OPS CK GOOD IAW FIM 27-51 F/T 810.  AIRCRAFT RETURNED TO SERVICE.', 'ABXA20260108006', '01/08/2026', 'ABXA', '32973');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AIRCRAFT WAS NOT GROUNDED: FLIGHT ATTENDANT REPORTS AFT LAVATORY-D BIFOLD DOOR VERY HARD TO OPEN AND CLOSE. LUBRICATED AFT LAVATORY-D BIFOLD DOOR ROLLER.', 'AALA202601060538', '01/04/2026', 'AALA', '31253');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AIRCRAFT WAS NOT GROUNDED: FIRST CLASS LAVATORY DOOR DRAGGING ON THE BOTTOM AND DIFFICULT TO OPEN. ADJUSTED FORWARD FIRST CLASS LAVATORY DOOR. PER AMM 25-40-00.', 'AALA202601062491', '01/04/2026', 'AALA', '30908');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AIRCRAFT WAS NOT GROUNDED: SEAT 16 AND 17DEF MISSING EMERGENCY EXIT LIGHT. REMOVED AND REPLACED EMERGENCY EXIT SIGN. PER AMM 33-51-01.', 'AALA202601061105', '01/03/2026', 'AALA', '29540');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AIRCRAFT WAS NOT GROUNDED: AFT LEFT SERVICE DOOR RIGHT BRACKET IS BENDED RESULTING IN GIRT BAR JAMING GIRT BAR IT CANNOT SAFELY BE MOVED OUT OF THE ARMED POSITION. ADJUSTED AND SECURED GRIT BAR CLIP ON LEFT SERVICE DOOR RIGHT HAND CLIPPER. PER AMM 25-66-00.', 'AALA202601061491', '01/03/2026', 'AALA', '31208');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AIRCRAFT WAS NOT GROUNDED: WHILE PERFORMING WORK CARD 08T20033001 FOUND RIGHT HAND AFT OVERWING EMERGENCY EXIT LIGHT AND RIGHT HAND EMERGENCY GROUND ILLUMINATION LIGHT INOPERATIVE. FOUND WIRE BUNDLE D12004 CONNECTER DISCONECTED FROM BATTERY POWER SUPPLY M1671 AND POWER SUPPLY CAPPED. CONNECTED CONNECTER, PER AMM 33-51-06. RIGHT HAND EMERGENCY OVERWING DOOR LIGHT AND GROUND PROXIMITY LIGHT OPERATIONAL CHECK GOOD.', 'AALA202601066065', '01/06/2026', 'AALA', '31139');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AIRCRAFT WAS GROUNDED: EXIT SIGN ABOVE AFT LEFT SERVICE DOOR MISSING. INSTALLED EMERGENCY AFT ENTRY EXIT DOOR LIGHT. PER 33-51-01.', 'AALA202601068640', '01/05/2026', 'AALA', '40766');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AIRCRAFT WAS NOT GROUNDED: LAVATORY-D REQUIRES EXCESSIVE FORCE TO OPEN. RESECURED LAVATORY-D DOOR TRIM. PER CMM 25-40-64. OPERATIONAL CHECK GOOD.', 'AALA202601061545', '01/05/2026', 'AALA', '33220');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AIRCRAFT WAS NOT GROUNDED: IN FLIGHT LEFT AFT FUEL PUMP LOW PRESSURE LIGHT DOES NOT ILLUMINATE WHEN PUMP TURNED OFF. **SUPPLEMENTAL REPORT WILL BE SUBMITTED**(OPEN).', 'AALA202601059132', '01/01/2026', 'AALA', '29549');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AIRCRAFT WAS GROUNDED: AN EMERGENCY WAS DECLARED DUE TO: DURING DECENT AT ALTITUDE 16000 FEET ON DECENT CABIN ALTITUDE WARNING LIGHT AND HORN SOUNDED. AIRCRAFT EMERGENCY LANDED SAFELY AT ABQ. FOUND BLOWN DUCK IN THE RIGHT PACK. REMOVED AND REPLACED BLOWN DUCT FROM ACM. ENGINE RUN AND LEAK CHECK NO LEAK FOUND. PER AMM 21-51-04.', 'AALA202601056648', '01/01/2026', 'AALA', '33212');

INSERT INTO STG_INSPECTIONS (DISCREPANCY, OPERATORCONTROLNUMBER, DIFFICULTYDATE, SUBMITTERDESIGNATOR, AIRCRAFTSERIALNUMBER) 
VALUES ('AIRCRAFT WAS GROUNDED: FUMES REPORTED IN THE CABIN. DURING TROUBLESHOOTING FOUND (ISPS)-INSEAT POWER SUPPLY AT SEAT 15DEF INOP. REMOVED AND REPLACED ISPS AT SEAT 15DEF, PER AMM 23-81-05. OPERATIONAL CHECK GOOD. NO OTHER DEFECTS NOTED DURING TROUBLESHOOTING. NO ABNORMAL ODORS.', 'AALA202601055545', '01/01/2026', 'AALA', '29554');

-- Loading data into maintenance staging table
INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-9571', 'VT-ABC', 'Inspection', 'RET-CUHDG', '2024-11-21 04:13:32', '2024-12-09 02:19:49', '5', 'Hydraulic leak', 'MTC-9WAIO', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-4993', 'VT-ABC', 'Inspection', 'GH-NIUIB', '2024-12-05 20:45:26', '2024-10-28 01:08:01', '5', 'Hydraulic leak', 'RET-0E5NW', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-3449', 'VT-ABC', 'Inspection', 'OPS-UC1BZ', '2024-11-28 05:00:42', '2024-10-08 23:40:47', '5', 'Hydraulic leak', 'SEC-96PG5', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-4225', 'VT-ABC', 'Inspection', 'SEC-O6DDI', '2024-12-23 17:40:40', '2024-10-06 20:59:16', '5', 'Hydraulic leak', 'SEC-ZQ12M', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-3772', 'VT-ABC', 'Inspection', 'GH-9TI5Z', '2024-10-14 03:53:26', '2024-10-24 16:45:05', '5', 'Hydraulic leak', 'CC-IQNHJ', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-9363', 'VT-ABC', 'Inspection', 'OPS-24AJ6', '2024-12-16 07:40:38', '2024-11-16 04:43:29', '5', 'Hydraulic leak', 'MTC-NL8AY', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-3500', 'VT-ABC', 'Inspection', 'CC-8IL9O', '2024-10-28 11:21:29', '2024-12-19 10:47:57', '5', 'Hydraulic leak', 'SEC-SU5SP', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-5621', 'VT-ABC', 'Inspection', 'OPS-60IQR', '2024-11-24 17:27:56', '2024-11-26 15:28:40', '5', 'Hydraulic leak', 'CC-L6NX7', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-5140', 'VT-ABC', 'Inspection', 'RET-1LBKT', '2024-10-26 14:17:55', '2024-11-25 15:18:56', '5', 'Hydraulic leak', 'SEC-JU8RJ', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-1244', 'VT-ABC', 'Inspection', 'GH-7A031', '2024-12-19 21:28:37', '2024-11-09 23:25:17', '5', 'Hydraulic leak', 'MTC-UN977', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-7843', 'VT-ABC', 'Inspection', 'GH-DGA01', '2024-12-04 11:45:36', '2024-12-11 12:48:31', '5', 'Hydraulic leak', 'MTC-OABB1', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-6877', 'VT-ABC', 'Inspection', 'SEC-EJNFX', '2024-10-10 22:37:41', '2024-10-04 18:58:11', '5', 'Hydraulic leak', 'MTC-WSI2V', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-3029', 'VT-ABC', 'Inspection', 'MTC-O1VTN', '2024-12-08 14:49:03', '2024-12-29 14:34:57', '5', 'Hydraulic leak', 'RET-V2ADN', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-5059', 'VT-ABC', 'Inspection', 'MTC-VAXEE', '2024-10-22 00:55:44', '2024-10-11 17:39:12', '5', 'Hydraulic leak', 'GH-RAA3S', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-1913', 'VT-ABC', 'Inspection', 'RET-URJPE', '2024-11-22 22:32:55', '2024-11-30 00:57:14', '5', 'Hydraulic leak', 'MTC-6L4K4', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-5454', 'VT-ABC', 'Inspection', 'SEC-QXY4X', '2024-12-23 20:18:04', '2024-11-10 08:24:42', '5', 'Hydraulic leak', 'CC-OYVQF', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-5050', 'VT-ABC', 'Inspection', 'SEC-YDQZL', '2024-12-29 14:45:38', '2024-12-21 18:21:56', '5', 'Hydraulic leak', 'RET-TTN5I', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-7132', 'VT-ABC', 'Inspection', 'GH-B5DRM', '2024-11-08 19:56:45', '2024-11-10 23:20:58', '5', 'Hydraulic leak', 'GH-9MR9Q', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-5218', 'VT-ABC', 'Inspection', 'GH-6XEIR', '2024-10-02 03:49:11', '2024-12-05 18:17:41', '5', 'Hydraulic leak', 'GH-5E94U', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-1264', 'VT-ABC', 'Inspection', 'RET-SOTU1', '2024-12-12 02:54:08', '2024-10-05 09:32:18', '5', 'Hydraulic leak', 'SEC-H98SV', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-1139', 'VT-ABC', 'Inspection', 'GH-DZQUS', '2024-11-07 09:32:09', '2024-11-20 15:11:34', '5', 'Hydraulic leak', 'CC-BXQHY', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-3754', 'VT-ABC', 'Inspection', 'MTC-JFM46', '2024-12-25 04:33:44', '2024-10-09 14:37:12', '5', 'Hydraulic leak', 'RET-MNB22', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-8099', 'VT-ABC', 'Inspection', 'MTC-MS3B0', '2024-11-23 19:36:07', '2024-10-03 07:43:20', '5', 'Hydraulic leak', 'MTC-AIO3G', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-7378', 'VT-ABC', 'Inspection', 'SEC-3YJV2', '2024-10-15 01:55:41', '2024-11-10 06:51:49', '5', 'Hydraulic leak', 'MTC-BQELU', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-6661', 'VT-ABC', 'Inspection', 'OPS-E4L86', '2024-10-09 14:35:59', '2024-12-16 14:07:42', '5', 'Hydraulic leak', 'OPS-OOCGI', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-6725', 'VT-ABC', 'Inspection', 'RET-EX36R', '2024-11-12 21:56:57', '2024-12-25 14:43:58', '5', 'Hydraulic leak', 'GH-FWXEE', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-6211', 'VT-ABC', 'Inspection', 'MTC-0015Y', '2024-12-29 17:46:00', '2024-10-09 15:39:02', '5', 'Hydraulic leak', 'MTC-1RTW4', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-1272', 'VT-ABC', 'Inspection', 'OPS-1NREO', '2024-11-28 12:27:50', '2024-11-02 09:31:15', '5', 'Hydraulic leak', 'CC-4TI36', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-9814', 'VT-ABC', 'Inspection', 'OPS-7EJ02', '2024-10-20 00:31:09', '2024-12-23 08:58:34', '5', 'Hydraulic leak', 'MTC-UR08E', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-6426', 'VT-ABC', 'Inspection', 'RET-U43XD', '2024-11-14 12:24:44', '2024-10-24 07:02:18', '5', 'Hydraulic leak', 'CC-8YPDO', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-3346', 'VT-ABC', 'Inspection', 'MTC-MCCBY', '2024-10-02 11:14:32', '2024-12-14 00:31:30', '5', 'Hydraulic leak', 'OPS-NXZ5T', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-5431', 'VT-ABC', 'Inspection', 'SEC-WP69O', '2024-10-25 06:41:42', '2024-11-07 17:27:01', '5', 'Hydraulic leak', 'RET-WQWWF', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-6389', 'VT-ABC', 'Inspection', 'CC-CMXS5', '2024-10-17 16:23:46', '2024-11-15 16:21:36', '5', 'Hydraulic leak', 'CC-YIYAJ', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-6606', 'VT-ABC', 'Inspection', 'CC-WW3A2', '2024-11-10 18:18:35', '2024-11-11 18:38:47', '5', 'Hydraulic leak', 'RET-4PZY1', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-4769', 'VT-ABC', 'Inspection', 'OPS-QZBDN', '2024-10-25 00:16:02', '2024-10-01 23:26:44', '5', 'Hydraulic leak', 'OPS-O92ML', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-4562', 'VT-ABC', 'Inspection', 'GH-MIMUF', '2024-10-24 18:47:36', '2024-11-10 00:36:45', '5', 'Hydraulic leak', 'RET-Q2BYX', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-8442', 'VT-ABC', 'Inspection', 'RET-0SILP', '2024-11-07 13:12:26', '2024-11-13 22:53:38', '5', 'Hydraulic leak', 'OPS-MEEP9', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-6883', 'VT-ABC', 'Inspection', 'MTC-ZO9M2', '2024-12-12 08:53:58', '2024-12-11 08:37:45', '5', 'Hydraulic leak', 'GH-T05WF', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-9897', 'VT-ABC', 'Inspection', 'GH-RXZ38', '2024-10-03 03:43:03', '2024-11-13 17:24:18', '5', 'Hydraulic leak', 'CC-6M4NM', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-9369', 'VT-ABC', 'Inspection', 'SEC-HJM8D', '2024-10-24 01:50:28', '2024-11-07 17:46:54', '5', 'Hydraulic leak', 'OPS-CW8EW', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-2447', 'VT-ABC', 'Inspection', 'SEC-Y9D2N', '2024-12-30 09:16:37', '2024-10-12 23:42:13', '5', 'Hydraulic leak', 'OPS-WKFN4', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-2395', 'VT-ABC', 'Inspection', 'MTC-NTCL7', '2024-10-25 17:58:34', '2024-11-29 03:56:22', '5', 'Hydraulic leak', 'SEC-N60SI', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-3459', 'VT-ABC', 'Inspection', 'GH-3VE2P', '2024-10-27 12:08:21', '2024-12-03 08:25:34', '5', 'Hydraulic leak', 'SEC-W9FHR', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-1558', 'VT-ABC', 'Inspection', 'OPS-LMZG8', '2024-12-01 05:06:25', '2024-12-07 03:14:41', '5', 'Hydraulic leak', 'GH-3EY7K', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-6033', 'VT-ABC', 'Inspection', 'OPS-7CP3E', '2024-10-19 19:13:30', '2024-10-19 11:51:44', '5', 'Hydraulic leak', 'RET-YAG2C', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-2510', 'VT-ABC', 'Inspection', 'MTC-4BTKQ', '2024-10-17 15:49:58', '2024-12-24 07:03:39', '5', 'Hydraulic leak', 'GH-XND1T', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-1687', 'VT-ABC', 'Inspection', 'CC-LFXFY', '2024-11-03 23:05:51', '2024-12-09 06:54:19', '5', 'Hydraulic leak', 'CC-UEZRG', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-9313', 'VT-ABC', 'Inspection', 'SEC-NH261', '2024-11-05 23:28:06', '2024-10-01 04:35:07', '5', 'Hydraulic leak', 'OPS-C7H94', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-6659', 'VT-ABC', 'Inspection', 'CC-IGJBM', '2024-12-11 08:49:36', '2024-12-23 02:57:31', '5', 'Hydraulic leak', 'CC-4P58O', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-3148', 'VT-ABC', 'Inspection', 'CC-NNRAZ', '2024-11-15 23:41:42', '2024-12-21 21:48:46', '5', 'Hydraulic leak', 'CC-RX96H', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-8198', 'VT-ABC', 'Inspection', 'CC-82EUN', '2024-10-04 01:46:56', '2024-12-24 08:47:47', '5', 'Hydraulic leak', 'CC-DNGUU', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-2058', 'VT-ABC', 'Inspection', 'GH-PSWXB', '2024-12-28 22:47:57', '2024-11-15 11:41:47', '5', 'Hydraulic leak', 'CC-Q3G1V', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-2449', 'VT-ABC', 'Inspection', 'RET-BQ72K', '2024-10-28 06:18:24', '2024-12-08 08:12:41', '5', 'Hydraulic leak', 'GH-R99SZ', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-7876', 'VT-ABC', 'Inspection', 'CC-AKVSS', '2024-11-11 01:39:26', '2024-12-10 10:55:43', '5', 'Hydraulic leak', 'SEC-8HS1V', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-7304', 'VT-ABC', 'Inspection', 'CC-U8QVC', '2024-11-01 16:06:41', '2024-10-01 16:34:15', '5', 'Hydraulic leak', 'CC-4JVV5', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-5600', 'VT-ABC', 'Inspection', 'OPS-A5524', '2024-11-28 14:06:07', '2024-12-24 09:23:08', '5', 'Hydraulic leak', 'CC-FR5EH', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-7305', 'VT-ABC', 'Inspection', 'OPS-J8HN5', '2024-12-14 06:25:33', '2024-10-26 17:15:37', '5', 'Hydraulic leak', 'CC-KVNO3', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-5185', 'VT-ABC', 'Inspection', 'MTC-4QTU7', '2024-12-12 08:37:06', '2024-12-28 03:48:36', '5', 'Hydraulic leak', 'SEC-GYERG', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-1248', 'VT-ABC', 'Inspection', 'RET-L471E', '2024-10-30 12:31:58', '2024-12-23 09:33:04', '5', 'Hydraulic leak', 'CC-OITW2', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-2483', 'VT-ABC', 'Inspection', 'OPS-BKPGG', '2024-12-29 10:35:56', '2024-11-23 05:05:02', '5', 'Hydraulic leak', 'MTC-ECJUV', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-8644', 'VT-ABC', 'Inspection', 'MTC-P8PO2', '2024-12-26 14:09:00', '2024-12-20 21:46:02', '5', 'Hydraulic leak', 'MTC-5PFU3', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-7325', 'VT-ABC', 'Inspection', 'OPS-Q7FCW', '2024-12-03 21:22:18', '2024-11-05 04:39:44', '5', 'Hydraulic leak', 'RET-4YLIT', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-5879', 'VT-ABC', 'Inspection', 'GH-HQT0F', '2024-11-07 21:13:22', '2024-12-09 11:30:34', '5', 'Hydraulic leak', 'MTC-TLX07', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-6941', 'VT-ABC', 'Inspection', 'SEC-5YRKE', '2024-11-30 16:52:55', '2024-10-21 23:52:45', '5', 'Hydraulic leak', 'MTC-EZC3M', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-8336', 'VT-ABC', 'Inspection', 'MTC-94157', '2024-10-17 09:47:08', '2024-10-07 22:17:53', '5', 'Hydraulic leak', 'SEC-VM7FR', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-4382', 'VT-ABC', 'Inspection', 'CC-KHQ5N', '2024-10-23 15:59:52', '2024-10-22 05:56:06', '5', 'Hydraulic leak', 'MTC-31RU6', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-9877', 'VT-ABC', 'Inspection', 'SEC-32RTH', '2024-10-15 12:54:41', '2024-10-18 19:02:08', '5', 'Hydraulic leak', 'RET-SZKFQ', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-4737', 'VT-ABC', 'Inspection', 'GH-TSDXG', '2024-11-14 12:44:07', '2024-10-20 13:39:57', '5', 'Hydraulic leak', 'SEC-6ZRL1', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-7869', 'VT-ABC', 'Inspection', 'SEC-7FJVZ', '2024-10-23 17:22:24', '2024-12-22 07:07:36', '5', 'Hydraulic leak', 'RET-WBJDX', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-4961', 'VT-ABC', 'Inspection', 'RET-FVEU1', '2024-12-19 17:05:26', '2024-11-10 23:20:33', '5', 'Hydraulic leak', 'GH-MQCBV', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-1087', 'VT-ABC', 'Inspection', 'SEC-KW5P1', '2024-12-09 14:19:38', '2024-11-09 12:58:58', '5', 'Hydraulic leak', 'CC-HZDZZ', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-6064', 'VT-ABC', 'Inspection', 'MTC-8THQ5', '2024-10-16 04:32:28', '2024-11-23 23:45:47', '5', 'Hydraulic leak', 'MTC-AAN4Z', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-2365', 'VT-ABC', 'Inspection', 'CC-SSH4Y', '2024-11-22 10:17:27', '2024-11-02 23:29:25', '5', 'Hydraulic leak', 'RET-VJ36G', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-8343', 'VT-ABC', 'Inspection', 'SEC-YR438', '2024-11-07 10:31:45', '2024-12-23 10:35:31', '5', 'Hydraulic leak', 'CC-PZKM0', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-8079', 'VT-ABC', 'Inspection', 'SEC-4DOOU', '2024-10-06 14:45:18', '2024-10-17 20:26:31', '5', 'Hydraulic leak', 'MTC-ZQ7WS', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-8507', 'VT-ABC', 'Inspection', 'OPS-J9D44', '2024-12-08 14:56:40', '2024-12-19 13:57:27', '5', 'Hydraulic leak', 'MTC-4XZXV', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-1851', 'VT-ABC', 'Inspection', 'SEC-4MSDH', '2024-10-11 04:45:12', '2024-11-06 11:24:27', '5', 'Hydraulic leak', 'OPS-RLEMR', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-7204', 'VT-ABC', 'Inspection', 'GH-DC5YW', '2024-10-09 21:36:46', '2024-11-27 08:35:29', '5', 'Hydraulic leak', 'GH-P8I2Q', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-3450', 'VT-ABC', 'Inspection', 'RET-W74GE', '2024-12-21 16:58:45', '2024-11-18 11:44:24', '5', 'Hydraulic leak', 'GH-ZFE84', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-9745', 'VT-ABC', 'Inspection', 'GH-I0ONQ', '2024-11-12 23:37:09', '2024-10-18 03:09:21', '5', 'Hydraulic leak', 'OPS-6OGDJ', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-5117', 'VT-ABC', 'Inspection', 'SEC-CZMPV', '2024-12-25 07:47:12', '2024-11-25 05:46:26', '5', 'Hydraulic leak', 'MTC-X2OG3', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-2572', 'VT-ABC', 'Inspection', 'MTC-DNF9S', '2024-10-26 21:19:05', '2024-10-14 10:51:32', '5', 'Hydraulic leak', 'MTC-DXI73', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-5603', 'VT-ABC', 'Inspection', 'SEC-9U5JQ', '2024-11-20 03:29:00', '2024-12-25 09:03:20', '5', 'Hydraulic leak', 'CC-Q9VDP', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-3832', 'VT-ABC', 'Inspection', 'OPS-E2CHH', '2024-10-17 03:23:23', '2024-11-02 18:50:52', '5', 'Hydraulic leak', 'GH-2VRDF', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-1439', 'VT-ABC', 'Inspection', 'CC-EZ1EL', '2024-10-11 13:38:39', '2024-10-13 20:37:29', '5', 'Hydraulic leak', 'OPS-5758V', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-9399', 'VT-ABC', 'Inspection', 'SEC-9FKYD', '2024-12-26 10:41:10', '2024-11-02 03:12:53', '5', 'Hydraulic leak', 'GH-TZGO8', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-7480', 'VT-ABC', 'Inspection', 'CC-9XLC1', '2024-11-22 18:26:25', '2024-12-20 22:58:07', '5', 'Hydraulic leak', 'OPS-KRT5I', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-8925', 'VT-ABC', 'Inspection', 'GH-UICU5', '2024-11-01 18:01:19', '2024-10-11 02:07:38', '5', 'Hydraulic leak', 'SEC-08YW3', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-1939', 'VT-ABC', 'Inspection', 'MTC-0N6LY', '2024-11-27 10:19:27', '2024-12-15 19:17:03', '5', 'Hydraulic leak', 'GH-VDA7T', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-3054', 'VT-ABC', 'Inspection', 'GH-GEBC7', '2024-12-24 15:24:18', '2024-10-08 00:48:29', '5', 'Hydraulic leak', 'OPS-V2APX', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-6946', 'VT-ABC', 'Inspection', 'GH-GW22F', '2024-10-25 05:06:04', '2024-10-29 07:41:44', '5', 'Hydraulic leak', 'CC-NAQGK', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-1027', 'VT-ABC', 'Inspection', 'GH-OGONH', '2024-12-30 21:54:18', '2024-11-03 21:05:55', '5', 'Hydraulic leak', 'OPS-B1LYU', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-7104', 'VT-ABC', 'Inspection', 'CC-TEHOJ', '2024-10-12 12:12:49', '2024-10-18 06:55:32', '5', 'Hydraulic leak', 'SEC-7BH3Y', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-5580', 'VT-ABC', 'Inspection', 'OPS-WAMG7', '2024-11-14 09:50:43', '2024-12-09 14:49:30', '5', 'Hydraulic leak', 'MTC-TEIIP', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-9206', 'VT-ABC', 'Inspection', 'GH-PCN2U', '2024-10-22 14:16:31', '2024-10-01 00:40:13', '5', 'Hydraulic leak', 'GH-IL5XY', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-1577', 'VT-ABC', 'Inspection', 'RET-F6KFT', '2024-10-08 11:38:44', '2024-11-06 18:24:11', '5', 'Hydraulic leak', 'CC-MEDGY', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-7606', 'VT-ABC', 'Inspection', 'OPS-GGB5U', '2024-11-26 09:56:33', '2024-10-03 18:36:49', '5', 'Hydraulic leak', 'MTC-1CLZT', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-6516', 'VT-ABC', 'Inspection', 'OPS-FCK0T', '2024-12-19 01:08:41', '2024-10-31 14:27:29', '5', 'Hydraulic leak', 'OPS-JIWJO', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-1412', 'VT-ABC', 'Inspection', 'RET-CNAJ5', '2024-11-23 21:10:39', '2024-12-09 20:11:18', '5', 'Hydraulic leak', 'MTC-XVRV6', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-1336', 'VT-ABC', 'Inspection', 'GH-FU1T1', '2024-12-15 18:15:35', '2024-10-28 05:54:03', '5', 'Hydraulic leak', 'CC-6SDN6', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-5895', 'VT-ABC', 'Inspection', 'MTC-U6JEL', '2024-11-06 21:22:52', '2024-10-30 14:54:49', '5', 'Hydraulic leak', 'SEC-ZW773', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-9785', 'VT-ABC', 'Inspection', 'SEC-AOTTU', '2024-12-15 01:28:05', '2024-11-05 16:48:42', '5', 'Hydraulic leak', 'GH-CQ6O0', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-5346', 'VT-ABC', 'Inspection', 'CC-NDUBP', '2024-12-08 01:20:20', '2024-11-23 22:16:45', '5', 'Hydraulic leak', 'GH-NOEGD', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-5849', 'VT-ABC', 'Inspection', 'SEC-9AU59', '2024-12-15 05:35:28', '2024-11-09 04:24:38', '5', 'Hydraulic leak', 'SEC-MEHIO', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-1328', 'VT-ABC', 'Inspection', 'CC-RDIQ2', '2024-12-06 16:19:12', '2024-10-16 16:17:23', '5', 'Hydraulic leak', 'MTC-F4MOX', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-4522', 'VT-ABC', 'Inspection', 'RET-DSRB9', '2024-11-16 09:53:18', '2024-12-22 12:06:52', '5', 'Hydraulic leak', 'OPS-8FZ7Y', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-6961', 'VT-ABC', 'Inspection', 'CC-01XPW', '2024-11-10 16:10:04', '2024-10-13 01:10:34', '5', 'Hydraulic leak', 'RET-A9JUT', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-3505', 'VT-ABC', 'Inspection', 'GH-9ICP9', '2024-11-15 18:10:05', '2024-10-12 01:08:09', '5', 'Hydraulic leak', 'SEC-46F3M', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-3755', 'VT-ABC', 'Inspection', 'GH-PYMKM', '2024-11-07 01:30:57', '2024-12-07 21:41:13', '5', 'Hydraulic leak', 'SEC-15OSY', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-3739', 'VT-ABC', 'Inspection', 'GH-YC2C6', '2024-10-07 15:31:22', '2024-11-07 17:35:36', '5', 'Hydraulic leak', 'MTC-E6HI7', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-5878', 'VT-ABC', 'Inspection', 'OPS-B5W1Y', '2024-12-23 22:56:50', '2024-12-25 04:20:55', '5', 'Hydraulic leak', 'MTC-3FMMJ', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-1772', 'VT-ABC', 'Inspection', 'OPS-AIQFZ', '2024-12-15 17:39:53', '2024-10-23 01:03:24', '5', 'Hydraulic leak', 'MTC-IASOD', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-4406', 'VT-ABC', 'Inspection', 'GH-POQOA', '2024-10-21 18:48:51', '2024-11-06 02:54:44', '5', 'Hydraulic leak', 'MTC-QTX82', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-5505', 'VT-ABC', 'Inspection', 'MTC-GEEMO', '2024-12-17 22:24:26', '2024-11-05 01:47:04', '5', 'Hydraulic leak', 'MTC-FEGQU', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-6463', 'VT-ABC', 'Inspection', 'SEC-0UF4P', '2024-10-27 18:32:27', '2024-10-29 11:04:57', '5', 'Hydraulic leak', 'SEC-2DT6F', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-1331', 'VT-ABC', 'Inspection', 'RET-T1UZR', '2024-12-25 01:17:26', '2024-12-29 14:12:24', '5', 'Hydraulic leak', 'SEC-XAG2V', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-9903', 'VT-ABC', 'Inspection', 'CC-2KA8D', '2024-11-24 21:05:42', '2024-10-10 09:44:25', '5', 'Hydraulic leak', 'SEC-A7PPL', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-7707', 'VT-ABC', 'Inspection', 'GH-6ZHRN', '2024-11-27 10:20:42', '2024-11-04 14:45:05', '5', 'Hydraulic leak', 'SEC-4ZCAZ', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-4540', 'VT-ABC', 'Inspection', 'OPS-GEPA6', '2024-12-29 11:37:48', '2024-12-26 21:42:44', '5', 'Hydraulic leak', 'RET-BO4KH', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-3208', 'VT-ABC', 'Inspection', 'OPS-K3L48', '2024-10-25 14:54:04', '2024-12-15 13:04:16', '5', 'Hydraulic leak', 'MTC-QZXM8', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-1542', 'VT-ABC', 'Inspection', 'MTC-QO82H', '2024-12-03 13:29:21', '2024-12-06 00:38:24', '5', 'Hydraulic leak', 'RET-F2SP7', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-2029', 'VT-ABC', 'Inspection', 'GH-ULTVC', '2024-10-07 16:23:30', '2024-11-03 04:32:18', '5', 'Hydraulic leak', 'OPS-IEP9Y', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-2949', 'VT-ABC', 'Inspection', 'GH-5026X', '2024-12-08 03:44:30', '2024-11-10 18:55:02', '5', 'Hydraulic leak', 'SEC-WV6KN', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-9647', 'VT-ABC', 'Inspection', 'CC-SLE29', '2024-11-25 17:58:05', '2024-10-14 06:41:00', '5', 'Hydraulic leak', 'GH-N44X1', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-4445', 'VT-ABC', 'Inspection', 'CC-JEDZ1', '2024-10-19 09:44:58', '2024-12-20 16:44:35', '5', 'Hydraulic leak', 'OPS-4P7SY', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-2059', 'VT-ABC', 'Inspection', 'OPS-Z62KB', '2024-12-07 03:40:13', '2024-12-06 21:59:36', '5', 'Hydraulic leak', 'RET-RXQFV', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-2827', 'VT-ABC', 'Inspection', 'CC-K9TML', '2024-10-04 00:32:17', '2024-11-13 13:48:12', '5', 'Hydraulic leak', 'CC-NJL6Q', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-7256', 'VT-ABC', 'Inspection', 'CC-N45CN', '2024-11-09 15:58:56', '2024-10-31 15:15:03', '5', 'Hydraulic leak', 'MTC-HV6G0', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-9451', 'VT-ABC', 'Inspection', 'SEC-H8LK6', '2024-11-18 13:12:11', '2024-11-28 06:50:13', '5', 'Hydraulic leak', 'GH-PW0W6', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-9522', 'VT-ABC', 'Inspection', 'CC-9E6PA', '2024-10-13 00:34:32', '2024-10-01 19:31:36', '5', 'Hydraulic leak', 'OPS-C89H2', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-3312', 'VT-ABC', 'Inspection', 'MTC-T732G', '2024-10-24 14:15:25', '2024-11-04 21:22:05', '5', 'Hydraulic leak', 'MTC-MGHU5', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-3091', 'VT-ABC', 'Inspection', 'GH-0QV61', '2024-10-27 20:37:30', '2024-11-21 00:16:42', '5', 'Hydraulic leak', 'SEC-9V6BD', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-2804', 'VT-ABC', 'Inspection', 'OPS-D79M9', '2024-12-06 17:48:47', '2024-10-13 06:40:42', '5', 'Hydraulic leak', 'SEC-CJLKS', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-1733', 'VT-ABC', 'Inspection', 'GH-FF3F9', '2024-12-16 14:57:55', '2024-10-04 01:38:19', '5', 'Hydraulic leak', 'CC-H97B5', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-9391', 'VT-ABC', 'Inspection', 'SEC-DOGNT', '2024-11-26 01:15:26', '2024-10-27 10:15:11', '5', 'Hydraulic leak', 'CC-F0UA7', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-1715', 'VT-ABC', 'Inspection', 'SEC-UM4P2', '2024-10-08 17:31:21', '2024-11-27 13:01:52', '5', 'Hydraulic leak', 'CC-2KTI9', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-7836', 'VT-ABC', 'Inspection', 'SEC-L962E', '2024-11-15 22:04:12', '2024-11-04 22:21:29', '5', 'Hydraulic leak', 'RET-C33PF', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-7446', 'VT-ABC', 'Inspection', 'OPS-U11XT', '2024-12-01 15:43:28', '2024-12-08 21:29:45', '5', 'Hydraulic leak', 'CC-AGGKS', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-1755', 'VT-ABC', 'Inspection', 'SEC-F84WD', '2024-11-24 19:05:38', '2024-11-24 11:40:52', '5', 'Hydraulic leak', 'GH-6TTK3', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-2936', 'VT-ABC', 'Inspection', 'OPS-40KFB', '2024-11-11 02:07:27', '2024-11-03 15:36:01', '5', 'Hydraulic leak', 'SEC-30K68', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-4943', 'VT-ABC', 'Inspection', 'OPS-65GC9', '2024-12-28 04:52:29', '2024-12-29 13:51:09', '5', 'Hydraulic leak', 'RET-QEWW0', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-5782', 'VT-ABC', 'Inspection', 'GH-VMGQ2', '2024-10-08 03:31:06', '2024-11-23 12:27:16', '5', 'Hydraulic leak', 'CC-D24P2', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-4755', 'VT-ABC', 'Inspection', 'MTC-4C7IB', '2024-10-12 15:55:07', '2024-10-09 05:36:00', '5', 'Hydraulic leak', 'CC-1V9XV', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-4232', 'VT-ABC', 'Inspection', 'OPS-3MV98', '2024-11-21 23:46:23', '2024-11-07 14:16:15', '5', 'Hydraulic leak', 'CC-XHLQJ', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-9070', 'VT-ABC', 'Inspection', 'RET-18RFD', '2024-12-23 08:11:39', '2024-10-08 07:59:49', '5', 'Hydraulic leak', 'RET-CJBZU', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-1340', 'VT-ABC', 'Inspection', 'CC-8SM8G', '2024-11-07 08:01:13', '2024-12-10 07:36:44', '5', 'Hydraulic leak', 'SEC-2HE20', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-1503', 'VT-ABC', 'Inspection', 'SEC-5DHNO', '2024-11-24 15:56:20', '2024-11-09 13:45:23', '5', 'Hydraulic leak', 'SEC-QULXD', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-3509', 'VT-ABC', 'Inspection', 'OPS-U39SY', '2024-10-29 10:58:51', '2024-11-27 21:31:07', '5', 'Hydraulic leak', 'CC-1KI8F', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-3653', 'VT-ABC', 'Inspection', 'OPS-DUPGA', '2024-10-06 16:16:35', '2024-10-18 01:44:58', '5', 'Hydraulic leak', 'GH-OFMWB', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-6647', 'VT-ABC', 'Inspection', 'SEC-PMILR', '2024-11-18 17:42:28', '2024-11-11 05:27:40', '5', 'Hydraulic leak', 'OPS-H5AD4', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-5506', 'VT-ABC', 'Inspection', 'CC-O8SHA', '2024-11-10 21:23:52', '2024-12-03 19:29:34', '5', 'Hydraulic leak', 'OPS-Y2VH5', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-3393', 'VT-ABC', 'Inspection', 'GH-6TECY', '2024-11-29 13:27:57', '2024-11-07 09:07:19', '5', 'Hydraulic leak', 'MTC-WC03L', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-9334', 'VT-ABC', 'Inspection', 'OPS-YNKLD', '2024-10-08 07:47:24', '2024-12-19 11:44:10', '5', 'Hydraulic leak', 'OPS-AHV22', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-4239', 'VT-ABC', 'Inspection', 'OPS-V0IQC', '2024-12-26 11:46:36', '2024-11-25 16:03:56', '5', 'Hydraulic leak', 'CC-6O9LJ', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-5898', 'VT-ABC', 'Inspection', 'SEC-05ZQR', '2024-12-17 08:34:33', '2024-10-13 03:45:15', '5', 'Hydraulic leak', 'MTC-OKDLM', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-4720', 'VT-ABC', 'Inspection', 'OPS-7W8KT', '2024-12-12 14:11:07', '2024-12-12 09:10:21', '5', 'Hydraulic leak', 'MTC-PMIFJ', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-8127', 'VT-ABC', 'Inspection', 'RET-H3ZBN', '2024-10-19 16:50:20', '2024-10-15 14:43:17', '5', 'Hydraulic leak', 'MTC-2NIMV', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-4489', 'VT-ABC', 'Inspection', 'OPS-KOD19', '2024-10-05 06:04:22', '2024-12-01 08:48:07', '5', 'Hydraulic leak', 'RET-MNPZB', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-7845', 'VT-ABC', 'Inspection', 'MTC-UXYRB', '2024-12-25 13:42:20', '2024-12-22 17:35:16', '5', 'Hydraulic leak', 'OPS-K9SIS', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-1462', 'VT-ABC', 'Inspection', 'OPS-X3CW7', '2024-11-24 22:14:37', '2024-10-18 04:11:29', '5', 'Hydraulic leak', 'SEC-7KNM6', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-1800', 'VT-ABC', 'Inspection', 'RET-PMW5X', '2024-11-12 19:43:43', '2024-10-29 22:24:18', '5', 'Hydraulic leak', 'MTC-KIPA9', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-2596', 'VT-ABC', 'Inspection', 'RET-2C7I6', '2024-10-14 08:49:02', '2024-11-26 05:37:37', '5', 'Hydraulic leak', 'GH-5YX99', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-1615', 'VT-ABC', 'Inspection', 'MTC-MYF2M', '2024-11-03 21:20:09', '2024-12-29 02:24:35', '5', 'Hydraulic leak', 'SEC-FVERP', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-4526', 'VT-ABC', 'Inspection', 'GH-6OUJX', '2024-12-05 04:28:29', '2024-11-19 05:19:01', '5', 'Hydraulic leak', 'RET-DG6DD', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-3778', 'VT-ABC', 'Inspection', 'RET-RNHBG', '2024-12-08 22:04:12', '2024-10-15 09:49:42', '5', 'Hydraulic leak', 'MTC-ZOJV6', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-5735', 'VT-ABC', 'Inspection', 'OPS-C5W3N', '2024-11-20 22:54:29', '2024-11-21 17:45:50', '5', 'Hydraulic leak', 'GH-1BATP', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-2531', 'VT-ABC', 'Inspection', 'CC-FCW23', '2024-12-02 20:55:01', '2024-10-18 16:11:12', '5', 'Hydraulic leak', 'CC-QX4N3', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-4409', 'VT-ABC', 'Inspection', 'GH-JV7MP', '2024-10-08 09:25:04', '2024-10-09 20:03:18', '5', 'Hydraulic leak', 'GH-CUXIF', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-1242', 'VT-ABC', 'Inspection', 'RET-ZBI8W', '2024-12-01 22:51:15', '2024-11-07 23:21:22', '5', 'Hydraulic leak', 'GH-PH3V6', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-6695', 'VT-ABC', 'Inspection', 'MTC-OTV32', '2024-11-26 02:04:57', '2024-12-12 09:30:12', '5', 'Hydraulic leak', 'CC-OEJ56', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-1464', 'VT-ABC', 'Inspection', 'RET-831WY', '2024-10-22 23:34:02', '2024-10-15 16:19:05', '5', 'Hydraulic leak', 'CC-IR6ML', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-6892', 'VT-ABC', 'Inspection', 'GH-U6L4T', '2024-11-11 19:02:08', '2024-11-30 10:59:07', '5', 'Hydraulic leak', 'RET-MIISF', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-5902', 'VT-ABC', 'Inspection', 'RET-NJ2GT', '2024-12-26 05:48:40', '2024-12-01 00:15:15', '5', 'Hydraulic leak', 'GH-CNC8K', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-5346', 'VT-ABC', 'Inspection', 'CC-BWCXR', '2024-11-24 01:36:03', '2024-10-21 06:43:45', '5', 'Hydraulic leak', 'SEC-2YEKS', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-1639', 'VT-ABC', 'Inspection', 'CC-D3PVK', '2024-10-08 05:26:15', '2024-12-30 23:08:10', '5', 'Hydraulic leak', 'MTC-JYV1P', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-5283', 'VT-ABC', 'Inspection', 'GH-NCHL0', '2024-11-06 06:24:38', '2024-12-05 21:52:50', '5', 'Hydraulic leak', 'SEC-12HHM', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-1104', 'VT-ABC', 'Inspection', 'SEC-95X36', '2024-11-05 11:05:55', '2024-11-22 02:50:04', '5', 'Hydraulic leak', 'OPS-EYQYI', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-5354', 'VT-ABC', 'Inspection', 'RET-48EDY', '2024-12-14 20:02:15', '2024-11-10 09:22:51', '5', 'Hydraulic leak', 'MTC-OM9VN', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-3782', 'VT-ABC', 'Inspection', 'SEC-OX22H', '2024-12-28 13:11:01', '2024-11-28 03:31:15', '5', 'Hydraulic leak', 'MTC-YW2OF', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-3300', 'VT-ABC', 'Inspection', 'GH-I10FP', '2024-12-03 18:07:53', '2024-12-18 22:41:35', '5', 'Hydraulic leak', 'SEC-AFQ90', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-1569', 'VT-ABC', 'Inspection', 'RET-6S3I3', '2024-12-01 19:06:50', '2024-12-11 07:26:44', '5', 'Hydraulic leak', 'OPS-Q5PG8', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-5055', 'VT-ABC', 'Inspection', 'OPS-IWACI', '2024-11-26 13:28:14', '2024-10-30 07:24:22', '5', 'Hydraulic leak', 'OPS-YR7WL', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-1419', 'VT-ABC', 'Inspection', 'MTC-D5UDL', '2024-10-19 23:48:34', '2024-11-15 02:14:06', '5', 'Hydraulic leak', 'CC-8A8CE', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-6895', 'VT-ABC', 'Inspection', 'CC-Z9OL7', '2024-11-20 07:49:32', '2024-11-28 02:16:22', '5', 'Hydraulic leak', 'GH-OYAV5', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-3427', 'VT-ABC', 'Inspection', 'OPS-GOL2E', '2024-11-11 11:23:35', '2024-11-10 05:21:32', '5', 'Hydraulic leak', 'MTC-23OCS', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-8010', 'VT-ABC', 'Inspection', 'CC-AA3MG', '2024-10-30 11:02:43', '2024-10-13 10:46:55', '5', 'Hydraulic leak', 'OPS-74MCW', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-2504', 'VT-ABC', 'Inspection', 'GH-L8X1R', '2024-11-10 09:33:41', '2024-12-25 19:27:21', '5', 'Hydraulic leak', 'CC-QJ0I6', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-9007', 'VT-ABC', 'Inspection', 'RET-9MROW', '2024-10-19 11:10:01', '2024-10-16 12:39:25', '5', 'Hydraulic leak', 'MTC-GPG4Y', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-2028', 'VT-ABC', 'Inspection', 'MTC-M7WZZ', '2024-10-07 12:34:58', '2024-10-15 03:37:00', '5', 'Hydraulic leak', 'OPS-G7PJJ', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-9299', 'VT-ABC', 'Inspection', 'OPS-DAFZ9', '2024-10-25 18:12:54', '2024-12-03 17:11:10', '5', 'Hydraulic leak', 'MTC-HUMWR', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-3282', 'VT-ABC', 'Inspection', 'CC-XOFMW', '2024-12-09 15:37:19', '2024-10-11 03:46:14', '5', 'Hydraulic leak', 'CC-0IE6N', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-8459', 'VT-ABC', 'Inspection', 'GH-KBVYS', '2024-10-06 11:20:00', '2024-11-16 01:38:13', '5', 'Hydraulic leak', 'CC-ZY5C1', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-7821', 'VT-ABC', 'Inspection', 'OPS-1O1IM', '2024-12-06 21:03:22', '2024-11-03 12:43:17', '5', 'Hydraulic leak', 'GH-R8JNZ', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-1463', 'VT-ABC', 'Inspection', 'MTC-BSZ3H', '2024-10-25 11:51:50', '2024-12-18 08:19:12', '5', 'Hydraulic leak', 'RET-D48JI', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-6091', 'VT-ABC', 'Inspection', 'OPS-SVZIS', '2024-12-29 04:10:47', '2024-10-04 14:06:04', '5', 'Hydraulic leak', 'RET-38Q5G', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-4129', 'VT-ABC', 'Inspection', 'CC-S5BO4', '2024-11-29 23:16:39', '2024-11-14 06:44:21', '5', 'Hydraulic leak', 'CC-RE8SG', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-3590', 'VT-ABC', 'Inspection', 'CC-C2VIU', '2024-11-17 19:20:38', '2024-10-11 00:22:19', '5', 'Hydraulic leak', 'RET-EMNVT', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-5089', 'VT-ABC', 'Inspection', 'SEC-12MJB', '2024-11-27 06:00:39', '2024-12-06 11:56:23', '5', 'Hydraulic leak', 'OPS-UXT5R', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-3004', 'VT-ABC', 'Inspection', 'RET-VQJ9G', '2024-12-29 01:56:50', '2024-11-24 01:07:18', '5', 'Hydraulic leak', 'GH-R2SC1', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-7832', 'VT-ABC', 'Inspection', 'OPS-YZ95K', '2024-10-26 05:32:58', '2024-11-13 10:34:34', '5', 'Hydraulic leak', 'RET-GWQC2', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-4953', 'VT-ABC', 'Inspection', 'OPS-K1WN4', '2024-12-26 00:42:11', '2024-12-05 23:25:06', '5', 'Hydraulic leak', 'GH-5TPCH', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-9340', 'VT-ABC', 'Inspection', 'MTC-8YHLY', '2024-10-23 15:27:48', '2024-12-20 11:37:54', '5', 'Hydraulic leak', 'OPS-KC9UW', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-9260', 'VT-ABC', 'Inspection', 'SEC-W7KGM', '2024-11-06 19:30:24', '2024-10-09 18:07:05', '5', 'Hydraulic leak', 'OPS-H7DC6', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-7998', 'VT-ABC', 'Inspection', 'RET-AXMMF', '2024-12-19 21:36:20', '2024-10-28 20:08:56', '5', 'Hydraulic leak', 'SEC-GF992', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-8599', 'VT-ABC', 'Inspection', 'MTC-HH66P', '2024-12-26 02:00:54', '2024-11-19 00:31:30', '5', 'Hydraulic leak', 'SEC-I55C2', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-3526', 'VT-ABC', 'Inspection', 'CC-HMHYA', '2024-10-20 06:41:32', '2024-11-28 21:03:28', '5', 'Hydraulic leak', 'CC-C2WM0', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-4100', 'VT-ABC', 'Inspection', 'MTC-154X7', '2024-10-26 19:50:39', '2024-12-07 00:35:38', '5', 'Hydraulic leak', 'RET-6Y97A', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-3575', 'VT-ABC', 'Inspection', 'CC-RWNHJ', '2024-11-12 04:03:47', '2024-12-15 20:41:02', '5', 'Hydraulic leak', 'GH-D3MIJ', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-9981', 'VT-ABC', 'Inspection', 'OPS-VKOR1', '2024-12-14 14:42:32', '2024-10-01 15:36:54', '5', 'Hydraulic leak', 'GH-HQL91', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-9314', 'VT-ABC', 'Inspection', 'GH-TXQJ0', '2024-10-23 03:11:39', '2024-12-03 12:28:43', '5', 'Hydraulic leak', 'CC-0AHBS', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-9082', 'VT-ABC', 'Inspection', 'CC-RB6SJ', '2024-12-30 11:23:16', '2024-12-20 00:49:35', '5', 'Hydraulic leak', 'CC-58DG0', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-1957', 'VT-ABC', 'Inspection', 'OPS-JQOEH', '2024-11-21 01:51:31', '2024-10-24 09:24:43', '5', 'Hydraulic leak', 'GH-MQ6UT', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-9234', 'VT-ABC', 'Inspection', 'MTC-J6MIH', '2024-11-06 06:27:50', '2024-11-10 08:10:17', '5', 'Hydraulic leak', 'MTC-148KW', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-8383', 'VT-ABC', 'Inspection', 'MTC-3M0WP', '2024-12-02 15:08:37', '2024-12-16 14:25:43', '5', 'Hydraulic leak', 'SEC-SNZ9R', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-5271', 'VT-ABC', 'Inspection', 'SEC-OSPBY', '2024-11-15 23:35:52', '2024-11-08 15:30:14', '5', 'Hydraulic leak', 'RET-RQCWS', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-9630', 'VT-ABC', 'Inspection', 'RET-UY1NK', '2024-12-08 12:42:23', '2024-12-20 17:46:40', '5', 'Hydraulic leak', 'RET-1ZDVL', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-2182', 'VT-ABC', 'Inspection', 'SEC-F6Z4I', '2024-12-15 19:36:18', '2024-12-20 08:00:44', '5', 'Hydraulic leak', 'GH-N0WQL', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-4739', 'VT-ABC', 'Inspection', 'GH-EQV7E', '2024-12-04 10:54:40', '2024-11-13 09:36:14', '5', 'Hydraulic leak', 'RET-7BMVX', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-2657', 'VT-ABC', 'Inspection', 'OPS-MZ69D', '2024-11-14 16:33:00', '2024-11-15 04:55:24', '5', 'Hydraulic leak', 'MTC-M1TBW', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-4461', 'VT-ABC', 'Inspection', 'SEC-T86H8', '2024-10-09 00:34:22', '2024-10-06 11:49:08', '5', 'Hydraulic leak', 'RET-C7AVE', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-9005', 'VT-ABC', 'Inspection', 'GH-PEL0H', '2024-10-23 19:11:09', '2024-11-06 07:43:53', '5', 'Hydraulic leak', 'MTC-D3036', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-8158', 'VT-ABC', 'Inspection', 'MTC-H4TTC', '2024-11-13 19:27:24', '2024-12-01 14:31:23', '5', 'Hydraulic leak', 'GH-YDJLQ', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-9373', 'VT-ABC', 'Inspection', 'CC-D54SS', '2024-12-17 10:27:38', '2024-10-02 14:47:30', '5', 'Hydraulic leak', 'MTC-B20YK', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-3831', 'VT-ABC', 'Inspection', 'OPS-B55PK', '2024-10-11 03:44:28', '2024-12-29 13:19:03', '5', 'Hydraulic leak', 'OPS-6PNNA', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-3341', 'VT-ABC', 'Inspection', 'RET-O5GDM', '2024-11-17 19:16:27', '2024-10-09 17:34:42', '5', 'Hydraulic leak', 'RET-RJ9ZY', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-6620', 'VT-ABC', 'Inspection', 'SEC-0J9EQ', '2024-10-25 11:44:27', '2024-11-08 13:57:33', '5', 'Hydraulic leak', 'OPS-412YJ', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-1339', 'VT-ABC', 'Inspection', 'RET-5MPLP', '2024-11-27 17:05:24', '2024-12-06 18:04:57', '5', 'Hydraulic leak', 'SEC-T43DX', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-3718', 'VT-ABC', 'Inspection', 'MTC-9EUEF', '2024-11-13 05:27:57', '2024-12-23 08:32:01', '5', 'Hydraulic leak', 'GH-F6EHT', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-6019', 'VT-ABC', 'Inspection', 'RET-W4NLL', '2024-10-14 13:53:42', '2024-12-16 21:19:39', '5', 'Hydraulic leak', 'SEC-ZNCFH', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-2601', 'VT-ABC', 'Inspection', 'RET-MZZ1Q', '2024-11-01 11:29:21', '2024-10-02 06:03:33', '5', 'Hydraulic leak', 'SEC-UG4EI', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-4983', 'VT-ABC', 'Inspection', 'OPS-Z4E3A', '2024-12-13 16:57:39', '2024-10-07 07:33:24', '5', 'Hydraulic leak', 'CC-GN7AI', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-5820', 'VT-ABC', 'Inspection', 'CC-VLPKX', '2024-12-08 23:35:58', '2024-10-07 06:05:31', '5', 'Hydraulic leak', 'CC-8Q6C5', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-9598', 'VT-ABC', 'Inspection', 'GH-Z1RPI', '2024-10-06 03:18:25', '2024-11-03 16:41:00', '5', 'Hydraulic leak', 'GH-O3EXJ', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-7417', 'VT-ABC', 'Inspection', 'RET-06KYV', '2024-12-30 02:08:25', '2024-11-12 07:17:43', '5', 'Hydraulic leak', 'RET-CJ95X', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-6706', 'VT-ABC', 'Inspection', 'GH-J73YQ', '2024-10-08 15:25:21', '2024-10-20 03:32:59', '5', 'Hydraulic leak', 'OPS-H65U7', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-3745', 'VT-ABC', 'Inspection', 'CC-9DA14', '2024-10-24 02:47:42', '2024-10-30 23:53:21', '5', 'Hydraulic leak', 'RET-G11T1', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-9284', 'VT-ABC', 'Inspection', 'MTC-X6KRH', '2024-11-04 19:29:27', '2024-10-09 11:53:29', '5', 'Hydraulic leak', 'CC-ZDCXV', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-6811', 'VT-ABC', 'Inspection', 'GH-67JF3', '2024-10-18 15:22:48', '2024-12-26 02:21:15', '5', 'Hydraulic leak', 'GH-8DX0U', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-9113', 'VT-ABC', 'Inspection', 'SEC-JQU00', '2024-10-06 13:42:28', '2024-12-26 18:41:42', '5', 'Hydraulic leak', 'GH-XMC8X', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-1194', 'VT-ABC', 'Inspection', 'OPS-VVMX7', '2024-10-30 18:18:59', '2024-10-28 06:43:30', '5', 'Hydraulic leak', 'SEC-5J55I', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-2642', 'VT-ABC', 'Inspection', 'OPS-HNCVT', '2024-12-02 09:42:47', '2024-11-09 22:36:29', '5', 'Hydraulic leak', 'OPS-VQPKT', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-9938', 'VT-ABC', 'Inspection', 'CC-JC77N', '2024-12-19 17:42:53', '2024-11-25 12:23:12', '5', 'Hydraulic leak', 'SEC-SQXUJ', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-6219', 'VT-ABC', 'Inspection', 'RET-GKZED', '2024-10-14 06:17:45', '2024-10-09 20:35:24', '5', 'Hydraulic leak', 'SEC-9Z5Z5', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-6283', 'VT-ABC', 'Inspection', 'MTC-QDME7', '2024-11-06 05:03:29', '2024-10-21 17:30:06', '5', 'Hydraulic leak', 'CC-BSO8H', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-2371', 'VT-ABC', 'Inspection', 'OPS-8MKB2', '2024-10-09 14:21:59', '2024-12-14 22:48:46', '5', 'Hydraulic leak', 'RET-L20LW', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-9684', 'VT-ABC', 'Inspection', 'SEC-HRRYD', '2024-12-02 21:01:44', '2024-10-07 13:03:35', '5', 'Hydraulic leak', 'RET-A1I1U', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-6881', 'VT-ABC', 'Inspection', 'OPS-T2IQ0', '2024-11-14 18:55:12', '2024-11-17 01:39:46', '5', 'Hydraulic leak', 'GH-I3ZYB', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-7439', 'VT-ABC', 'Inspection', 'CC-4SV99', '2024-12-28 03:39:25', '2024-11-11 10:20:42', '5', 'Hydraulic leak', 'GH-5DEJ4', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-8901', 'VT-ABC', 'Inspection', 'GH-MADFD', '2024-10-08 00:44:18', '2024-12-24 22:05:36', '5', 'Hydraulic leak', 'RET-DR0KJ', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-6856', 'VT-ABC', 'Inspection', 'RET-R86NQ', '2024-12-24 16:23:59', '2024-10-21 17:00:57', '5', 'Hydraulic leak', 'OPS-SS2XV', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-4262', 'VT-ABC', 'Inspection', 'GH-J6O5T', '2024-10-18 07:12:16', '2024-12-12 23:14:32', '5', 'Hydraulic leak', 'GH-S7BIX', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-9042', 'VT-ABC', 'Inspection', 'OPS-8UDN9', '2024-12-21 19:10:17', '2024-11-03 01:34:47', '5', 'Hydraulic leak', 'MTC-NSATK', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-3209', 'VT-ABC', 'Inspection', 'GH-QCEFD', '2024-11-03 14:05:22', '2024-12-21 19:21:06', '5', 'Hydraulic leak', 'MTC-EGL3P', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-8453', 'VT-ABC', 'Inspection', 'RET-8557P', '2024-11-06 16:20:20', '2024-12-24 21:09:24', '5', 'Hydraulic leak', 'CC-HCGB6', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-5622', 'VT-ABC', 'Inspection', 'GH-SHQ89', '2024-12-05 12:36:23', '2024-12-27 06:40:52', '5', 'Hydraulic leak', 'OPS-N4Y8S', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-2239', 'VT-ABC', 'Inspection', 'CC-7L7O4', '2024-11-27 04:35:42', '2024-12-12 17:49:22', '5', 'Hydraulic leak', 'CC-W1VTT', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-2627', 'VT-ABC', 'Inspection', 'OPS-QKOZQ', '2024-11-06 08:22:14', '2024-10-21 10:40:18', '5', 'Hydraulic leak', 'MTC-BJKQT', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-9657', 'VT-ABC', 'Inspection', 'CC-DMJLB', '2024-11-06 03:33:15', '2024-12-29 11:54:40', '5', 'Hydraulic leak', 'OPS-WI1V3', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-4211', 'VT-ABC', 'Inspection', 'CC-PGG3L', '2024-11-22 18:32:23', '2024-12-30 08:52:16', '5', 'Hydraulic leak', 'GH-555ZW', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-5639', 'VT-ABC', 'Inspection', 'CC-NRGOX', '2024-10-09 06:31:32', '2024-10-05 00:01:25', '5', 'Hydraulic leak', 'CC-HOY3C', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-2071', 'VT-ABC', 'Inspection', 'GH-Q3R5D', '2024-12-04 15:49:53', '2024-11-06 06:33:40', '5', 'Hydraulic leak', 'GH-P0TLI', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-6267', 'VT-ABC', 'Inspection', 'CC-MIAVG', '2024-12-16 14:35:44', '2024-12-19 03:38:50', '5', 'Hydraulic leak', 'SEC-77FGP', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-4007', 'VT-ABC', 'Inspection', 'RET-A5H3P', '2024-11-26 19:11:49', '2024-11-10 15:47:05', '5', 'Hydraulic leak', 'MTC-QU35E', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-7902', 'VT-ABC', 'Inspection', 'GH-1AX9N', '2024-10-17 06:47:25', '2024-11-26 22:47:27', '5', 'Hydraulic leak', 'CC-S64YK', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-1755', 'VT-ABC', 'Inspection', 'MTC-FBRR3', '2024-11-23 07:25:18', '2024-12-17 19:40:02', '5', 'Hydraulic leak', 'MTC-TR2YG', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-7699', 'VT-ABC', 'Inspection', 'OPS-ZFPPX', '2024-12-03 15:41:27', '2024-10-27 12:47:28', '5', 'Hydraulic leak', 'SEC-KXFC6', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-6767', 'VT-ABC', 'Inspection', 'GH-Y5QLE', '2024-10-16 04:51:13', '2024-12-12 00:16:10', '5', 'Hydraulic leak', 'SEC-ULRI4', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-4407', 'VT-ABC', 'Inspection', 'RET-V76OM', '2024-12-17 10:01:31', '2024-12-15 07:23:53', '5', 'Hydraulic leak', 'GH-MFJQL', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-1735', 'VT-ABC', 'Inspection', 'RET-4KQCK', '2024-10-11 01:29:10', '2024-12-20 13:39:48', '5', 'Hydraulic leak', 'GH-1G6P7', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-9168', 'VT-ABC', 'Inspection', 'GH-S8PWA', '2024-11-19 09:52:17', '2024-11-30 10:55:33', '5', 'Hydraulic leak', 'SEC-HYBM1', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-7064', 'VT-ABC', 'Inspection', 'CC-AA9O8', '2024-10-29 22:53:59', '2024-11-14 11:07:45', '5', 'Hydraulic leak', 'OPS-VH6SB', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-3092', 'VT-ABC', 'Inspection', 'SEC-IJJHQ', '2024-11-09 13:12:04', '2024-12-14 23:36:21', '5', 'Hydraulic leak', 'GH-9MUO3', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-4964', 'VT-ABC', 'Inspection', 'OPS-H66LE', '2024-11-25 04:27:17', '2024-11-22 23:59:28', '5', 'Hydraulic leak', 'MTC-XZD7P', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-8209', 'VT-ABC', 'Inspection', 'MTC-ORYAI', '2024-10-18 09:33:53', '2024-11-07 22:25:20', '5', 'Hydraulic leak', 'GH-B25Q9', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-3044', 'VT-ABC', 'Inspection', 'MTC-28FIC', '2024-11-10 15:34:24', '2024-11-22 12:51:32', '5', 'Hydraulic leak', 'MTC-OD115', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-4869', 'VT-ABC', 'Inspection', 'OPS-N1YN4', '2024-10-21 23:19:03', '2024-12-09 22:33:25', '5', 'Hydraulic leak', 'OPS-3YTHW', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-6505', 'VT-ABC', 'Inspection', 'RET-BKV5B', '2024-12-11 08:41:18', '2024-10-01 20:21:18', '5', 'Hydraulic leak', 'SEC-UITC7', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-6577', 'VT-ABC', 'Inspection', 'CC-DFMN5', '2024-12-21 00:14:38', '2024-11-15 09:38:55', '5', 'Hydraulic leak', 'OPS-7CSXG', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-6958', 'VT-ABC', 'Inspection', 'CC-0BE9T', '2024-11-06 10:38:31', '2024-10-26 23:10:31', '5', 'Hydraulic leak', 'OPS-I943S', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-9286', 'VT-ABC', 'Inspection', 'RET-BUWEO', '2024-10-31 10:58:02', '2024-12-11 05:32:34', '5', 'Hydraulic leak', 'CC-S4CNO', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-2872', 'VT-ABC', 'Inspection', 'OPS-GR6JO', '2024-12-27 15:25:30', '2024-11-22 22:50:40', '5', 'Hydraulic leak', 'MTC-5W9FK', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-7968', 'VT-ABC', 'Inspection', 'SEC-NXZ2C', '2024-10-16 08:33:21', '2024-10-22 17:51:47', '5', 'Hydraulic leak', 'MTC-MY9JY', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-7726', 'VT-ABC', 'Inspection', 'SEC-6512R', '2024-10-05 15:41:29', '2024-12-12 08:39:08', '5', 'Hydraulic leak', 'RET-QVZNL', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-7095', 'VT-ABC', 'Inspection', 'MTC-39UPD', '2024-10-25 18:55:56', '2024-10-18 10:11:02', '5', 'Hydraulic leak', 'SEC-ZIXZV', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-1422', 'VT-ABC', 'Inspection', 'GH-YDMHE', '2024-12-02 18:17:34', '2024-12-07 07:36:31', '5', 'Hydraulic leak', 'GH-E7B5R', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-8357', 'VT-ABC', 'Inspection', 'SEC-99H8T', '2024-12-06 19:35:41', '2024-10-13 18:17:27', '5', 'Hydraulic leak', 'OPS-BI7JG', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-3470', 'VT-ABC', 'Inspection', 'OPS-8GM5B', '2024-10-13 23:41:31', '2024-11-18 05:53:28', '5', 'Hydraulic leak', 'SEC-ETWQ2', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-9943', 'VT-ABC', 'Inspection', 'SEC-47DBC', '2024-12-29 18:32:26', '2024-12-28 17:07:42', '5', 'Hydraulic leak', 'CC-AQ0QE', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-5062', 'VT-ABC', 'Inspection', 'SEC-WJTVT', '2024-11-05 20:58:51', '2024-11-26 21:28:30', '5', 'Hydraulic leak', 'CC-D7EU1', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-4401', 'VT-ABC', 'Inspection', 'SEC-TPWE1', '2024-11-08 08:47:38', '2024-11-08 14:32:49', '5', 'Hydraulic leak', 'GH-PW1XR', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-2318', 'VT-ABC', 'Inspection', 'CC-L0TKJ', '2024-11-30 10:42:50', '2024-12-24 18:32:41', '5', 'Hydraulic leak', 'SEC-03NQQ', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-9788', 'VT-ABC', 'Inspection', 'CC-RCONG', '2024-11-02 14:43:03', '2024-11-27 13:53:53', '5', 'Hydraulic leak', 'MTC-B6NQJ', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-2883', 'VT-ABC', 'Inspection', 'SEC-ZZP0V', '2024-12-16 20:38:35', '2024-12-06 11:48:39', '5', 'Hydraulic leak', 'MTC-HU1EM', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-2884', 'VT-ABC', 'Inspection', 'SEC-SMTE1', '2024-10-11 05:34:26', '2024-10-06 19:54:47', '5', 'Hydraulic leak', 'RET-I1TRD', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-2852', 'VT-ABC', 'Inspection', 'MTC-VKK0I', '2024-10-08 23:52:37', '2024-12-20 15:41:42', '5', 'Hydraulic leak', 'CC-DMMS3', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-4726', 'VT-ABC', 'Inspection', 'MTC-ZR5QG', '2024-12-09 19:50:42', '2024-12-23 16:58:41', '5', 'Hydraulic leak', 'CC-8J3KI', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-1469', 'VT-ABC', 'Inspection', 'RET-YP9PM', '2024-10-18 04:46:08', '2024-12-14 03:58:40', '5', 'Hydraulic leak', 'CC-CGSTK', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-4696', 'VT-ABC', 'Inspection', 'RET-SAJUN', '2024-12-06 22:46:15', '2024-10-11 10:08:28', '5', 'Hydraulic leak', 'CC-R1BS0', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-6909', 'VT-ABC', 'Inspection', 'GH-5X0WO', '2024-11-10 10:45:52', '2024-11-02 20:47:56', '5', 'Hydraulic leak', 'CC-80TCY', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-3612', 'VT-ABC', 'Inspection', 'MTC-142Q7', '2024-11-12 12:25:42', '2024-12-16 11:16:47', '5', 'Hydraulic leak', 'OPS-6OTV0', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-8647', 'VT-ABC', 'Inspection', 'GH-QJUJR', '2024-12-29 05:45:33', '2024-11-21 19:31:58', '5', 'Hydraulic leak', 'MTC-2G6LW', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-6494', 'VT-ABC', 'Inspection', 'SEC-RLQNC', '2024-11-22 07:49:34', '2024-12-06 22:46:28', '5', 'Hydraulic leak', 'GH-GDA8D', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-7059', 'VT-ABC', 'Inspection', 'MTC-KNCQ9', '2024-10-14 09:17:15', '2024-11-09 13:38:32', '5', 'Hydraulic leak', 'CC-0GAX6', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-5753', 'VT-ABC', 'Inspection', 'OPS-8OFVU', '2024-12-07 06:29:34', '2024-12-24 20:21:54', '5', 'Hydraulic leak', 'CC-FJZ8L', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-5746', 'VT-ABC', 'Inspection', 'OPS-8TFGG', '2024-10-03 14:10:44', '2024-10-15 11:53:35', '5', 'Hydraulic leak', 'CC-5XI0N', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-6189', 'VT-ABC', 'Inspection', 'GH-Z57KT', '2024-12-08 04:46:21', '2024-11-01 23:40:03', '5', 'Hydraulic leak', 'SEC-9981X', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-6271', 'VT-ABC', 'Inspection', 'GH-GK9XU', '2024-11-23 21:47:53', '2024-11-07 14:37:09', '5', 'Hydraulic leak', 'OPS-XELQG', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-3714', 'VT-ABC', 'Inspection', 'MTC-2W3VR', '2024-11-30 04:50:21', '2024-10-23 10:22:40', '5', 'Hydraulic leak', 'CC-IJG5T', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-4789', 'VT-ABC', 'Inspection', 'SEC-QKLQQ', '2024-12-17 22:14:43', '2024-12-22 08:17:53', '5', 'Hydraulic leak', 'RET-E8LEX', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-5603', 'VT-ABC', 'Inspection', 'RET-N9ZFJ', '2024-12-06 21:51:02', '2024-11-25 14:56:39', '5', 'Hydraulic leak', 'CC-PALJ0', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-4790', 'VT-ABC', 'Inspection', 'GH-0L58A', '2024-10-27 11:13:54', '2024-11-24 08:14:47', '5', 'Hydraulic leak', 'SEC-F55DI', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-1069', 'VT-ABC', 'Inspection', 'CC-0TSHV', '2024-11-20 15:45:00', '2024-11-19 03:30:29', '5', 'Hydraulic leak', 'OPS-WP0OI', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-8218', 'VT-ABC', 'Inspection', 'RET-V9OUI', '2024-11-03 06:42:59', '2024-11-01 02:43:35', '5', 'Hydraulic leak', 'RET-K9232', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-1240', 'VT-ABC', 'Inspection', 'RET-SCKT4', '2024-10-31 00:24:54', '2024-12-27 01:59:31', '5', 'Hydraulic leak', 'OPS-PQ8TP', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-8519', 'VT-ABC', 'Inspection', 'GH-T2YSN', '2024-10-03 18:02:28', '2024-11-01 14:19:20', '5', 'Hydraulic leak', 'GH-1GTON', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-7924', 'VT-ABC', 'Inspection', 'MTC-7CTBH', '2024-11-23 12:48:08', '2024-11-22 00:41:28', '5', 'Hydraulic leak', 'OPS-3PQ4X', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-8885', 'VT-ABC', 'Inspection', 'OPS-OEB64', '2024-10-12 01:19:31', '2024-10-28 18:50:26', '5', 'Hydraulic leak', 'SEC-KU9TQ', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-5284', 'VT-ABC', 'Inspection', 'CC-HGCL4', '2024-10-06 01:50:22', '2024-12-15 11:55:20', '5', 'Hydraulic leak', 'SEC-Z4MDH', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-8100', 'VT-ABC', 'Inspection', 'CC-8YU3A', '2024-10-30 14:23:42', '2024-10-07 21:06:38', '5', 'Hydraulic leak', 'OPS-UB176', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-9600', 'VT-ABC', 'Inspection', 'CC-3S0GX', '2024-12-11 13:26:49', '2024-11-24 03:10:53', '5', 'Hydraulic leak', 'OPS-2JVT4', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-3026', 'VT-ABC', 'Inspection', 'OPS-IE1OY', '2024-11-28 06:37:07', '2024-10-09 08:09:43', '5', 'Hydraulic leak', 'GH-91KCF', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-8217', 'VT-ABC', 'Inspection', 'GH-QL7NH', '2024-11-08 02:44:46', '2024-10-01 20:37:00', '5', 'Hydraulic leak', 'SEC-02RTN', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-7969', 'VT-ABC', 'Inspection', 'RET-DFZ3M', '2024-11-21 23:44:02', '2024-10-11 09:37:47', '5', 'Hydraulic leak', 'OPS-0XGDF', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-5967', 'VT-ABC', 'Inspection', 'MTC-W1ZAS', '2024-11-20 02:19:06', '2024-12-10 03:31:14', '5', 'Hydraulic leak', 'OPS-RHGUR', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-7334', 'VT-ABC', 'Inspection', 'CC-DE2UY', '2024-10-21 19:13:17', '2024-11-07 11:44:01', '5', 'Hydraulic leak', 'SEC-5RJQ1', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-3400', 'VT-ABC', 'Inspection', 'MTC-LSS03', '2024-12-01 21:36:00', '2024-12-20 10:47:25', '5', 'Hydraulic leak', 'OPS-V122M', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-1014', 'VT-ABC', 'Inspection', 'CC-2ZE7N', '2024-11-19 20:04:51', '2024-10-22 10:49:48', '5', 'Hydraulic leak', 'GH-7F8GG', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-9720', 'VT-ABC', 'Inspection', 'RET-WIE3R', '2024-11-06 12:52:41', '2024-11-04 12:29:04', '5', 'Hydraulic leak', 'CC-E7N1M', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-9754', 'VT-ABC', 'Inspection', 'RET-X8KIJ', '2024-10-13 22:56:40', '2024-10-29 23:14:48', '5', 'Hydraulic leak', 'OPS-LEQ0B', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-9914', 'VT-ABC', 'Inspection', 'MTC-370PC', '2024-10-31 02:02:37', '2024-12-01 08:09:10', '5', 'Hydraulic leak', 'MTC-HWKR9', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-3281', 'VT-ABC', 'Inspection', 'MTC-MNWC0', '2024-12-29 16:12:01', '2024-10-21 10:36:23', '5', 'Hydraulic leak', 'OPS-672YZ', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-5408', 'VT-ABC', 'Inspection', 'SEC-M0SEV', '2024-11-20 00:13:53', '2024-12-11 22:59:03', '5', 'Hydraulic leak', 'MTC-YEIU8', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-4853', 'VT-ABC', 'Inspection', 'MTC-UIUA4', '2024-11-19 16:46:58', '2024-11-11 18:00:14', '5', 'Hydraulic leak', 'CC-F1D58', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-4545', 'VT-ABC', 'Inspection', 'OPS-I82K4', '2024-12-27 01:35:32', '2024-11-17 05:01:45', '5', 'Hydraulic leak', 'SEC-ZP03Z', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-4250', 'VT-ABC', 'Inspection', 'MTC-6YU5P', '2024-12-01 10:45:36', '2024-11-24 04:04:26', '5', 'Hydraulic leak', 'SEC-OY6CH', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-8676', 'VT-ABC', 'Inspection', 'GH-0ZHRZ', '2024-12-21 19:50:52', '2024-12-04 04:55:59', '5', 'Hydraulic leak', 'OPS-95RCE', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-5107', 'VT-ABC', 'Inspection', 'MTC-M7ICS', '2024-12-03 18:28:55', '2024-12-09 18:09:40', '5', 'Hydraulic leak', 'GH-WY71O', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-6432', 'VT-ABC', 'Inspection', 'CC-F60KF', '2024-10-04 22:17:55', '2024-12-11 21:17:24', '5', 'Hydraulic leak', 'OPS-69STW', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-5740', 'VT-ABC', 'Inspection', 'GH-DY8XV', '2024-11-10 14:02:42', '2024-11-08 08:04:01', '5', 'Hydraulic leak', 'OPS-53XBC', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-7282', 'VT-ABC', 'Inspection', 'SEC-05X52', '2024-10-08 00:29:38', '2024-10-03 10:26:00', '5', 'Hydraulic leak', 'OPS-CTKN0', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-2656', 'VT-ABC', 'Inspection', 'MTC-L1GRB', '2024-11-01 14:55:15', '2024-11-23 07:18:24', '5', 'Hydraulic leak', 'GH-69RM2', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-3456', 'VT-ABC', 'Inspection', 'GH-XPQI3', '2024-11-28 05:38:16', '2024-12-10 08:17:53', '5', 'Hydraulic leak', 'GH-RW2UU', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-8184', 'VT-ABC', 'Inspection', 'MTC-37BW6', '2024-12-18 09:49:22', '2024-12-29 06:34:50', '5', 'Hydraulic leak', 'SEC-TVHDO', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-2648', 'VT-ABC', 'Inspection', 'CC-LUVKD', '2024-12-22 05:59:56', '2024-10-13 00:31:57', '5', 'Hydraulic leak', 'RET-6J7RB', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-6413', 'VT-ABC', 'Inspection', 'GH-E7J3N', '2024-10-31 14:54:46', '2024-11-30 17:08:33', '5', 'Hydraulic leak', 'CC-9ZJU8', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-9954', 'VT-ABC', 'Inspection', 'CC-NTOCU', '2024-12-09 06:08:37', '2024-10-02 16:06:22', '5', 'Hydraulic leak', 'CC-KF9X3', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-4477', 'VT-ABC', 'Inspection', 'OPS-K26FF', '2024-11-16 07:28:08', '2024-10-30 06:09:47', '5', 'Hydraulic leak', 'SEC-UO85K', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-8813', 'VT-ABC', 'Inspection', 'SEC-8PYRV', '2024-12-16 16:51:55', '2024-10-30 09:45:55', '5', 'Hydraulic leak', 'CC-49URL', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-1813', 'VT-ABC', 'Inspection', 'CC-8XLQS', '2024-10-13 11:10:53', '2024-12-18 21:49:42', '5', 'Hydraulic leak', 'MTC-BDCPM', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-7845', 'VT-ABC', 'Inspection', 'CC-REBAN', '2024-11-24 15:05:37', '2024-11-28 06:20:35', '5', 'Hydraulic leak', 'OPS-0XAZX', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-7926', 'VT-ABC', 'Inspection', 'RET-VLP5Z', '2024-10-24 10:47:26', '2024-12-03 21:17:40', '5', 'Hydraulic leak', 'GH-1RE4R', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-8111', 'VT-ABC', 'Inspection', 'GH-H3FR8', '2024-10-02 11:21:52', '2024-10-13 06:09:26', '5', 'Hydraulic leak', 'MTC-UL2NK', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-8293', 'VT-ABC', 'Inspection', 'CC-GTOUP', '2024-10-07 02:09:16', '2024-12-23 13:09:46', '5', 'Hydraulic leak', 'MTC-ZFAMH', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-8514', 'VT-ABC', 'Inspection', 'CC-NY0FR', '2024-10-05 02:00:02', '2024-11-24 02:40:26', '5', 'Hydraulic leak', 'MTC-AC6IV', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-6489', 'VT-ABC', 'Inspection', 'GH-VDHMJ', '2024-10-30 14:53:41', '2024-10-31 07:18:04', '5', 'Hydraulic leak', 'CC-5G0UF', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-1275', 'VT-ABC', 'Inspection', 'GH-95M5P', '2024-10-24 23:57:23', '2024-11-20 16:21:17', '5', 'Hydraulic leak', 'OPS-HXC12', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-3233', 'VT-ABC', 'Inspection', 'OPS-WCKC7', '2024-10-26 23:57:17', '2024-10-27 00:00:48', '5', 'Hydraulic leak', 'OPS-1MXFC', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-1421', 'VT-ABC', 'Inspection', 'MTC-AWW5C', '2024-11-17 05:26:58', '2024-10-01 20:07:57', '5', 'Hydraulic leak', 'CC-VKVDQ', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-3564', 'VT-ABC', 'Inspection', 'SEC-I69U1', '2024-10-20 05:45:20', '2024-11-19 05:03:53', '5', 'Hydraulic leak', 'SEC-WYOUE', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-1371', 'VT-ABC', 'Inspection', 'SEC-RF2HL', '2024-11-06 23:59:23', '2024-12-10 04:54:03', '5', 'Hydraulic leak', 'GH-VVWAY', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-9643', 'VT-ABC', 'Inspection', 'CC-K1NLY', '2024-11-17 13:26:51', '2024-12-24 17:00:43', '5', 'Hydraulic leak', 'OPS-HYGBV', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-2427', 'VT-ABC', 'Inspection', 'CC-G1ETE', '2024-10-16 11:31:40', '2024-12-02 14:53:41', '5', 'Hydraulic leak', 'MTC-Z9778', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-2287', 'VT-ABC', 'Inspection', 'OPS-LRY3Z', '2024-12-27 23:36:09', '2024-11-02 22:21:41', '5', 'Hydraulic leak', 'OPS-5TRD7', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-6163', 'VT-ABC', 'Inspection', 'SEC-EPTO2', '2024-12-08 01:10:39', '2024-11-01 08:51:50', '5', 'Hydraulic leak', 'CC-S57O8', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-4502', 'VT-ABC', 'Inspection', 'SEC-M6AIQ', '2024-10-09 13:03:27', '2024-11-24 19:46:43', '5', 'Hydraulic leak', 'CC-G8CRQ', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-9560', 'VT-ABC', 'Inspection', 'OPS-O989D', '2024-10-09 05:45:39', '2024-12-25 02:55:25', '5', 'Hydraulic leak', 'OPS-ZOKN0', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-2633', 'VT-ABC', 'Inspection', 'OPS-0MXQ8', '2024-12-26 01:57:05', '2024-12-04 08:41:46', '5', 'Hydraulic leak', 'OPS-O8H74', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-5655', 'VT-ABC', 'Inspection', 'RET-IUQQK', '2024-11-06 14:22:29', '2024-12-08 03:00:56', '5', 'Hydraulic leak', 'RET-U6G6J', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-6808', 'VT-ABC', 'Inspection', 'GH-IWCLK', '2024-10-20 11:01:02', '2024-10-11 11:55:21', '5', 'Hydraulic leak', 'RET-MRLJ8', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-7041', 'VT-ABC', 'Inspection', 'GH-4G5W2', '2024-12-14 09:53:56', '2024-12-20 15:33:38', '5', 'Hydraulic leak', 'MTC-LXNH1', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-1921', 'VT-ABC', 'Inspection', 'CC-KFURT', '2024-11-28 11:29:08', '2024-11-04 20:00:01', '5', 'Hydraulic leak', 'GH-FS2Y4', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-4100', 'VT-ABC', 'Inspection', 'RET-CKVM6', '2024-10-10 16:35:03', '2024-12-18 00:56:15', '5', 'Hydraulic leak', 'RET-ADWH6', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-9890', 'VT-ABC', 'Inspection', 'SEC-1OSG2', '2024-10-14 17:22:22', '2024-10-05 00:06:23', '5', 'Hydraulic leak', 'MTC-5VDGX', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-5609', 'VT-ABC', 'Inspection', 'RET-LYAW0', '2024-10-29 07:40:05', '2024-10-09 01:27:09', '5', 'Hydraulic leak', 'CC-ASXAT', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-9696', 'VT-ABC', 'Inspection', 'CC-I9IR0', '2024-10-13 11:50:50', '2024-12-02 01:53:23', '5', 'Hydraulic leak', 'MTC-FGMC2', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-9439', 'VT-ABC', 'Inspection', 'RET-3PTN1', '2024-11-06 09:35:57', '2024-11-24 18:21:08', '5', 'Hydraulic leak', 'GH-G32BO', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-2417', 'VT-ABC', 'Inspection', 'OPS-TRO2F', '2024-12-16 19:17:31', '2024-10-15 19:04:06', '5', 'Hydraulic leak', 'MTC-X5H83', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-5715', 'VT-ABC', 'Inspection', 'RET-R8GVF', '2024-10-24 17:13:31', '2024-10-18 19:37:33', '5', 'Hydraulic leak', 'SEC-F0FFZ', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-4580', 'VT-ABC', 'Inspection', 'MTC-VY354', '2024-12-02 03:25:50', '2024-11-15 13:56:16', '5', 'Hydraulic leak', 'OPS-67XJS', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-1680', 'VT-ABC', 'Inspection', 'RET-91OQ5', '2024-10-28 05:11:27', '2024-10-06 11:27:52', '5', 'Hydraulic leak', 'RET-C8S9L', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-4462', 'VT-ABC', 'Inspection', 'GH-G08AQ', '2024-11-09 06:07:08', '2024-12-12 23:40:39', '5', 'Hydraulic leak', 'CC-94ACP', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-9889', 'VT-ABC', 'Inspection', 'GH-LMBJN', '2024-10-19 16:52:36', '2024-12-23 20:50:10', '5', 'Hydraulic leak', 'OPS-AC24X', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-8260', 'VT-ABC', 'Inspection', 'RET-Q9YT3', '2024-11-28 15:32:02', '2024-11-30 09:48:55', '5', 'Hydraulic leak', 'MTC-FFZ02', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-3161', 'VT-ABC', 'Inspection', 'SEC-0UC4U', '2024-12-22 03:03:51', '2024-10-06 19:28:15', '5', 'Hydraulic leak', 'SEC-IFNTG', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-1439', 'VT-ABC', 'Inspection', 'RET-0TD6T', '2024-10-12 12:42:19', '2024-10-14 14:57:09', '5', 'Hydraulic leak', 'CC-BF7S6', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-1963', 'VT-ABC', 'Inspection', 'CC-V1B8N', '2024-10-07 05:40:21', '2024-10-10 16:04:27', '5', 'Hydraulic leak', 'MTC-TWGNY', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-5896', 'VT-ABC', 'Inspection', 'SEC-9RMFZ', '2024-11-18 19:15:46', '2024-12-26 01:34:09', '5', 'Hydraulic leak', 'OPS-SP8MR', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-2105', 'VT-ABC', 'Inspection', 'MTC-ZC4DR', '2024-10-13 19:11:43', '2024-12-26 18:57:44', '5', 'Hydraulic leak', 'SEC-V8I6D', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-6701', 'VT-ABC', 'Inspection', 'SEC-1BR3F', '2024-11-16 01:13:13', '2024-10-13 23:01:55', '5', 'Hydraulic leak', 'CC-P3YMI', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-7177', 'VT-ABC', 'Inspection', 'RET-TWRZ5', '2024-10-31 07:05:52', '2024-11-06 01:41:04', '5', 'Hydraulic leak', 'SEC-18IX8', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-9161', 'VT-ABC', 'Inspection', 'OPS-J0YED', '2024-11-13 03:29:15', '2024-12-01 07:32:21', '5', 'Hydraulic leak', 'MTC-DPFNV', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-4671', 'VT-ABC', 'Inspection', 'MTC-0OMCS', '2024-11-26 10:56:44', '2024-10-23 07:43:41', '5', 'Hydraulic leak', 'CC-E2BPP', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-3262', 'VT-ABC', 'Inspection', 'GH-USAF9', '2024-11-18 07:14:58', '2024-11-26 10:31:49', '5', 'Hydraulic leak', 'OPS-HB4DE', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-9632', 'VT-ABC', 'Inspection', 'RET-SHUHK', '2024-10-28 04:46:03', '2024-12-13 18:24:43', '5', 'Hydraulic leak', 'MTC-KNHLH', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-9331', 'VT-ABC', 'Inspection', 'MTC-JSJMN', '2024-11-17 15:52:15', '2024-11-19 12:50:42', '5', 'Hydraulic leak', 'CC-60Y5M', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-3975', 'VT-ABC', 'Inspection', 'MTC-FLNQE', '2024-11-19 20:19:36', '2024-12-19 09:22:14', '5', 'Hydraulic leak', 'OPS-4BFGW', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-3338', 'VT-ABC', 'Inspection', 'RET-PVYJU', '2024-12-14 18:26:38', '2024-12-03 16:14:31', '5', 'Hydraulic leak', 'CC-2LY0R', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-5988', 'VT-ABC', 'Inspection', 'MTC-939FY', '2024-10-13 21:54:40', '2024-12-26 15:14:50', '5', 'Hydraulic leak', 'GH-55CRU', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-3833', 'VT-ABC', 'Inspection', 'GH-K7AK9', '2024-10-26 12:45:51', '2024-11-26 09:41:38', '5', 'Hydraulic leak', 'MTC-8XK34', 'False');

INSERT INTO STG_MAINTENANCE ("0_maintenance_id", "1_equipment_id", "3_maintenance_type", "4_technician_id", "5_start_time", "6_end_time", "7_priority", "9_fault_type", "12_approved_by", "13_is_completed") 
VALUES ('VT-ABC-WO-9279', 'VT-ABC', 'Inspection', 'GH-V7IAC', '2024-12-23 01:54:16', '2024-11-05 22:27:07', '5', 'Hydraulic leak', 'RET-UWEZI', 'False');

-- Loading data into runway staging table
INSERT INTO STG_RUNWAYS (OBJECTID, RUNWAY_IDE, RUNWAY_LEN, RUNWAY_WID, SURFACE_TY, EDGE_LIGHT, SHAPE_LENGTH) 
VALUES ('1', '14/32', '6491', '150', ' ', ' ', '1977.3469913149');

INSERT INTO STG_RUNWAYS (OBJECTID, RUNWAY_IDE, RUNWAY_LEN, RUNWAY_WID, SURFACE_TY, EDGE_LIGHT, SHAPE_LENGTH) 
VALUES ('2', '13/31', '4004', '150', ' ', ' ', '1219.84114707085');

INSERT INTO STG_RUNWAYS (OBJECTID, RUNWAY_IDE, RUNWAY_LEN, RUNWAY_WID, SURFACE_TY, EDGE_LIGHT, SHAPE_LENGTH) 
VALUES ('3', '09/27', '3642', '100', ' ', ' ', '1109.32008709921');

INSERT INTO STG_RUNWAYS (OBJECTID, RUNWAY_IDE, RUNWAY_LEN, RUNWAY_WID, SURFACE_TY, EDGE_LIGHT, SHAPE_LENGTH) 
VALUES ('4', '04/22', '1728', '80', 'Turf', ' ', '526.631872551757');

INSERT INTO STG_RUNWAYS (OBJECTID, RUNWAY_IDE, RUNWAY_LEN, RUNWAY_WID, SURFACE_TY, EDGE_LIGHT, SHAPE_LENGTH) 
VALUES ('5', '05W/23W', '5500', '500', 'Water', ' ', '1675.5142690331');

INSERT INTO STG_RUNWAYS (OBJECTID, RUNWAY_IDE, RUNWAY_LEN, RUNWAY_WID, SURFACE_TY, EDGE_LIGHT, SHAPE_LENGTH) 
VALUES ('6', '01W/19W', '2500', '500', 'Water', ' ', '761.597780034186');

INSERT INTO STG_RUNWAYS (OBJECTID, RUNWAY_IDE, RUNWAY_LEN, RUNWAY_WID, SURFACE_TY, EDGE_LIGHT, SHAPE_LENGTH) 
VALUES ('7', '04/22', '2497', '75', 'Asph', 'None', '761.942180637271');

INSERT INTO STG_RUNWAYS (OBJECTID, RUNWAY_IDE, RUNWAY_LEN, RUNWAY_WID, SURFACE_TY, EDGE_LIGHT, SHAPE_LENGTH) 
VALUES ('8', '14/32', '3500', '75', 'Asph', 'MIRL', '1055.53865690191');

INSERT INTO STG_RUNWAYS (OBJECTID, RUNWAY_IDE, RUNWAY_LEN, RUNWAY_WID, SURFACE_TY, EDGE_LIGHT, SHAPE_LENGTH) 
VALUES ('9', '16/34', '4002', '100', 'Asph', 'MIRL', '1219.24629107764');

INSERT INTO STG_RUNWAYS (OBJECTID, RUNWAY_IDE, RUNWAY_LEN, RUNWAY_WID, SURFACE_TY, EDGE_LIGHT, SHAPE_LENGTH) 
VALUES ('10', '09/27', '2383', '120', 'Turf', 'LIRL', '731.441290811922');

INSERT INTO STG_RUNWAYS (OBJECTID, RUNWAY_IDE, RUNWAY_LEN, RUNWAY_WID, SURFACE_TY, EDGE_LIGHT, SHAPE_LENGTH) 
VALUES ('11', '17W/35W', '6075', '500', 'Water', 'None', '1851.61554067605');

INSERT INTO STG_RUNWAYS (OBJECTID, RUNWAY_IDE, RUNWAY_LEN, RUNWAY_WID, SURFACE_TY, EDGE_LIGHT, SHAPE_LENGTH) 
VALUES ('12', '03/21', '0', '0', ' ', ' ', '952.41620823254');

INSERT INTO STG_RUNWAYS (OBJECTID, RUNWAY_IDE, RUNWAY_LEN, RUNWAY_WID, SURFACE_TY, EDGE_LIGHT, SHAPE_LENGTH) 
VALUES ('13', '13/31', '1906', '130', 'Turf', 'None', '580.675792604557');

INSERT INTO STG_RUNWAYS (OBJECTID, RUNWAY_IDE, RUNWAY_LEN, RUNWAY_WID, SURFACE_TY, EDGE_LIGHT, SHAPE_LENGTH) 
VALUES ('14', '12L/30R', '8200', '150', ' ', ' ', '2498.74874416842');

INSERT INTO STG_RUNWAYS (OBJECTID, RUNWAY_IDE, RUNWAY_LEN, RUNWAY_WID, SURFACE_TY, EDGE_LIGHT, SHAPE_LENGTH) 
VALUES ('15', '12R/30L', '10000', '200', 'Conc-G', ' ', '3045.06801870738');

INSERT INTO STG_RUNWAYS (OBJECTID, RUNWAY_IDE, RUNWAY_LEN, RUNWAY_WID, SURFACE_TY, EDGE_LIGHT, SHAPE_LENGTH) 
VALUES ('16', '04/22', '11006', '150', ' ', ' ', '3387.71771575496');

INSERT INTO STG_RUNWAYS (OBJECTID, RUNWAY_IDE, RUNWAY_LEN, RUNWAY_WID, SURFACE_TY, EDGE_LIGHT, SHAPE_LENGTH) 
VALUES ('17', '17/35', '8000', '150', ' ', ' ', '2437.58677504381');

INSERT INTO STG_RUNWAYS (OBJECTID, RUNWAY_IDE, RUNWAY_LEN, RUNWAY_WID, SURFACE_TY, EDGE_LIGHT, SHAPE_LENGTH) 
VALUES ('18', '10R/28L', '5000', '100', 'Asph', 'HIRL', '1525.93391608366');

INSERT INTO STG_RUNWAYS (OBJECTID, RUNWAY_IDE, RUNWAY_LEN, RUNWAY_WID, SURFACE_TY, EDGE_LIGHT, SHAPE_LENGTH) 
VALUES ('19', '06L/24R', '2499', '75', 'Asph', 'MIRL', '761.686838835889');

INSERT INTO STG_RUNWAYS (OBJECTID, RUNWAY_IDE, RUNWAY_LEN, RUNWAY_WID, SURFACE_TY, EDGE_LIGHT, SHAPE_LENGTH) 
VALUES ('20', '06R/24L', '2122', '150', 'Turf', 'None', '653.168096490406');

INSERT INTO STG_RUNWAYS (OBJECTID, RUNWAY_IDE, RUNWAY_LEN, RUNWAY_WID, SURFACE_TY, EDGE_LIGHT, SHAPE_LENGTH) 
VALUES ('21', '14L/32R', '3263', '75', 'Asph', 'MIRL', '993.917517720107');

INSERT INTO STG_RUNWAYS (OBJECTID, RUNWAY_IDE, RUNWAY_LEN, RUNWAY_WID, SURFACE_TY, EDGE_LIGHT, SHAPE_LENGTH) 
VALUES ('22', '14R/32L', '3266', '75', 'Asph', 'None', '995.48030656019');

INSERT INTO STG_RUNWAYS (OBJECTID, RUNWAY_IDE, RUNWAY_LEN, RUNWAY_WID, SURFACE_TY, EDGE_LIGHT, SHAPE_LENGTH) 
VALUES ('23', '12/30', '4096', '75', 'Asph', ' ', '1250.04122155074');

INSERT INTO STG_RUNWAYS (OBJECTID, RUNWAY_IDE, RUNWAY_LEN, RUNWAY_WID, SURFACE_TY, EDGE_LIGHT, SHAPE_LENGTH) 
VALUES ('24', '10L/28R', '3898', '75', 'Asph', 'MIRL', '1188.49567268071');

INSERT INTO STG_RUNWAYS (OBJECTID, RUNWAY_IDE, RUNWAY_LEN, RUNWAY_WID, SURFACE_TY, EDGE_LIGHT, SHAPE_LENGTH) 
VALUES ('25', '18/36', '2690', '75', 'Asph', 'MIRL', '821.08164362193');

INSERT INTO STG_RUNWAYS (OBJECTID, RUNWAY_IDE, RUNWAY_LEN, RUNWAY_WID, SURFACE_TY, EDGE_LIGHT, SHAPE_LENGTH) 
VALUES ('26', '13/31', '2664', '150', ' ', 'LIRL', '814.175625796989');

INSERT INTO STG_RUNWAYS (OBJECTID, RUNWAY_IDE, RUNWAY_LEN, RUNWAY_WID, SURFACE_TY, EDGE_LIGHT, SHAPE_LENGTH) 
VALUES ('27', '09/27', '5000', '100', ' ', ' ', '1523.66031489372');

INSERT INTO STG_RUNWAYS (OBJECTID, RUNWAY_IDE, RUNWAY_LEN, RUNWAY_WID, SURFACE_TY, EDGE_LIGHT, SHAPE_LENGTH) 
VALUES ('28', '18/36', '4855', '100', ' ', ' ', '1484.62484327949');

INSERT INTO STG_RUNWAYS (OBJECTID, RUNWAY_IDE, RUNWAY_LEN, RUNWAY_WID, SURFACE_TY, EDGE_LIGHT, SHAPE_LENGTH) 
VALUES ('29', ' ', '0', '0', ' ', ' ', '584.190507248877');

INSERT INTO STG_RUNWAYS (OBJECTID, RUNWAY_IDE, RUNWAY_LEN, RUNWAY_WID, SURFACE_TY, EDGE_LIGHT, SHAPE_LENGTH) 
VALUES ('30', ' ', '1990', '0', 'Turf-G', ' ', '606.147245239513');


