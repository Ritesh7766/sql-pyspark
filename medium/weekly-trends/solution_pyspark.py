# Weekly Trends (Medium) · PySpark
# https://leetdata.ai/problems/weekly-trends
# Accepted on leetdata.ai · 2026-12-08

# session: DuckDBSession (SQLFrame-compatible)
# F: pyspark.sql.functions
# Assign your result to 'result' (a DataFrame)
# Note: .collect() and .toPandas() are blocked

from pyspark.sql.window import Window

sales = session.table("daily_sales")

weekly_sales = (
  sales.groupBy(F.date_trunc('week', 'sale_date').cast('date').alias('week_start'))
  .agg(F.sum('revenue').alias('weekly_revenue'))
  .orderBy('week_start')
)

combined_metric = (
  weekly_sales.select(
    'week_start',
    'weekly_revenue',
    F.lag('weekly_revenue').over(Window.orderBy('week_start')).alias('prev_week_revenue')
  )
)

result = combined_metric.select(
  'week_start',
  'weekly_revenue',
  'prev_week_revenue',
  (
    (F.col('weekly_revenue') - F.col('prev_week_revenue')) 
    / F.col('prev_week_revenue') * 100
  ).alias('wow_change_pct')
).filter(F.col('prev_week_revenue').isNotNull())
