# Data source and preparation notes

## Source

- **Dataset:** Brazilian E-Commerce Public Dataset by Olist
- **Publisher / provider:** Olist
- **Host:** Kaggle
- **Source URL:** https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce
- **Licence shown on Kaggle:** Creative Commons Attribution-NonCommercial-ShareAlike 4.0 International (CC BY-NC-SA 4.0)
- **Observed order purchase range in this project copy:** 2016-09-04 to 2018-10-17
- **Currency:** Brazilian Real (BRL)

Attribution: Olist, *Brazilian E-Commerce Public Dataset by Olist*, Kaggle. The project is not affiliated with or endorsed by Olist. Retain the dataset attribution and licence when sharing the source files. The licence is non-commercial and share-alike.

## Files included

Eight original CSV files are included under `Data/Raw/`:

| File | Rows | Columns |
|---|---:|---:|
| `olist_customers_dataset.csv` | 99,441 | 5 |
| `olist_orders_dataset.csv` | 99,441 | 8 |
| `olist_order_items_dataset.csv` | 112,650 | 7 |
| `olist_order_payments_dataset.csv` | 103,886 | 5 |
| `olist_order_reviews_dataset.csv` | 99,224 | 7 |
| `olist_products_dataset.csv` | 32,951 | 9 |
| `olist_sellers_dataset.csv` | 3,095 | 4 |
| `product_category_name_translation.csv` | 71 | 2 |

The original geolocation CSV was not used in this project and is not included.

## Preparation actually performed

- The eight CSV files were imported into SQL Server, with keys and relationships established for the relational source model.
- SQL scripts were used for integrity checks, profiling and business analysis.
- Power Query was used to create the analytical queries and model tables. It was not used to export a separate cleaned CSV or Excel workbook.
- No Excel cleaning workbook was created for this project.
- The original CSV files in `Data/Raw/` are preserved as source data and are not overwritten by the SQL Server or Power Query transformations.

## Product-category translation correction

The original translation lookup had 71 category rows. During SQL Server data preparation, two missing non-NULL mappings were added to the SQL Server `product_category_translation` table because 13 product records used those category values:

| Portuguese source category | English label added in SQL Server |
|---|---|
| `portateis_cozinha_e_preparadores_de_alimentos` | `Kitchen Appliances & Food Processors` |
| `pc_gamer` | `Gaming PCs` |

The 610 products whose `product_category_name` is genuinely NULL were retained as NULL. They are not the same as non-NULL category values that lacked translations. After the two lookup additions, validation returned zero unmatched non-NULL category values.

The correction was applied in the SQL Server lookup table. The original CSV under `Data/Raw/` remains unchanged. The INSERT operation was documented in the project preparation narrative rather than included as a separate DML script in the five final SQL analysis files.

## Reproducibility

Import the eight files into a SQL Server database using the table names referenced in the SQL scripts. Before running the final integrity checks, apply the two category mappings above to the SQL Server translation table. Keep the original source CSVs unchanged. See `SQL/README.md` and `PowerBI/README.md` for the remaining steps.
