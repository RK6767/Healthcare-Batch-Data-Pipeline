MERGE INTO silver_dataset.customers_scd AS target
USING (
  SELECT
    CustomerID,
    Name,
    Address,
    Phone,
    CURRENT_TIMESTAMP() AS CurrentLoadDate,
    TO_HEX(SHA256(CONCAT(IFNULL(Address, ''), IFNULL(Phone, '')))) AS HashID_ChangeCheck
  FROM bronze_dataset.customers_raw
) AS source
ON target.CustomerID = source.CustomerID AND target.is_current = TRUE

WHEN MATCHED AND target.HashID_ChangeCheck != source.HashID_ChangeCheck
THEN UPDATE SET
  target.end_date = TIMESTAMP_SUB(source.CurrentLoadDate, INTERVAL 1 MICROSECOND),
  target.is_current = FALSE,
  target.SilverLoadTime = source.CurrentLoadDate

WHEN NOT MATCHED THEN
INSERT (
  sk_customer_key, CustomerID, Name, Address, Phone,
  start_date, end_date, is_current, HashID_ChangeCheck, SilverLoadTime
)
VALUES (
  CAST(ABS(FARM_FINGERPRINT(CONCAT(source.CustomerID, CAST(source.CurrentLoadDate AS STRING)))) AS INT64),
  source.CustomerID, source.Name, source.Address, source.Phone,
  source.CurrentLoadDate,
  TIMESTAMP('9999-12-31 23:59:59'),
  TRUE,
  source.HashID_ChangeCheck,
  source.CurrentLoadDate
)

WHEN NOT MATCHED BY SOURCE AND target.is_current = TRUE
THEN UPDATE SET
  target.end_date = TIMESTAMP_SUB(CURRENT_TIMESTAMP(), INTERVAL 1 MICROSECOND),
  target.is_current = FALSE,
  target.SilverLoadTime = CURRENT_TIMESTAMP();