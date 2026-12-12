# Returning vs New Users (Medium) · PySpark
# https://leetdata.ai/problems/returning-vs-new-users
# Accepted on leetdata.ai · 2026-12-10

# session: DuckDBSession (SQLFrame-compatible)
# F: pyspark.sql.functions
# Assign your result to 'result' (a DataFrame)
# Note: .collect() and .toPandas() are blocked
# Tip: .distinct() on (user_id, day), then F.min('day').over(
# Window.partitionBy('user_id')) marks each user's first day.

activity = session.table("activity")

daily = (
    activity
    .select("user_id", F.to_date("event_time").alias("day"))
    .distinct()
)

result = (
  daily
  .withColumn(
    'rank',
    F.rank().over(
      Window.partitionBy('user_id').orderBy('day')
    )
  )
  .groupBy('day')
  .agg(
    F.count_if(F.col('rank') == 1).alias('new_users'),
    F.count_if(F.col('rank') != 1).alias('returning_users')
  )
  .select('day', 'new_users', 'returning_users')
  .orderBy('day')
)
