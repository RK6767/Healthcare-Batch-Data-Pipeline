CREATE TABLE IF NOT EXISTS `gold_dataset.patient_billing_summary` (
    PatientID STRING,
    TotalEncounters INT64,
    TotalBilled FLOAT64,
    TotalPaid FLOAT64,
    TotalClaims INT64,
    AvgDeductible FLOAT64
);

TRUNCATE TABLE `gold_dataset.patient_billing_summary`;

INSERT INTO `gold_dataset.patient_billing_summary`
SELECT
  t.PatientID,
  COUNT(DISTINCT t.EncounterID) AS TotalEncounters,
  SUM(t.Amount) AS TotalBilled,
  SUM(t.PaidAmount) AS TotalPaid,
  COUNT(DISTINCT c.claim_ID) AS TotalClaims,
  AVG(c.Deductible) AS AvgDeductible
FROM `silver_dataset.transactions` t
JOIN `silver_dataset.claims` c 
  ON t.TransactionID = c.transaction_ID
GROUP BY t.PatientID;