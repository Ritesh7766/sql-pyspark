# QUALIFY: First Purchase (Easy) · PySpark
# https://leetdata.ai/problems/qualify-first-purchase
# Accepted on leetdata.ai · 2026-12-08

# session: DuckDBSession (SQLFrame-compatible)
# F: pyspark.sql.functions
# Assign your result to 'result' (a DataFrame)
# Note: .collect() and .toPandas() are blocked
# Tip: PySpark has no QUALIFY — compute the row number, filter, drop it.

purchases = session.table("purchases")

result = purchases.select(
  'customer_id',
  'purchase_time',
  'amount',
  F.row_number().over(
    Window.partitionBy('customer_id').orderBy('purchase_time')
  ).alias('order_rank')
).filter(
  # F.row_number().over(
  #   Window.partitionBy('customer_id').orderBy('purchase_time')
  # ) == 1
  F.col('order_rank') == 1
).drop('order_rank')
