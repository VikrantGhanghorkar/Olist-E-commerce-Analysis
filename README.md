# Olist E-commerce Analysis — Performance & Customer Insights

An end-to-end data analytics portfolio project using **SQL Server, Power Query, Power BI and DAX** to examine marketplace orders, customer purchasing behaviour, product sales, payment patterns, delivery reliability and customer reviews.

> **Scope:** Eight linked CSV files from the Brazilian E-Commerce Public Dataset by Olist. The analysis is historical and descriptive; it does not build a predictive model or establish causation.

## Project snapshot

| Metric | Result |
|---|---:|
| Source CSV files used | 8 (geolocation file excluded) |
| Source rows across the eight files | 550,759 |
| Orders | 99,441 |
| Delivered orders | 96,478 (97.02%) |
| Delivered gross product sales | R$13,221,498.11 |
| Average delivered order product value | R$137.04 |
| Review records / average score | 99,224 / 4.09 out of 5 |
| Late deliveries among dated delivered orders | 7,826 / 96,470 (8.11%) |
| Overall cancellations | 625 / 99,441 (0.63%) |

All financial values are in **Brazilian Real (BRL)**. Gross product sales sum item prices and exclude freight. Average order value is calculated from delivered order-level product totals.

## Key findings

- Delivered orders account for 97.02% of all orders in the supplied extract.
- Delivered gross product sales total R$13.22M; the average gross product value per delivered order is R$137.04.
- Health & Beauty, Watches & Gifts and Bed & Bath Table are the leading product categories by delivered gross product sales.
- Credit card is the dominant payment method by delivered payment value (about 78.46%).
- SQL Q15 finds an average order-level review score of 4.29 for on-time/early delivered orders and 2.57 for late deliveries. This is an association, not proof of causation.
- The documented Power BI `Average Review Score` measure averages review rows rather than order-level averages. On this extract it also rounds to 4.29 and 2.57; the exact weighting differs from SQL Q15. See `PowerBI/DAX_Reference.md` for the optional SQL-aligned measure.
- Only 3.00% of customers with at least one delivered purchase made two or more delivered purchases during the observed period (2,801 of 93,358).
- Cancellation rates reach 93.75% in September 2018 and 100% in October 2018, but those months contain only 16 and four orders. Treat them as low-denominator observations at the sparse end of the extract.

See [`Documentation/Stakeholder_Findings_Recommendations.pdf`](Documentation/Stakeholder_Findings_Recommendations.pdf) for the separate management-facing findings and recommended actions.

## Power BI report

The PBIX contains three pages:

### 1. Executive Overview

![Executive Overview](assets/page1_dashboard.png)

KPIs for total orders, delivered orders, delivered gross product sales, unique customers and cancellation rate; monthly sales trend; top product categories; order-status distribution.

### 2. Sales & Operations

![Sales & Operations](assets/page2_dashboard.png)

Payment value, average order value, freight, delivery rate; monthly order performance; payment-method mix; top sellers by gross product sales.

### 3. Customer Experience

![Customer Experience](assets/page3_dashboard.png)

Review distribution; review score by delivery performance; average review score by product category; monthly cancellation rate.

The three dashboard images show the final report pages. The Executive Overview shows the final 0.63% cancellation KPI, and the Sales & Operations page shows the Top 10 seller visual limited to exactly ten sellers. See `PowerBI/Screenshots/README.md` for image descriptions. The saved PBIX remains the interactive source of truth.

## Data source and preparation

Source: [Brazilian E-Commerce Public Dataset by Olist — Kaggle](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce). The Kaggle page identifies the dataset licence as **CC BY-NC-SA 4.0**. Attribute the dataset to Olist, retain the licence terms when redistributing source files, and use it for non-commercial purposes only.

The eight source CSVs are **not bundled in this GitHub-ready package**. Obtain them from the official [Olist Kaggle dataset](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce), observing its CC BY-NC-SA 4.0 terms. The original geolocation CSV was excluded from the analysis. This project did **not** use an Excel cleaning workbook and did **not** create a separate cleaned CSV/Excel output. Preparation was performed in SQL Server and Power Query.

The source `product_category_name_translation` CSV contains 71 rows. Two missing non-NULL category mappings were added to the SQL Server lookup table for 13 product records; the 610 products with genuinely NULL source categories were preserved. Details are in [`Documentation/Source_Information.md`](Documentation/Source_Information.md).

## Data modelling: from SQL Server relationships to the Power BI model

The project contains two distinct modelling stages. First, the eight CSV tables were imported into SQL Server and the project designed and validated their primary/composite keys and foreign-key relationships. Next, the normalized SQL tables were imported into Power BI. The first Power BI model view exposed a one-to-one `customer_id` relationship between customers and orders because `customer_id` is unique in both source tables in this extract. Since `customer_unique_id` represents the underlying person across customer records, Power Query created `DimCustomer` from distinct `customer_unique_id` values and merged that key into `FactOrders` using `customer_id`.

