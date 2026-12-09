CREATE TABLE bronze.crm_cust_info(
cut_id INT,
cst_key Nvarchar(50),
cst_firstname Nvarchar(50),
cs_lastname Nvarchar(50),
cst_material_status Nvarchar(50),
cst_gndr Nvarchar(50),
cst_create_date		Date
);

CREATE TABLE bronze.crm_prd_info(
prd_id INT,
prd_key Nvarchar(50),
prd_nm Nvarchar(50),
prd_cost INT,
prd_line Nvarchar(50),
prd_start_dt Datetime,
prd_end_dt		Datetime
);

CREATE TABLE bronze.crm_sales_details (
sls_ord_nm Nvarchar(50),
sls_prd_key Nvarchar(50),
sls_cust_id  INT,
sls_order_dt INT,
sls_ship_dt INT,
sls_due_dt  INT,
sls_sales		INT,
sls_qunatity INT,
sls_price INT
);

/*===============================================================================================
ERP DATA LOAD 
=================================================================================================*/

if object_id('bronze.erp_cust_az12','U') IS NOT NULL
DROP Table bronze.erp_cust_az12;

CREATE TABLE bronze.erp_cust_az12(
cid INT,
Bdate Date,
Gen NVarchar(50)

);

CREATE TABLE bronze.erp_lock_a101(
cid INT,
cntry Nvarchar(50)
);

CREATE TABLE bronze.erp_px_cat_g1v2 (
id Int,
cat Nvarchar(50),
subcat Nvarchar(50), 
maintenance Nvarchar(50)
);
