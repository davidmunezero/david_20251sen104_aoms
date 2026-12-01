# Database Normalization

## Entities
1. Staff
2. ATC
3. Equipment
4. Runway
5. Maintenance 
6. Inspection

## Normalization Process

### I. Unnormalized Form (UNF) 
**Goal:** Identify any repeating groups in any of the CSV files—state which other CSV files may be past UNF.

#### Tables In UNF
Upon analysis, no tables have any repeating groups.

#### Tables Past UNF
1. Staff (staff_shifts.csv)
2. ATC (Derived from staff_shifts.csv)
3. Equipment (airport_equipment.csv)
4. Runway (Airport_Runways.csv)
5. Maintenance (maintenance_logs.csv)
6. Inspection (inspections.csv)

#### Table Data Snapshot
<img width="2961" height="200" alt="image" src="https://github.com/user-attachments/assets/9b3e0044-95bf-4baa-8f58-946d163e2d50" />

### II. First Normal Form (1NF)
**Goal:** Remove any repeating groups and ensure all CSV files have atomic columns.

Since all tables have no repeating groups, they are in 1NF.

#### Table Data Snapshot
<img width="2715" height="222" alt="image" src="https://github.com/user-attachments/assets/245923d0-5baf-451d-8a55-f121abc2b5a8" />

### III. Second Normal Form (2NF)
**Goal:** Identify any partial dependencies in your dataset and remove them to achieve 2NF.

#### 1. Staff (staff_shifts.csv)

* **Primary Key:** col 0 (inferred to be staff_id)
* **Partial dependencies:** None. All columns depend fully on the primary key

#### 2. ATC (Derived from staff_shifts.csv)
Same case as the Staff table.
 
#### 3. Equipment (airport_equipment.csv)
* **Primary Key:** assert_id
* **Partial dependencies:** None. All columns depend fully on the primary key

#### 4. Runway (Airport_Runways.csv)
* **Primary Key:** objectid
* **Partial dependencies:** None. All columns depend fully on the primary key.

#### 5. Maintenance (maintenance_logs.csv)
* **Primary Key:** Col 0 (inferred to be maintenance_id)
* **Partial dependencies:** None. All columns depend fully on the primary key.

#### 6. Inspection (inspections.csv)
* **Primary Key:** (OperatorcontrolNumber, DifficultyDate, AircraftSerialnumber)
* **Partial dependencies:** None that conflict with business rules.

#### Table Data Snapshot
<img width="1923" height="220" alt="image" src="https://github.com/user-attachments/assets/3d55ae23-9cd6-448a-88f0-4ecf9498e95f" />


### IV. Third Normal Form (3NF)
**Goal:** Identify any transitive dependencies in your dataset and remove them to achieve 3NF.

#### 1. Staff (staff_shifts.csv)
* **Transitive dependencies:** None. No non-key columns depend on other non-key columns. 

#### 2. ATC (Derived from staff_shifts.csv)
* Same case as the staff table

#### 3. Equipment (airport_equipment.csv)
* **Transitive dependencies:** None. There are no non-key columns that depend on other non-key columns. 

#### 4. Runway (Airport_Runways.csv)
* **Transitive dependencies:** None. No non-key columns depend on other non-key columns. 

#### 5. Maintenance (maintenance_logs.csv)
* **Transitive dependencies:** None. No non-key columns depend on other non-key columns. 

#### 6. Inspection (inspections.csv)
* **Transitive dependencies:** None. No non-key columns depend on other non-key columns.

#### Table Data Snapshot
<img width="2693" height="222" alt="image" src="https://github.com/user-attachments/assets/76d8c005-491a-4c4e-8178-4647c63f802f" />

## Field Mapping
How the raw fields in the dataset map to a target table and column. 

