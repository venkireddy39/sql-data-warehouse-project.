```sql
/*
===============================================================================
Project       : Data Warehouse Project
Layer         : Bronze Layer
Purpose       : Load raw CSV files into Bronze layer tables.
Architecture  : Medallion Architecture (Bronze → Silver → Gold)

Source Systems:
1. CRM
2. ERP

===============================================================================
*/


/*
===============================================================================
1. LOAD CRM CUSTOMER INFORMATION
===============================================================================
*/

BULK INSERT bronze.crm_cust_info
FROM 'D:\Data engineer\DWH-project-DWbaraa\sql-data-warehouse-project\datasets\source_crm\cust_info.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    TABLOCK
);

-- Check loaded data
SELECT TOP 10 * FROM bronze.crm_cust_info;

-- Count total records
SELECT COUNT(*) AS total_records FROM bronze.crm_cust_info;


/*
===============================================================================
2. LOAD CRM PRODUCT INFORMATION
===============================================================================
*/

BULK INSERT bronze.crm_prd_info
FROM 'D:\Data engineer\DWH-project-DWbaraa\sql-data-warehouse-project\datasets\source_crm\prd_info.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    TABLOCK
);

-- Check loaded data
SELECT TOP 10 * FROM bronze.crm_prd_info;

-- Count total records
SELECT COUNT(*) AS total_records FROM bronze.crm_prd_info;


/*
===============================================================================
3. LOAD CRM SALES DETAILS
===============================================================================
*/

BULK INSERT bronze.crm_sales_details
FROM 'D:\Data engineer\DWH-project-DWbaraa\sql-data-warehouse-project\datasets\source_crm\sales_details.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    TABLOCK
);

-- Check loaded data
SELECT TOP 10 * FROM bronze.crm_sales_details;

-- Count total records
SELECT COUNT(*) AS total_records FROM bronze.crm_sales_details;


/*
===============================================================================
4. LOAD ERP CUSTOMER INFORMATION
===============================================================================
*/

BULK INSERT bronze.erp_cust_az12
FROM 'D:\Data engineer\DWH-project-DWbaraa\sql-data-warehouse-project\datasets\source_erp\CUST_AZ12.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    TABLOCK
);

-- Check loaded data
SELECT TOP 10 * FROM bronze.erp_cust_az12;

-- Count total records
SELECT COUNT(*) AS total_records FROM bronze.erp_cust_az12;


/*
===============================================================================
5. LOAD ERP LOCATION INFORMATION
===============================================================================
*/

BULK INSERT bronze.erp_loc_a101
FROM 'D:\Data engineer\DWH-project-DWbaraa\sql-data-warehouse-project\datasets\source_erp\LOC_A101.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    TABLOCK
);

-- Check loaded data
SELECT TOP 10 * FROM bronze.erp_loc_a101;

-- Count total records
SELECT COUNT(*) AS total_records FROM bronze.erp_loc_a101;


/*
===============================================================================
6. LOAD ERP PRODUCT CATEGORY INFORMATION
===============================================================================
*/

BULK INSERT bronze.erp_px_cat_g1v2
FROM 'D:\Data engineer\DWH-project-DWbaraa\sql-data-warehouse-project\datasets\source_erp\PX_CAT_G1V2.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    TABLOCK
);

-- Check loaded data
SELECT TOP 10 * FROM bronze.erp_px_cat_g1v2;

-- Count total records
SELECT COUNT(*) AS total_records FROM bronze.erp_px_cat_g1v2;


/*
===============================================================================
END OF BRONZE DATA LOADING SCRIPT

SUMMARY:
CRM TABLES: 3
ERP TABLES: 3

TOTAL TABLES LOADED: 6

===============================================================================
*/
```
