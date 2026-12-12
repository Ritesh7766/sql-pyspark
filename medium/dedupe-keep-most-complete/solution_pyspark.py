# Dedupe: Keep the Most Complete Row (Medium) · PySpark
# https://leetdata.ai/problems/dedupe-keep-most-complete
# Accepted on leetdata.ai · 2026-12-12

# session: DuckDBSession (SQLFrame-compatible)
# F: pyspark.sql.functions
# Window: pyspark.sql.Window
# Assign your result to 'result' (a DataFrame)
# Note: .collect() and .toPandas() are blocked
# Tip: build a completeness column first, then rank with row_number over a Window.

contacts = session.table("contacts")

w = (
  Window
  .partitionBy("email")
  .orderBy(F.col("completeness").desc(), "contact_id")
)

completeness = (
  contacts
  .withColumn(
    "completeness",
    F.when(F.col("name").isNull(), 0).otherwise(1)
    + F.when(F.col("phone").isNull(), 0).otherwise(1)
    + F.when(F.col("company").isNull(), 0).otherwise(1)
  )
  .withColumn(
    "rn",
    F.row_number().over(w)
  )
  .filter(F.col("rn") == 1)
)

result = completeness
