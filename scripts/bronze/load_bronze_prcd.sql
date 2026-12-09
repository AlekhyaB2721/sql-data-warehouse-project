EXEC BRONZE.LOAD_BRONZE;
CREATE OR ALTER PROCEDURE bronze.load_bronze AS
BEGIN 
DECLARE @START_TIME DATETIME, @END_TIME DATETIME;
BEGIN TRY
	PRINT '============================================================================================================================';
	Print 'Loading CRM Data in Bronze Tables' ;
	Print '============================================================================================================================';

	SET @START_TIME =GETDATE();

	TRUNCATE TABLE bronze.crm_cust_info;
	BULK INSERT bronze.crm_cust_info
	FROM 'C:\Users\alekh\OneDrive\Desktop\SQL Course -Baraa\DW - Course material\sql-data-warehouse-project (1)\sql-data-warehouse-project\datasets\source_crm\cust_info.csv'
	WITH (
	FIRSTROW =2,
	FIELDTERMINATOR =',',
	TABLOCK 
	);

	SET @END_TIME =GETDATE();
	PRINT '>> LOAD DURATION:'+ CAST(DATEDIFF(SECOND,@START_TIME,@END_TIME) AS NVARCHAR) + ' SECONDS';
	PRINT '>> ---------';


	TRUNCATE TABLE bronze.crm_prd_info;
	BULK INSERT bronze.crm_prd_info
	FROM 'C:\Users\alekh\OneDrive\Desktop\SQL Course -Baraa\DW - Course material\sql-data-warehouse-project (1)\sql-data-warehouse-project\datasets\source_crm\prd_info.csv'
	WITH (
	FIRSTROW =2,
	FIELDTERMINATOR =',',
	TABLOCK 
	);

	TRUNCATE TABLE bronze.crm_sales_details;
	BULK INSERT bronze.crm_sales_details
	FROM 'C:\Users\alekh\OneDrive\Desktop\SQL Course -Baraa\DW - Course material\sql-data-warehouse-project (1)\sql-data-warehouse-project\datasets\source_crm\sales_details.csv'
	WITH (
	FIRSTROW =2,
	FIELDTERMINATOR =',',
	TABLOCK 
	);

	PRINT '============================================================================================================================';
	Print 'Loading ERP Data in Bronze Tables' ;
	Print '============================================================================================================================';

	TRUNCATE TABLE bronze.erp_cust_az12;
	BULK INSERT bronze.erp_cust_az12
	FROM 'C:\Users\alekh\OneDrive\Desktop\SQL Course -Baraa\DW - Course material\sql-data-warehouse-project (1)\sql-data-warehouse-project\datasets\source_erp\cust_az12.csv'
	WITH (
	FIRSTROW =2,
	FIELDTERMINATOR =',',
	TABLOCK 
	);
	
	TRUNCATE TABLE bronze.erp_lock_a101;
	BULK INSERT bronze.erp_lock_a101
	FROM 'C:\Users\alekh\OneDrive\Desktop\SQL Course -Baraa\DW - Course material\sql-data-warehouse-project (1)\sql-data-warehouse-project\datasets\source_erp\lock_a101.csv'
	WITH (
	FIRSTROW =2,
	FIELDTERMINATOR =',',
	TABLOCK 
	);
	
	TRUNCATE TABLE bronze.erp_px_cat_g1v2;
	BULK INSERT bronze.erp_px_cat_g1v2
	FROM 'C:\Users\alekh\OneDrive\Desktop\SQL Course -Baraa\DW - Course material\sql-data-warehouse-project (1)\sql-data-warehouse-project\datasets\source_erp\px_cat_g1v2.csv'
	WITH (
	FIRSTROW =2,
	FIELDTERMINATOR =',',
	TABLOCK 
	);
	END TRY
	BEGIN CATCH 
				PRINT '======================================================================================'
				PRINT 'ERROR OCCURED DURING BONZE LAYER'
				PRINT 'ERROR MESSAGE'+ ERROR_MESSAGE();
				PRINT 'ERROR MESSAGE'+CAST(ERROR_NUMBER() AS VARCHAR);
				PRINT 'ERROR MESSAGE '+ CAST(ERROR_STATE() AS NVARCHAR);
				PRINT '======================================================================================'

	END CATCH 

END;

