# DATA DICTIONARY FOR AOMS DATABASE

## 1. STAFF
*Stores information about staff at the airport.*
 
| Column | Data type | Null? | Constraint | Why / description |
|---|---|---|---|---|
| Staff_ID | `INT` | No | PK | Unique identifier for each staff member. |
| Name | `VARCHAR2(50)` | No | NOT NULL | Name of staff member. |
| Department | `VARCHAR2(30)` | Yes | — | Department staff member works in. |
| Terminal | `VARCHAR2(10)` | Yes | — | Terminal staff member is assigned to. |
| Gate | `VARCHAR2(10)` | Yes | — | Gate staff member is assigned to. |
| Works_Overtime | `VARCHAR2(3)` | No | NOT NULL, CHECK IN ('Yes', 'No') | Boolean flag confirming whether a staff member can work overtime. |
| Language | `VARCHAR2(20)` | No | NOT NULL | Primary language spoken by staff member. |
| Hire_Date | `DATE` | Yes | — | Date the staff member was hired by the management team. |
| Role | `VARCHAR2(20)` | No | NOT NULL | Specialized role of staff member at the airport. |
| Shift_Start | `DATE` | Yes | — | Time staff member's shift starts. |
| Shift_End | `DATE` | Yes | — | Time staff member's shift ends. |
| Supervisor_ID | `INT` | Yes | FK → STAFF | Number corresponding to the ID of a staff member who supervises the current staff member. |

**Table-Level Constraint:** CONSTRAINT ck_shift CHECK (Shift_Start < Shift_End)

## 2. ATC
*Stores additional details about specialized staff who are air traffic controllers.*
 
| Column | Data type | Null? | Constraint | Why / description |
|---|---|---|---|---|
| Controller_ID | `INT` | No | PK, FK → STAFF | Unique identifier for ATC specialized staff, corresponding to the staff member's identity. |
| Assigned_Airspace | `VARCHAR2(20)` | No | NOT NULL | The airspace the air traffic controller is assigned to work in. |

## 3. MANAGER
*Stores additional information and identification for managers who are staff members.*
 
| Column | Data type | Null? | Constraint | Why / description |
|---|---|---|---|---|
| Manager_ID | `INT` | No | PK, FK → STAFF | Unique identifier for a manager who is a staff member. |

## 4. TECHNICIAN
*Stores additional information and identification for technicians who are specialized staff members.*
 
| Column | Data type | Null? | Constraint | Why / description |
|---|---|---|---|---|
| Technician_ID | `INT` | No | PK, FK → STAFF | Unique identifier for a technician who is a specialized staff member. |

## 5. RUNWAY
*Stores information about airport runways.*
 
| Column | Data type | Null? | Constraint | Why / description |
|---|---|---|---|---|
| Runway_ID | `INT` | No | PK | Unique identifier and sequential surrogate key for a runway. |
| Identifier | `VARCHAR2(20)`| No | NOT NULL, UNIQUE | Meaningful runway designation that is unique within the airport context. |
| Length | `NUMBER` | No | NOT NULL, CHECK > 0 | Physical runway length. |
| Width | `NUMBER` | No | NOT NULL, CHECK > 0 | Physical runway width. |
| Surface_Type | `VARCHAR2(20)` | No | NOT NULL | Type of runway surface. |
| Edge_Light | `VARCHAR2(20)` | Yes | — | Type of lights on the runway edge. |
| Shape_Length | `NUMBER` | Yes | CHECK > 0 | Length of the runway using geometric measurements (GIS geometry). |

## 6. MAINTENANCE
*Stores maintenance records and activities performed on airport equipment.*
 
| Column | Data type | Null? | Constraint | Why / description |
|---|---|---|---|---|
| Maintenance_ID | `INT` | No | PK | Unique identifier for a maintenance record. |
| Maintenance_Type | `VARCHAR2(20)` | No | NOT NULL | Type of maintenance carried out. |
| Start_Time | `DATE` | No | NOT NULL | Start time of maintenance. |
| End_Time | `DATE` | No | NOT NULL | End time of maintenance. |
| Priority | `INT` | No | NOT NULL, CHECK BETWEEN 1 AND 5 | Priority level of maintenance performed. |
| Fault_Type | `VARCHAR2(50)` | No | NOT NULL | Type of fault the equipment had before maintenance. |
| Is_completed | `VARCHAR2(3)` | No | NOT NULL, CHECK IN ('Yes', 'No') | Boolean flag indicating whether maintenance fully repaired the fault. |
| Equipment_ID | `INT` | No | NOT NULL, FK → EQUIPMENT | References the equipment being maintained. |
| Technician_ID | `INT` | No | NOT NULL, FK → TECHNICIAN | Identifies the staff member performing maintenance. |
| Approved_By | `INT` | No | NOT NULL, FK → MANAGER | References the manager who approved the technician to perform maintenance. |

**Table-Level Constraint:** CONSTRAINT ck_maint_time (Start_Time < End_Time)

## 7. EQUIPMENT
*Stores information about aircraft and ground-support equipment based at the airport.*
 
| Column | Data type | Null? | Constraint | Why / description |
|---|---|---|---|---|
| Equipment_ID | `INT` | No | PK | Unique identifier for equipment. |
| Name | `VARCHAR2(50)` | No | NOT NULL | Name of equipment. |
| Category | `VARCHAR2(20)` | No | NOT NULL | Category of equipment, such as aircraft or ground-support equipment. |
| Location | `VARCHAR2(30)` | No | NOT NULL | Location of equipment within the airport. |
| Status | `VARCHAR2(30)` | No | NOT NULL | Service condition of equipment. |
| Last_Inspection | `DATE` | Yes | — | Date of the last inspection. |
| Details | `VARCHAR2(50)`| Yes | — | Additional equipment details. |

