# data-warehouse


This project shows how to build a complete Data Warehouse in **MySQL** from scratch. It takes raw CSV files from CRM and ERP systems, cleans up messy data, and organizes everything into clean tables and views ready for reporting and data analysis.

---

## Project Architecture (Medallion Design)

The data flows through three layers:

1. **Bronze Layer (Raw Data)**
   * Loads raw CSV files directly into MySQL tables without changing any values.
   * Scripts: `scripts/bronze/ddl_bronze.sql` and `scripts/bronze/load_bronze.sql`

2. **Silver Layer (Cleaned Data)**
   * Removes duplicate records, fixes blank or invalid dates/numbers, and standardizes text values (such as gender, marital status, and country names).
   * Scripts: `scripts/silver/ddl_silver.sql` and `scripts/silver/load_silver.sql`

3. **Gold Layer (Reporting Views)**
   * Combines the cleaned Silver tables into a Star Schema with 3 business-ready views:
     * `gold.dim_customers` — Complete customer details
     * `gold.dim_products` — Active product catalog and categories
     * `gold.fact_sales` — Sales transactions linked to customers and products
   * Script: `scripts/gold/ddl_gold.sql`

---

## Folder Structure

```text
data-warehouse/
├── datasets/
│   ├── source_crm/          # Raw CRM CSV files (cust_info, prd_info, sales_details)
│   └── source_erp/          # Raw ERP CSV files (CUST_AZ12, LOC_A101, PX_CAT_G1V2)
├── scripts/
│   ├── init_database.sql    # Creates bronze, silver, and gold databases
│   ├── bronze/              # Bronze table definitions and bulk-load scripts
│   ├── silver/              # Silver table definitions and data-cleaning scripts
│   └── gold/                # Gold Star Schema analytical views
└── README.md
```

---

## How to Run This Project in MySQL

1. **Create the databases:**
   Run `scripts/init_database.sql` to create the `bronze`, `silver`, and `gold` databases.
2. **Create and load the Bronze layer:**
   * Run `scripts/bronze/ddl_bronze.sql` to create the raw tables.
   * Update the CSV file paths in `scripts/bronze/load_bronze.sql` to match your computer, then run it in the MySQL terminal with `--local-infile=1`:
     ```bash
     mysql --local-infile=1 -u root -p < scripts/bronze/load_bronze.sql
     ```
3. **Create and load the Silver layer:**
   * Run `scripts/silver/ddl_silver.sql` to create the cleaned tables.
   * Run `scripts/silver/load_silver.sql` to clean and transform the data.
4. **Create the Gold views:**
   * Run `scripts/gold/ddl_gold.sql` to create `dim_customers`, `dim_products`, and `fact_sales`.

---

## Tools Used
* **Database:** MySQL 8.0
* **Editor:** Visual Studio Code (SQLTools)
* **Data Modeling:** Medallion Architecture & Star Schema
*
