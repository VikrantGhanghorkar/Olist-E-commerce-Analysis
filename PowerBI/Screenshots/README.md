# Power BI screenshots and model diagrams

The three report-page images show the final Power BI pages and are cropped to the report canvas:

- `page1_dashboard.png` — Executive Overview with the final overall Order Cancellation Rate KPI (0.63%).
- `page2_dashboard.png` — Sales & Operations with the Top 10 Sellers visual filtered to exactly ten sellers by delivered gross product sales.
- `page3_dashboard.png` — Customer Experience with timestamp-based delivery classification, category review proxy and monthly cancellation trend.

The two model images document separate stages of the modelling work:

- `PowerBI_Initial_Imported_Model.png` — genuine Power BI Model View screenshot of the initial import after connecting the eight SQL Server source tables. It shows the source-table relationships before analytical reshaping.
- `PowerBI_Analytical_Model.png` — final Power BI reporting model prepared with Power Query. It contains four fact tables and four dimensions.

The SQL Server relational schema is stored separately at `../../SQL/Screenshots/SQL_Server_Source_Relationship_Diagram.png`. Do not substitute the SQL Server schema image for the Power BI model image or vice versa. The PBIX is the interactive source of truth.
