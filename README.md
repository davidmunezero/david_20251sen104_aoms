# Airport Operations Management System (AOMS)

## Project Identity

- **Project title:** Airport Operations Management System (AOMS)
- **Student:** Munezero David
- **Student ID:** 20251SEN104
- **Group:** Group B
- **PDB name:** `tue_20251sen104_david_aoms_db`
- **Institution:** Adventist University of Central Africa
- **Faculty:** Faculty of Information Technology
- **Course:** INSY 8311 - Database Development with PL/SQL
- **Instructor:** Tr. Eric Maniraguha

The complete project presentation is available in [docs/presentation/final_presentation.pptx](docs/presentation/final_presentation.pptx).

## Problem and Objectives

### Problem Statement

Technological advances in aviation are outpacing small airports' ability to adapt. Many small airports lack specialized IT staff and cannot afford robust, commercial IT solutions, making it difficult to meet operational needs within budget constraints.

### Main Objective

To design and implement a cost-effective, easy-to-manage AOMS that centralizes and automates airport-side operational information in a normalized Oracle database and provides analytics for decision-making.

### Specific Objectives

- Model, normalize, and implement an integrated database for staff, air traffic control, runways, equipment, maintenance, and inspections.
- Enforce data integrity and reliable relationships with primary keys, foreign keys, check constraints, unique constraints, indexes, and cascading rules.
- Automate routine database operations using Oracle PL/SQL procedures, functions, packages, cursors, exception handling, and transactions.
- Implement trigger-based business rules and audit logging
- Create clear views and reports for airport operational analysis.
- Build an interactive Microsoft Power BI dashboard connected to the Oracle PDB.

## Data Source

The primary Kaggle dataset is [Airport Operations Multi-Table Dataset](https://www.kaggle.com/datasets/sinanshereef/airport-operations-multi-table-dataset), by Shereef (n.d.).

- **Licences:** Kaggle source under Creative Commons Attribution 4.0; supplementary runway data under the Minnesota Government public-domain license; FAA inspection data is in the public domain.
- **Dataset size:** 9 Kaggle CSV files, 1 Minnesota runway CSV file, 1 FAA inspection CSV file, and 1 synthetic airport-equipment CSV file.
- **Scope:** Raw files include staff, flights, passengers, baggage, gate events, security screening, retail transactions, maintenance, runways, inspections, and synthetic equipment data.
- **Dataset card:** [data/dataset_card.md](data/dataset_card.md)

## Business Process

The modelled process is **equipment maintenance**: a technician submits a maintenance plan for approval, performs approved maintenance, submits a report, and an inspector assesses and records the equipment as usable or unusable.

- **Modeling tool:** draw.io, using a UML/swimlane-style activity diagram.
- **Published Phase I diagram:** [Equipment maintenance activity diagram](https://viewer.diagrams.net/?tags=%7B%7D&lightbox=1&highlight=0000ff&edit=_blank&layers=1&nav=1&title=aoms_equip_maintenance.drawio&dark=auto#Uhttps%3A%2F%2Fdrive.google.com%2Fuc%3Fid%3D1IWLlhPEPnwq5OdCgkdH-TuF5rz5Lf3CL%26export%3Ddownload)
- **Process explanation:** [docs/business_process/business_process_explanation.pdf](docs/business_process/business_process_explanation.pdf)

## Database Design

![AOMS Entity-Relationship Diagram](docs/design/erd.png)

- **ERD:** [docs/design/erd.png](docs/design/erd.png)
- **Data dictionary:** [docs/design/data_dictionary.md](docs/design/data_dictionary.md)
- **Normalization:** [docs/design/normalization.md](docs/design/normalization.md)
- **Database implementation:** [database/](database/)

The design contains staff and specialized staff roles, runways, equipment, maintenance records, and inspections. It applies 1NF, 2NF, and 3NF, with referential and referential-action decisions documented in the data dictionary.

## PL/SQL, Triggers, and Security

- **Procedures and functions:** Add/delete operational records, update staff, ATC, runway, equipment, and maintenance details, and calculate staff pay. See [plsql/README.md](plsql/README.md).
- **Packages:** `pkg_staff`, `pkg_runway`, `pkg_equipment`, `pkg_maintenance`, and `pkg_inspection` group related database operations.
- **Analytics:** Explicit cursors and SQL window functions support staff ranking and equipment inspection analysis.
- **Triggers:** A maintenance trigger rejects INSERT, UPDATE, and DELETE operations on weekdays or configured holidays.
- **Audit log:** `audit_logs` and `log_audit` record every allowed or denied maintenance operation; autonomous-transaction logging persists the audit row even when the main operation is denied.
- **Security measures:** Bind variables separate SQL code from user input, constraints validate database values, referential rules protect relationships, and least-privilege PDB access is provided through the `david_admin` database user. COMMIT and ROLLBACK enforce complete or failed database transactions, and exception handling returns meaningful application errors.
- **Tests:** [tests/](tests/) and [database/tests/](database/tests/)

## Innovation

The innovation is an interactive Microsoft Power BI dashboard connected directly to the Oracle PDB. It summarizes airport operational metrics, visualizes trends, and helps management identify and investigate operational issues.

- **Tool:** Microsoft Power BI with the Oracle Client for Microsoft Tools.
- **Innovation folder:** [innovation/](innovation/)
- **Power BI documentation:** [innovation/README.md](innovation/README.md)
- **Dashboard file:** [innovation/PowerBI Dashboard.pbix](innovation/PowerBI%20Dashboard.pbix)
- **Dashboard preview:** [innovation/screenshot/aoms_dashboard.png](innovation/screenshot/aoms_dashboard.png)

## Challenges and Future Work

### Challenge

Finding a complete, internally consistent airport dataset was difficult. Data was therefore aggregated from several sources and supplemented by a synthetic equipment dataset. Cleaning, data-type conversion, deduplication, and relationship creation required additional work because the source tables were not already aligned to the intended airport schema.

### Future Work
A powerful addition to the project is integrating AI-assisted analysis and insight generation into the Power BI dashboard.

## Conclusion
The ****Airport Operations Management System (AOMS)** delivers on the promise of a cost-free, easy-to-manage database solution for managing airport operations. 

## References
Airport Cooperative Research Program. (2015). *Alternative IT delivery methods and best practices for small airports*. The National Academies Press. https://doi.org/10.17226/22198

Federal Aviation Administration. (2015). *Airport data and information program* (Advisory Circular No. 150/5300-19). https://www.faa.gov/regulations_policies/advisory_circulars/index.cfm/go/document.information/documentID/1019199

Moon, S., Kim, G., Seo, H., Jun, J., & Park, E. (2025). A study on information strategy planning (ISP) for applying smart technologies to airport facilities in South Korea. *Aerospace, 12*(7), 595. https://doi.org/10.3390/aerospace12070595

Shereef. (n.d.). *Airport operations multi-table dataset* [Data set]. Kaggle. https://www.kaggle.com/datasets/sinanshereef/airport-operations-multi-table-dataset
