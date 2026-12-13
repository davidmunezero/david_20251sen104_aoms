# Documentation of Implemented PL/SQL Features
The core principle in implementing these PL/SQL features is **automation**. The following features exist to give an interface to the management team so that they can perform database operations without writing SQL code. 

## Procedures
| Name | Tables Involved | What It Does |
|-----------|-----------------|--------------|
| add_staff | STAFF  | Adds a staff member to the staff table | 
| add_atc | ATC  | Adds an atc to the atc table | 
| add_runway | RUNWAY  | Adds a runway to the runway table | 
| add_equipment | EQUIPMENT  | Adds an equipment to the equipment table | 
| add_maintenance | MAINTENANCE  | Adds a maintenance record to the maintenance table | 
| add_inspection | INSPECTION | Adds an inspection record to the inspection table |
| delete_staff | STAFF | Deletes a staff member from the staff table |
| delete_runway | RUNWAY | Deletes a runway from the runway table |
| delete_equipment | EQUIPMENT | Deletes an equipment from the equipment table |
| delete_maintenance | MAINTENANCE | Deletes a maintenance record from the maintenance table |
| calculate_pay | STAFF | Calculates the pay of all staff members based on role and overtime status |

## Functions 
| Name | Tables Involved | What It Does |
|-----------|-----------------|--------------|
| update_staff_dept | STAFF | Updates a staff member's department in the staff table and returns status message |
| update_atc_assigned_airspace | ATC | Updates an atc's assigned airspace in the airspace table and returns status message|
| update_runway_identifier | RUNWAY | Updates a runway's identifier in the runway table and returns status message |
| update_equipment_status | EQUIPMENT | Updates an equipment's status in the equipment table and returns status message |
| update_maintenance_status | MAINTENANCE | Updates the status of a maintenance record in the maintenance table and returns status message |

## Packages
| Name | Tables Involved | What It Does |
|-----------|-----------------|--------------|
| pkg_staff | STAFF, ATC | Provides subprograms for adding, deleting, and updating staff details |
| pkg_runway | RUNWAY | Provides subprograms for adding, deleting, and updating  runway details |
| pkg_equipment | EQUIPMENT | Provides subprograms for adding, deleting, and updating equipment details |
| pkg_maintenance | MAINTENANCE | Provides subprograms for adding, deleting, and updating maintenance details  | 
| pkg_inspection | INSPECTION | Provides subprograms for adding inspection details | 

## Explicit Cursor
| Name | Tables Involved | What It Does |
|-----------|-----------------|--------------|
| staff_cursor | STAFF | Retrieves details of all active staff members. Cursor is used in `calculate_pay` procedure |

## Window Functions 

| Window Functions | Tables Involved |Query Performed |
|-----------|-----------------------|-----------------|
| `COUNT` & `DENSE_RANK` | STAFF | Display all departments, the no of employees it has, and a ranking column based on the employees count | 
| `LAG` | EQUIPMENT | Compare the last inspection dates of aircrafts|

## Exception Handling
Exception handling was implemented in each suprograms to catch errors to do with invalid user input and/or database operations, such as `NO_DATA_FOUND` and `DUP_VAL_ON_INDEX` exceptions. User-friendly message were used to provide the subprogram user with an understanding of the failure without seeing a cryptic error message.

## Transactions
Database operations that involve inserting, deleting, or updating a table are treated as transactions that can either be executed completely or fail completely. This was possible with the help of `COMMIT` and `ROLLBACK`. 