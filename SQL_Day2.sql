--CREATE DATABASE DAAnlytics_Batch3

--Switch or checkout the database which you want usining below query or commands

/*
USE DAAnlytics_Batch3

ALTER DATABASE DAAnlytics_Batch3
MODIFY NAME = DATAAnalytics


USE Test_Rathod

--DROP DATABASE DATAAnalytics

BACKUP DATABASE Test_Rathod
TO DISK = 'E:\Power BI\WeekEndBatc_Sep_Oct\Backup\NewBackup.bak'
*/



CREATE TABLE Employee(EID int PRIMARY KEY, EmpName VARCHAR(100) NOT NULL,
					  Dept varchar(100),DOJ date, Age int CHECK(Age>18)
					  ,CITY varchar(100) DEFAULT('Pune'))


--Therer two ways to see or extract the data from SQL data table
--1 Using GUI (Right Click on Table--->Selected Top 1000 rows)
--2.Using Select Query

SELECT * FROM [Employee]

--Truncate (Delete all the data but structure remain as it is)

TRUNCATE TABLE [Employee]

--DELETE (DROP) all the data alongwith table structure
DROP TABLE  [Employee]


--ALTER Table - Add New column
ALTER TABLE [Employee]
ADD MobileNumber nvarchar(10) CHECK(len(MobileNumber)<>10)

--ALTER Table - Delete column from the table
ALTER TABLE [Employee]
DROP Column MobileNumber

---drop constraint
ALTER TABLE [Employee]
DROP CONSTRAINT [CK__Employee__Mobile__71D1E811]


---Rename column Name
EXEC sp_rename 'Employee.EID', 'Employee_ID'








