IF exists( select 1 from sys.databse where Name ='DataWarehouse')
begin 
	Alter Database DataWarehouse SET SINGLE_USER with ROLLBACK IMMEDIATE;
	Drop Database Datawarehouse;
END;
GO 
--Create datawarehouse database
Create Database DataWarehouse ;
use DataWarehouse;
GO

create schema bronze;
GO
create schema silver;
Go

create schema Gold;
