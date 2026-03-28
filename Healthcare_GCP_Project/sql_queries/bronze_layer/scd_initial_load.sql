INSERT INTO silver_dataset.customers_scd
SELECT
  CAST(ABS(FARM_FINGERPRINT(CONCAT(CAST(CustomerID AS STRING), CAST(CURRENT_TIMESTAMP() AS STRING)))) AS INT64),
  CustomerID,
  Name,
  Address,
  Phone,
  CURRENT_TIMESTAMP(),
  TIMESTAMP('9999-12-31 23:59:59'),
  TRUE,
  TO_HEX(SHA256(CONCAT(IFNULL(Address, ''), IFNULL(Phone, '')))),
  CURRENT_TIMESTAMP()
FROM bronze_dataset.customers_raw;