### Staff
| Raw Field | Target Column | Special Note | Type Conversion |
| -------- | -------- | -------- | -------- |
| Col 0 | staff_id | Inferred column name | text to `INT` |
| Col 1 | name | Inferred column name | No conversion |
| Col 2 | department | Inferred column name | No conversion |
| Col 3 | role | Inferred column name | No conversion |
| Col 4 | hire_date | Inferred column name | text to `DATE` |
| Col 5 | shift_start | Inferred column name | text to `TIMESTAMP` |
| Col 6 | shift_end | Inferred column name | text to `TIMESTAMP` |
| Col 7 | terminal  | Inferred column name | No conversion |
| Col 8 | gate  | Inferred column name | No conversion |
| Col 9 | supervisor_id | Inferred column name | text to `INT` |
| Col 10 | shift_hours  | Inferred column name | text to `NUMBER` |
| Col 11 | works_overtime  | Inferred column name | text to `BOOLEAN` |
| Col 12 | N/A | Dropped because it was empty | N/A |
| Col 13 | N/A | Did not make sense to keep | N/A |
| Col 14 | language | Inferred column name | No conversion |

### Equipment
| Raw Field | Target Column | Special Note | Type Conversion |
| -------- | -------- | -------- | -------- |
| asset_id | equipment_id | Direct mapping | text to  `INT` |
| equipment | name | Direct mapping | No conversion |
| category | category | Direct mapping | No conversion |
| location | location | Direct mapping | No conversion |
| status | status | Direct mapping | No conversion |
| last_inspection | last_inspection | Direct mapping (derived attribute) | text to `DATE` |
| next_due | N/A | Dropped because next inspection date depends on the internal maintenance schedule, which is not captured in the DB | N/A |
| details | details | Direct mapping | No conversion |
| notes | N/A | Dropped due to redundancy (maintenance logs mention faults) | N/A |
| technician | N/A | Dropped because it does not relate to equipment details | N/A |

### Runway
| Raw Field | Target Column | Special Note | Type Conversion |
| -------- | -------- | -------- | -------- |
| objectid | runway_id | Direct mapping | text to `INT` |
| runway_ide | identifier | Direct mapping | No conversion |
| runway_len | length | Direct mapping | text to `NUMBER` |
| runway_wid | width | Direct mapping | text to `NUMBER` |
| airport_id | N/A | Dropped because no airport table exists | N/A |
| surface_ty | surface_type | Direct mapping | No conversion |
| edge_light | edge_light | Direct mapping | No conversion |
| shape__length | shape_length | Direct mapping | text to `NUMBER` |

### Maintenance 
| Raw Field | Target Column | Special Note | Type Conversion |
| -------- | -------- | -------- | -------- |
| Col 0 | maintenance_id | Inferred column name | text to `INT` | 
| Col 1 | equipment_id | Inferred column name | text to `INT` | 
| Col 2 | N/A | Dropped due to ambiguity | N/A | 
| Col 3 | maintenance_type | Inferred column name | No conversion | 
| Col 4 | technician_id | Inferred column name | text to `INT` | 
| Col 5 | start_time | Inferred column name | text to `TIMESTAMP` | 
| Col 6 | end_time | Inferred column name | text to `TIMESTAMP` | 
| Col 7 | priority | Inferred column name | text to `INT` | 
| Col 8 | N/A | Dropped due to ambiguity | N/A | 
| Col 9 | fault_type | Inferred column name | No conversion | 
| Col 10 | N/A | Dropped due to ambiguity | N/A | 
| Col 11 | N/A | Dropped due to ambiguity | N/A | 
| Col 12 | approved_by | Inferred column name | text to `INT` | 
| Col 12 | N/A | Dropped due to ambiguity | N/A | 
| Col 13 | is_completed | Inferred column name | text to `BOOLEAN` | 
| Col 14 | N/A | Dropped because all field values are empty | N/A | 

### Inspection
| Raw Field | Target Column | Special Note | Type Conversion |
| -------- | -------- | -------- | -------- |
| OperatorControlNumber | inspector_ide | Indirect mapping | No conversion | 
| SubmitterDesignator | inspector_org | Indirect mapping | No conversion |
| DifficultyDate | inspection_date | Direct mapping | text to `DATE` |
| AircraftSerialNumber | equipment_id | Direct mapping | text to `INT` |
| Discrepancy | result | Direct mapping | No conversion |

**Note:** The rest of the raw fields in inspections.csv were dropped due to a mismatch with the intended inspection schema.
