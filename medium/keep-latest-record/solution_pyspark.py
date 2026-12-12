# Keep the Latest Record (Medium) · PySpark
# https://leetdata.ai/problems/keep-latest-record
# Accepted on leetdata.ai · 2026-12-09

# session: DuckDBSession (SQLFrame-compatible)
# F: pyspark.sql.functions
# Window is available
# Assign your result to 'result' (a DataFrame)
# Note: .collect() and .toPandas() are blocked
# Tip: Window.partitionBy(...).orderBy(F.col(...).desc()) + F.row_number()

updates = session.table("profile_updates")

w = Window.partitionBy('user_id').orderBy(F.col('updated_at').desc())

result = (
  updates
  .withColumn('rn', F.row_number().over(w))
  .filter(F.col('rn') == 1)
  .select('user_id', 'email', 'city', 'updated_at')
  .orderBy('user_id')
)
