SHOW GLOBAL VARIABLES LIKE 'local_infile'; # 1. Local Infile이 활성화되어있는지 확인 작업
SET GLOBAL local_infile = 1; # OFF가 되어있을 시 
CREATE database if not exists uk;
USE uk;
CREATE TABLE online_retail_2009_2010 (
    Invoice VARCHAR(20),
    StockCode VARCHAR(20),
    Description TEXT,
    Quantity INT,
    InvoiceDate DATETIME,
    Price DECIMAL(10,2),
    `Customer ID` INT NULL,
    Country VARCHAR(50)
);
LOAD DATA LOCAL INFILE 'C:/Users/LEe/project/uk_online_retail_dataset/online_retail_2009_2010.csv'
INTO TABLE online_retail_2009_2010
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;

CREATE TABLE online_retail_2010_2011 (
    Invoice VARCHAR(20),
    StockCode VARCHAR(20),
    Description TEXT,
    Quantity INT,
    InvoiceDate DATETIME,
    Price DECIMAL(10,2),
    `Customer ID` INT NULL,
    Country VARCHAR(50)
);
LOAD DATA LOCAL INFILE 'C:/Users/LEe/project/uk_online_retail_dataset/online_retail_2010_2011.csv'
INTO TABLE online_retail_2010_2011
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;
----------------------------------------------------
CREATE TABLE if not exists online_retail AS
	SELECT * FROM online_retail_2009_2010
		UNION ALL
	SELECT * FROM online_retail_2010_2011
;

show columns from online_retail;
Alter table online_retail rename column `Customer ID` to Customer_ID;

select COUNT(*) FROM online_retail;
SELECT 
    COUNT(*) AS total_rows,
    MIN(InvoiceDate) AS start_date,
    MAX(InvoiceDate) AS end_date
FROM online_retail;