## 8. INSPECTION
*Stores inspection records for aircraft and ground-support equipment.*
 
| Column | Data type | Null? | Constraint | Why / description |
|---|---|---|---|---|
| Inspector_Ide | `INT` | No | NOT NULL | Identifier of the inspector who conducted the inspection. |
| Inspection_Date | `DATE` | No | NOT NULL | Date of inspection. |
| Equipment_ID | `INT` | No | NOT NULL, FK → EQUIPMENT | References the equipment being inspected. |
| Inspector_Org | `VARCHAR2(30)` | Yes | — | Identifier of the organization the inspector works for. |
| Result | `VARCHAR2(50)` | No | NOT NULL | Inspection result as recorded by the inspector. |

## Constraint Statuses
| Name | Type | Table | Status | Validated |
|---|---|---|---|---|
| pk_staff | PK | STAFF | ENABLED | Yes |
| ck_staff_works_overtime | CHECK | STAFF | ENABLED | Yes |
| fk_supervisee_supervisor | FK | STAFF | ENABLED | Yes |
| ck_staff_shift | CHECK | STAFF | ENABLED | Yes |
| pk_atc | PK | ATC | ENABLED | Yes |
| fk_atc_staff | FK | ATC | ENABLED | Yes |
| pk_manager | PK | MANAGER | ENABLED | Yes |
| fk_manager_staff | FK | MANAGER | ENABLED | Yes |
| pk_technician | PK | TECHNICIAN | ENABLED | Yes |
| fk_technician_staff | FK | TECHNICIAN | ENABLED | Yes |
| pk_runway | PK | RUNWAY | ENABLED | Yes |
| uq_runway_identifier | UNIQUE | RUNWAY | ENABLED | Yes |
| ck_runway_length | CHECK | RUNWAY | ENABLED | Yes |
| ck_runway_width | CHECK | RUNWAY | ENABLED | Yes |
| ck_runway_shape_length | CHECK | RUNWAY | ENABLED | Yes |
| pk_maintenance | PK | MAINTENANCE | ENABLED | Yes |
| ck_maintenance_priority | CHECK | MAINTENANCE | ENABLED | Yes |
| ck_maintenance_is_completed | CHECK | MAINTENANCE | ENABLED | Yes |
| fk_maintenance_equipment | FK | MAINTENANCE | ENABLED | Yes |
| fk_maintenance_technician | FK | MAINTENANCE | ENABLED | Yes |
| fk_maintenance_manager | FK | MAINTENANCE | ENABLED | Yes |
| ck_maintenance_time | CHECK | MAINTENANCE | ENABLED | Yes |
| pk_equipment | PK | EQUIPMENT | ENABLED | Yes |
| fk_inspection_equipment | FK | INSPECTION | ENABLED | Yes |
| pk_inspection | PK | INSPECTION | ENABLED | Yes |

## Referential Actions
| Rule | Oracle support | What happens when the parent changes | When and why to apply it |
|---|---|---|---|
| **ON DELETE CASCADE** | Supported | When a parent record is deleted, the related child records are also deleted| Applicable when keeping orphan records does not make sense. |
| **ON DELETE SET NULL** | Supported (FK column must be nullable) | When a parent record is deleted, the related child records' foreign keys are set to NULL | Applicable for keeping orphan records for auditing purposes. E.g., payment data made by clients |
| **NO ACTION / RESTRICT** | NO ACTION is Oracle's default (no clause written). The RESTRICT keyword is not supported in Oracle; it exists in MySQL and PostgreSQL. | Prevents changing or deleting the parent record while the child records exist | Applicable for maintaining data integrity, e.g., avoid losing data |
| **ON UPDATE CASCADE** | Not supported in Oracle (available in MySQL, PostgreSQL, SQL Server) | When the parent record is updated, the child record also reflects that change | To maintain data consistency |

## Foreign Key Decisions 
| Foreign key name | Child table | Parent table | Rule chosen | Why this rule |
|---|---|---|---|---|
| `fk_supervisee_supervisor` | STAFF | STAFF | `ON DELETE SET NULL` | Supervisees stay even if their supervisor leaves. |
| `fk_atc_staff` | ATC | STAFF | `ON DELETE CASCADE` | An ATC IS-A STAFF. If they leave, it should be reflected in both tables. |
| `fk_manager_staff` | MANAGER | STAFF | `ON DELETE CASCADE` | A manager IS-A STAFF. If they leave, it should be reflected in both tables. |
| `fk_technician_staff` | TECHNICIAN | STAFF | `ON DELETE CASCADE` | A technician IS-A STAFF. If they leave, it should be reflected in both tables. |
| `fk_maintenance_equipment` | MAINTENANCE | EQUIPMENT | `ON DELETE CASCADE` | Maintenance record should not exist without its associated equipment |
| `fk_maintenance_technician` | MAINTENANCE | TECHNICIAN | `NO ACTION` | Prevent removal of maintenance records associated with a technician for auditing purposes |
| `fk_maintenance_manager` | MAINTENANCE | MANAGER | `NO ACTION` | Prevent removal of maintenance records associated with a manager for auditing purposes |
| `fk_inspection_equipment` | INSPECTION | EQUIPMENT | `ON DELETE CASCADE` | Discard inspection records if equipment is no longer owned. |

**Note:** Oracle does not support ON UPDATE referential action. My database prefers stable primary-key identities to avoid referential-integrity constraint violations. I will use surrogate keys which do not have any semantic meaning to uniquely identify each row. This surrogate key is not expected to change.
