CREATE TABLE IF NOT EXISTS `gold_dataset.encounter_summary` (
    DepartmentID STRING,
    DepartmentName STRING,
    Year INT64,
    EncounterType STRING,
    TotalEncounters INT64,
    UniquePatients INT64,
    UniqueProcedures INT64
);

TRUNCATE TABLE `gold_dataset.encounter_summary`;

INSERT INTO `gold_dataset.encounter_summary`
SELECT
  CAST(e.DepartmentID AS STRING) AS DepartmentID,
  d.name AS DepartmentName,
  EXTRACT(YEAR FROM e.EncounterDate) AS Year,
  e.EncounterType,
  COUNT(DISTINCT e.EncounterID) AS TotalEncounters,
  COUNT(DISTINCT e.PatientID) AS UniquePatients,
  COUNT(DISTINCT e.ProcedureCode) AS UniqueProcedures
FROM `silver_dataset.encounters` e
JOIN `silver_dataset.departments` d 
  ON e.DepartmentID = d.dept_id
GROUP BY 
  e.DepartmentID, d.name, Year, e.EncounterType;