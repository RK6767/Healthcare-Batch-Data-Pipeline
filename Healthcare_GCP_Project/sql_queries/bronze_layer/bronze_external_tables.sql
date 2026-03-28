CREATE EXTERNAL TABLE IF NOT EXISTS `project-c7e27c37-71b8-4ff6-800.bronze_dataset.departments` 
OPTIONS (
  format = 'JSON',
  uris = ['gs://healthcare_6767/landing/hospital/departments/*.json']
);

CREATE EXTERNAL TABLE IF NOT EXISTS `project-c7e27c37-71b8-4ff6-800.bronze_dataset.encounters` 
OPTIONS (
  format = 'JSON',
  uris = ['gs://healthcare_6767/landing/hospital/encounters/*.json']
);

CREATE EXTERNAL TABLE IF NOT EXISTS `project-c7e27c37-71b8-4ff6-800.bronze_dataset.patients` 
OPTIONS (
  format = 'JSON',
  uris = ['gs://healthcare_6767/landing/hospital/patients/*.json']
);

CREATE EXTERNAL TABLE IF NOT EXISTS `project-c7e27c37-71b8-4ff6-800.bronze_dataset.providers` 
OPTIONS (
  format = 'JSON',
  uris = ['gs://healthcare_6767/landing/hospital/providers/*.json']
);

CREATE EXTERNAL TABLE IF NOT EXISTS `feisty-flow-466306-f6.bronze_dataset.transactions` 
OPTIONS (
  format = 'JSON',
  uris = ['gs://avd-bucket-10/landing/hospital/transactions/*.json']
);

