CREATE OR REPLACE TABLE bronze_dataset.customers_raw AS
SELECT 101 AS CustomerID, 'A' AS Name, 'BBSR' AS Address, '1111' AS Phone
UNION ALL
SELECT 102, 'B', 'PUNE', '2222';

CREATE OR REPLACE TABLE silver_dataset.customers_scd (
  sk_customer_key INT64,
  CustomerID INT64,
  Name STRING,
  Address STRING,
  Phone STRING,
  start_date TIMESTAMP,
  end_date TIMESTAMP,
  is_current BOOL,
  HashID_ChangeCheck STRING,
  SilverLoadTime TIMESTAMP
);
CREATE EXTERNAL TABLE IF NOT EXISTS `feisty-flow-466306-f6.bronze_dataset.transactions` 
OPTIONS (
  format = 'JSON',
  uris = ['gs://avd-bucket-10/landing/hospital/transactions/*.json']
);

