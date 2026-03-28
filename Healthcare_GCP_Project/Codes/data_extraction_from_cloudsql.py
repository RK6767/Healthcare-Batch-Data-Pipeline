spark = SparkSession.builder \
    .appName("DE_Project") \
    .config("spark.jars", "/usr/share/java/mysql-connector-j-8.0.32.jar") \
    .getOrCreate()

jdbc_url = "jdbc:mysql://146.148.97.48:3306/health_db"

properties = {
    "user": "user1",
    "password": "@Rohit6767",
    "driver": "com.mysql.cj.jdbc.Driver"
}

patients.df = spark.read.jdbc(url=jdbc_url, table="patients", properties=properties)
providers_df = spark.read.jdbc(url=jdbc_url, table="providers", properties=properties)
encounters_df = spark.read.jdbc(url=jdbc_url, table="encounters", properties=properties)
departments_df = spark.read.jdbc(url=jdbc_url, table="departments", properties=properties)
transactions_df = spark.read.jdbc(url=jdbc_url, table="transactions", properties=properties)

patients_df.show()