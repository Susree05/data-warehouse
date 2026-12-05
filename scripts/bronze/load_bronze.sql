SET @batch_start_time = NOW();

SELECT '===================================' AS status;
SELECT 'Loading Bronze Layer' AS status;
SELECT '===================================' AS status;

SELECT '-----------------------------------' AS status;
SELECT 'Loading CRM Tables' AS status;
SELECT '-----------------------------------' AS status;

SET @start_time = NOW();
SELECT '>> Truncating Table: bronze.crm_cust_info' AS status;
TRUNCATE TABLE bronze.crm_cust_info;

SELECT '>>Inserting Data Into: bronze.crm_cust_info' AS status;
LOAD DATA LOCAL INFILE '/home/black-ninja/projects/dot_files/sql-data-warehouse-project/datasets/source_crm/cust_info.csv'
INTO TABLE bronze.crm_cust_info
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;
SET @end_time = NOW();
SELECT CONCAT('Load duration: ', TIMESTAMPDIFF(SECOND,@start_time,@end_time),'seconds') AS status;

SET @start_time = NOW();
SELECT '>> Truncating Table: bronze.crm_prd_info' AS status;
TRUNCATE TABLE bronze.crm_prd_info;

SELECT '>>Inserting Data Into: bronze.crm_prd_info' AS status;
LOAD DATA LOCAL INFILE '/home/black-ninja/projects/dot_files/sql-data-warehouse-project/datasets/source_crm/prd_info.csv'
INTO TABLE bronze.crm_prd_info
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;
SET @end_time = NOW();
SELECT CONCAT('Load duration: ', TIMESTAMPDIFF(SECOND,@start_time,@end_time),'seconds') AS status;

SET @start_time = NOW();
SELECT '>> Truncating Table: bronze.crm_sales_details' AS status;
TRUNCATE TABLE bronze.sales_details;

SELECT '>>Inserting Data Into: bronze.crm_sales_details' AS status;
LOAD DATA LOCAL INFILE '/home/black-ninja/projects/dot_files/sql-data-warehouse-project/datasets/source_crm/sales_details.csv'
INTO TABLE bronze.crm_sales_details
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;
SET @end_time = NOW();
SELECT CONCAT('Load duration: ', TIMESTAMPDIFF(SECOND,@start_time,@end_time),'seconds') AS status;

SELECT '-----------------------------------' AS status;
SELECT 'Loading ERP Tables' AS status;
SELECT '-----------------------------------' AS status;

SET @start_time = NOW();
SELECT '>> Truncating Table: bronze.erp_cust_az12' AS status;
TRUNCATE TABLE bronze.erp_cust_az12;

SELECT '>>Inserting Data Into: bronze.erp_cust_az12' AS status;
LOAD DATA LOCAL INFILE '/home/black-ninja/projects/dot_files/sql-data-warehouse-project/datasets/source_erp/CUST_AZ12.csv'
INTO TABLE bronze.erp_cust_az12
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;
SET @end_time = NOW();
SELECT CONCAT('Load duration: ', TIMESTAMPDIFF(SECOND,@start_time,@end_time),'seconds') AS status;

SET @start_time = NOW();
SELECT '>> Truncating Table: bronze.erp_loc_a101' AS status;
TRUNCATE TABLE bronze.erp_loc_a101;

SELECT '>>Inserting Data Into: bronze.erp_loc_a101' AS status;
LOAD DATA LOCAL INFILE '/home/black-ninja/projects/dot_files/sql-data-warehouse-project/datasets/source_erp/LOC_A101.csv'
INTO TABLE bronze.erp_loc_a101
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;
SET @end_time = NOW();
SELECT CONCAT('Load duration: ', TIMESTAMPDIFF(SECOND,@start_time,@end_time),'seconds') AS status;

SET @start_time = NOW();
SELECT '>> Truncating Table: bronze.erp_px_cat_giv2' AS status;
TRUNCATE TABLE bronze.erp_px_cat_giv2;

SELECT '>>Inserting Data Into: bronze.erp_px_cat_giv2' AS status;
LOAD DATA LOCAL INFILE '/home/black-ninja/projects/dot_files/sql-data-warehouse-project/datasets/source_erp/PX_CAT_G1V2.csv'
INTO TABLE bronze.erp_px_cat_giv2
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;
SET @end_time = NOW();
SELECT CONCAT('Load duration: ', TIMESTAMPDIFF(SECOND,@start_time,@end_time),'seconds') AS status;

SET @batch_end_time = NOW();
SELECT '===================================' AS status;
SELECT 'Loading Bronze Layer is completed' AS status;
SELECT CONCAT('  -Total Load duration: ',TIMESTAMPDIFF(SECOND,@batch_start_time,@batch_end_time),'seconds') AS status;
SELECT '===================================' AS status;
