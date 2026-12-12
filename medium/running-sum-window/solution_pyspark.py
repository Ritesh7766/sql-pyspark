# Running Sum Window (Medium) · PySpark
# https://leetdata.ai/problems/running-sum-window
# Accepted on leetdata.ai · 2026-12-10

# session: DuckDBSession (SQLFrame-compatible)
# F: pyspark.sql.functions
# Assign your result to 'result' (a DataFrame)
# Note: .collect() and .toPandas() are blocked

from pyspark.sql.window import Window

daily_sales = session.table("daily_sales")

result = (
    daily_sales
    .withColumn(
        'running_total',
        F.sum('amount').over(
            Window.partitionBy('region').orderBy('date')
        )
    )
    .select('region', 'date', 'amount', 'running_total')
    .orderBy('region', 'date')
)
