# Innovation Using Microsoft Power BI

## Description
I created an interactive dashboard connected to my Oracle Pluggable Database. It summarizes key airport operation metrics, uses graphs to analyze data and pull insights that help the airport management team make concrete decisions.  

## Screenshot
![Dashboard Preview](screenshot/aoms_dashboard.png)

## Tools Used
I installed Microsoft Power BI (version 2.160.1233.0) to make the dashboard. Then I used _Oracle Client (version 19.32) for Microsoft Tools_ to allow me to connect my Oracle PDB to Microsoft Power BI. 

## How to Connect Power BI to Oracle
1. Go to **Home** → **Get Data** → **More**.
2. Select **Database** → **Oracle database**.
3. Complete the fields: 
* **Server**: localhost:1521/<pdb_service_name>
* **Connectivity mode:** Import
* **Authentication kind:** Basic
* **Username:** david_admin
* **Password:** <my_password>
* **Privacy level:** None 
4. **Choose data:** tables from `DAVID_ADMIN`
5. **Load** via import

## How to Run
Open the Power BI Dashboard file; the dashboard should load itself.





