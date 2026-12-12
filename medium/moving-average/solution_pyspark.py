# Moving Average (Medium) · PySpark
# https://leetdata.ai/problems/moving-average
# Accepted on leetdata.ai · 2026-12-09

# session: DuckDBSession (SQLFrame-compatible)
# F: pyspark.sql.functions
# Assign your result to 'result' (a DataFrame)
# Note: .collect() and .toPandas() are blocked

from pyspark.sql.window import Window

sensor_readings = session.table("sensor_readings")

w3_moving =  (
  Window
  .partitionBy('sensor_id')
  .orderBy('timestamp')
  .rowsBetween(-2, Window.currentRow)
)

result = (
  sensor_readings
  .select(
    'sensor_id',
    'timestamp',
    'reading',
    F.mean('reading').over(w3_moving).alias('moving_avg')
  )
  .orderBy('sensor_id', 'timestamp')
)
