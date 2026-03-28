CREATE TABLE IF NOT EXISTS `gold_dataset.provider_performance_summary` (
    ProviderID STRING,
    FirstName STRING,
    LastName STRING,
    Specialization STRING,
    TotalEncounters INT64,
    AvgBilledAmount FLOAT64,
    AvgPaidAmount FLOAT64,
    ClaimApprovalRate FLOAT64
);

TRUNCATE TABLE `gold_dataset.provider_performance_summary`;

INSERT INTO `gold_dataset.provider_performance_summary`
SELECT
  p.ProviderID,
  p.FirstName,
  p.LastName,
  p.Specialization,
  COUNT(DISTINCT e.EncounterID) AS TotalEncounters,
  AVG(t.Amount) AS AvgBilledAmount,
  AVG(t.PaidAmount) AS AvgPaidAmount,
  ROUND(SUM(CASE WHEN c.claim_status = 'Approved' THEN 1 ELSE 0 END) / COUNT(c.claim_ID), 2) AS ClaimApprovalRate
FROM `silver_dataset.providers` p
JOIN `silver_dataset.encounters` e 
  ON p.ProviderID = e.ProviderID
JOIN `silver_dataset.transactions` t 
  ON e.EncounterID = t.EncounterID
JOIN `silver_dataset.claims` c 
  ON t.TransactionID = c.transaction_id
GROUP BY 
  p.ProviderID, p.FirstName, p.LastName, p.Specialization;