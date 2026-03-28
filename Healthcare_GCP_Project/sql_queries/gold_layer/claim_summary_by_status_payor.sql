CREATE TABLE IF NOT EXISTS `gold_dataset.claims_summary_by_status_payor` (
    claim_status STRING,
    payor_type STRING,
    Year INT64,
    TotalClaims INT64,
    TotalClaimAmount FLOAT64,
    TotalPaidAmount FLOAT64
);

TRUNCATE TABLE `gold_dataset.claims_summary_by_status_payor`;

INSERT INTO `gold_dataset.claims_summary_by_status_payor`
SELECT
  c.claim_status,
  c.payor_type,
  EXTRACT(YEAR FROM c.claim_date) AS Year,
  COUNT(c.claim_ID) AS TotalClaims,
  SUM(c.claim_amount) AS TotalClaimAmount,
  SUM(c.paid_amount) AS TotalPaidAmount
FROM `silver_dataset.claims` c
GROUP BY c.claim_status, c.payor_type, Year;