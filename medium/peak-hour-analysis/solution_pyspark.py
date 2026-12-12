# Peak Hour Analysis (Medium) · PySpark
# https://leetdata.ai/problems/peak-hour-analysis
# Accepted on leetdata.ai · 2026-12-10

# session: DuckDBSession (SQLFrame-compatible)
# F: pyspark.sql.functions
# Assign your result to 'result' (a DataFrame)
# Note: .collect() and .toPandas() are blocked

from pyspark.sql.window import Window

requests = session.table("web_requests")

result = (
  requests
  .withColumn(
    'hour',
    F.hour('request_time')
  )
  .groupBy('hour')
  .agg(F.count('*').alias('request_count'))
  .withColumn(
    'rank',
    F.rank().over(
      Window.orderBy(F.col('request_count').desc())
    )
  )
  .filter(F.col('rank') <= 5)
  .select('hour', 'rank','request_count')
  .orderBy('rank', 'hour')
)
