# Month-over-Month Growth (Medium) · PySpark
# https://leetdata.ai/problems/month-over-month-growth
# Accepted on leetdata.ai · 2026-12-09

# session: DuckDBSession (SQLFrame-compatible)
# F: pyspark.sql.functions
# Assign your result to 'result' (a DataFrame)
# Note: .collect() and .toPandas() are blocked

from pyspark.sql.window import Window

revenue = session.table("monthly_revenue")

w = Window.orderBy('month_date')

result = (
  revenue
  .withColumn('prev_month_revenue', F.lag('revenue').over(w))
  .filter(F.col('prev_month_revenue').isNotNull())
  .withColumn(
    'growth_pct',
    (F.col('revenue') - F.col('prev_month_revenue'))
    / F.col('prev_month_revenue') * 100
  )
  .select('month_date', 'revenue', 'prev_month_revenue', 'growth_pct')
  .orderBy('month_date')
)
