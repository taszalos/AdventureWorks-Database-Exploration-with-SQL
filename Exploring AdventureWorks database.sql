-- This database was obtained from a SQL curse of Udemy in the next link:
-- https://relational.fit.cvut.cz/dataset/AdventureWorks

-- Activate database
USE AdventureWorks2014;

-- Get number of rows per each table in the database
SELECT table_name, table_rows
FROM INFORMATION_SCHEMA.TABLES 
WHERE TABLE_SCHEMA = 'AdventureWorks2014';

-- Get number of rows in total
SELECT SUM(table_rows) as tot_rows
FROM INFORMATION_SCHEMA.TABLES 
WHERE TABLE_SCHEMA = 'AdventureWorks2014';

-- Get number of columns per each table in the database
SELECT table_name, COUNT(*) TABLE_ATTRIBUTES
FROM INFORMATION_SCHEMA.COLUMNS
WHERE table_schema = 'AdventureWorks2014' 
GROUP BY table_name;

-- Get number of columns in total
SELECT SUM(cols) as tot_cols
FROM (
	SELECT table_name, COUNT(*) cols
	FROM INFORMATION_SCHEMA.COLUMNS
	WHERE table_schema = 'AdventureWorks2014' 
	GROUP BY table_name
    ) x;

-- Get types of columns along the tables
SELECT data_type, COUNT(*)
FROM INFORMATION_SCHEMA.COLUMNS
WHERE table_schema = 'AdventureWorks2014'
GROUP BY data_type;
