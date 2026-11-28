# Data folder

- `Raw/` contains the eight original Olist CSV files used in the project.
- `Source_Information.md` documents the official Kaggle source, licence, row counts, excluded geolocation file and the two SQL Server product-category lookup additions.

The CSVs were imported into SQL Server, where the project established primary keys (including composite keys) and foreign-key relationships. The designed relational structure is documented in `../SQL/Screenshots/SQL_Server_Source_Relationship_Diagram.png`. This schema-design and integrity-validation work preceded the analytical SQL queries.

No separate cleaned Excel or CSV output was created. Data preparation was performed in SQL Server and Power Query. The originals under `Raw/` are preserved as received.