The final Power BI model contains four facts (`FactOrders`, `FactOrderItems`, `FactPayments`, `FactReviews`) and four dimensions (`DimCustomer`, `DimProduct`, `DimSeller`, `DimDate`). It is a star-schema-informed multi-fact constellation: `FactOrders` is the order-header transaction fact and shared hub, while item, payment and review facts preserve their own grains. `DimProduct` includes English category labels merged from the translation lookup. `DimDate` supplies calendar attributes and active/inactive order-date roles. Single-direction one-to-many relationships were used in the final model.

The report documents both stages separately: the [SQL Server schema](SQL/Screenshots/SQL_Server_Source_Relationship_Diagram.png), the [initial Power BI import view (genuine Power BI Model View screenshot)](PowerBI/Screenshots/PowerBI_Initial_Imported_Model.png), and the [final Power BI analytical model](PowerBI/Screenshots/PowerBI_Analytical_Model.png). The initial-import image is the original Power BI application screenshot supplied for the project, not a schematic reconstruction. See the Project Report for the modelling decisions, row grains, relationships and validation.

## SQL analysis

| File | Focus |
|---|---|
| `01_Data_Integrity_Checks.sql` | NULL profiles, key uniqueness, duplicate composite keys, referential integrity, date coverage and translation checks. |
| `02_Data_Quality_Profiling.sql` | Marketplace activity, status distribution, monthly activity and sales, average order value, customer-state contribution. |
| `03_Customer_Analysis.sql` | Customer-record versus underlying-customer counts, one-time/repeat purchasers, monthly new/returning customers and RFM profile. |
| `04_Product_Performance.sql` | Product-category gross sales and top products. |
| `05_Customer_Experience.sql` | Delivery reliability, payment methods, review distribution and late-delivery/review association. |

The stakeholder recommendations are a separate deliverable and are intentionally not represented as a SQL question or query.

## Repository structure

```text
Olist_Ecommerce_Analysis_Project/
├── README.md
├── SQL/
│   ├── README.md
│   ├── 01_Data_Integrity_Checks.sql
│   ├── 02_Data_Quality_Profiling.sql
│   ├── 03_Customer_Analysis.sql
│   ├── 04_Product_Performance.sql
│   └── 05_Customer_Experience.sql
├── PowerBI/
│   ├── README.md
│   ├── DAX_Reference.md
│   ├── Validation_Note.md
│   ├── Olist_Ecommerce_Analysis.pbix
│   └── Screenshots/                 # Three report pages + initial/final model views
├── Documentation/
│   ├── Project_Report.docx / .pdf
│   ├── Stakeholder_Findings_Recommendations.docx / .pdf
│   └── Figures/                     # SQL Server schema and Power BI model
└── assets/                          # Dashboard and schema images for README
```

## Reproducing the analysis

1. Download the source dataset from Kaggle, observing the CC BY-NC-SA 4.0 terms. The CSVs are not included in this repository package.
2. Create a SQL Server database named `OlistEcommerceDB` (or adjust the PBIX connection to your database).
3. Import the eight CSVs using the table names referenced by the SQL scripts. Recreate the keys and relationships shown in `assets/SQL_Server_Source_Relationship_Diagram.png`.
4. Apply the two category translation mappings documented in `Documentation/Source_Information.md` to the SQL Server lookup table. The source translation CSV is not modified.
5. Run the five scripts in `SQL/` in order, selecting the correct database context in SSMS.
6. Open `PowerBI/Olist_Ecommerce_Analysis.pbix`, update the SQL Server connection to your local instance/database, refresh, and compare the KPI definitions with the SQL outputs.
7. See `PowerBI/DAX_Reference.md` and `PowerBI/Validation_Note.md` for measure logic, date roles, and validation cautions.

## Important limitations

- The order extract spans 4 September 2016 to 17 October 2018. September and October 2018 contain only 16 and four orders; there are no delivered orders in those months. Do not treat this sparse tail as a complete trading period.
- The repeat-purchase rate is measured within this observed period, not over a customer's lifetime.
- Reviews belong to orders, not SKUs. Category ratings are review-record-weighted order-level proxies: a multi-category order can contribute its review records to more than one category, and multiple review records for one order contribute separately to a category average.
- The delivery-date-unavailable review group contains only eight reviews. Its 4.50 average is not evidence of superior delivery.
- Delivery/review differences are associations, not causal estimates.
- Payment records, order items, orders and reviews have different grains and must not be combined indiscriminately.
- The geolocation file was excluded, so no latitude/longitude mapping is included.

## Public repository contents

This repository package omits the `Data/` directory and all source CSV files to keep the download small. The PBIX may contain imported source records; its redistribution must remain non-commercial and comply with the dataset CC BY-NC-SA 4.0 attribution and ShareAlike terms.

## Licence and attribution

Dataset: Olist, *Brazilian E-Commerce Public Dataset by Olist*, Kaggle. https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce. Licence: CC BY-NC-SA 4.0. The project analysis, SQL scripts and documentation are original portfolio work; the third-party dataset retains its own licence and attribution requirements.
