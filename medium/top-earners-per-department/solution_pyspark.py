# Top Earners per Department (Medium) · PySpark
# https://leetdata.ai/problems/top-earners-per-department
# Accepted on leetdata.ai · 2026-12-12

# session: DuckDBSession (SQLFrame-compatible)
# F: pyspark.sql.functions
# Assign your result to 'result' (a DataFrame)
# Note: .collect() and .toPandas() are blocked

from pyspark.sql.window import Window

employees = session.table("employees")

w = (
  Window
  .partitionBy("department")
  .orderBy(F.col("salary").desc())
)

result = (
  employees
  .withColumn(
    "rank",
    F.row_number().over(w)
  )
  .filter(F.col("rank") >= 1 and F.col("rank") <= 2)
  .orderBy("department", "rank")
)
