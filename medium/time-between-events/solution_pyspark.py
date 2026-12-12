# Time Between Events (Medium) · PySpark
# https://leetdata.ai/problems/time-between-events
# Accepted on leetdata.ai · 2026-12-12

# session: DuckDBSession (SQLFrame-compatible)
# F: pyspark.sql.functions
# Assign your result to 'result' (a DataFrame)
# Note: .collect() and .toPandas() are blocked

from pyspark.sql.window import Window

events = session.table("events")

w = Window.partitionBy("user_id").orderBy("event_date")

result = (
  events
  .withColumn(
    "prev_event_date",
    F.lag("event_date").over(w)
  )
  .filter(F.col("prev_event_date").isNotNull())
  .withColumn(
    "days_between",
    F.datediff(F.col("event_date"), F.col("prev_event_date"))
  )
  .orderBy("user_id", "event_date")
)
