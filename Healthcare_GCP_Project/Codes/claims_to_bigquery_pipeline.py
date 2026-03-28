from pyspark.sql import SparkSession
from pyspark.sql.functions import input_file_name, when

spark = SparkSession.builder \
    .appName("Healthcare Claims Ingestion") \
    .getOrCreate()

BUCKET_NAME = "healthcare_6767"
CLAIMS_BUCKET_PATH = f"gs://{BUCKET_NAME}/landing/claims/*.csv"
BQ_TABLE = "project-c7e27c37-71b8-4ff6-800.bronze_dataset.claims"
TEMP_GCS_BUCKET = BUCKET_NAME   # ✅ fixed

claims_df = spark.read.csv(CLAIMS_BUCKET_PATH, header=True)

claims_df = claims_df.dropDuplicates()

(claims_df.write
    .format("bigquery")
    .option("table", BQ_TABLE)
    .option("temporaryGcsBucket", TEMP_GCS_BUCKET)
    .mode("overwrite")
    .save())