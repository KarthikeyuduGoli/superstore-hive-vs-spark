-- Replace <user> with your HDFS username.
CREATE EXTERNAL TABLE IF NOT EXISTS weblogs_1 (
  `RowID` int, `OrderID` string, `OrderDate` string, `ShipDate` string,
  `ShipMode` string, `Customer` string, `CustomerName` string, `Segment` string,
  `Country` string, `City` string, `State` string, `Zipcode` string,
  `Region` string, `ProductID` string, `Category` string, `Sub-Category` string,
  `ProductName` string, `Sales` double, `Quantity` int, `Discount` double,
  `Profit` double
)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ','
STORED AS TEXTFILE
LOCATION '/user/<user>/data/sales_records_cleaned/'
TBLPROPERTIES ("skip.header.line.count"="1");
