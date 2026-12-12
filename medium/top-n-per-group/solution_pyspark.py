# Top N per Group (Medium) · PySpark
# https://leetdata.ai/problems/top-n-per-group
# Accepted on leetdata.ai · 2026-12-10

# session: DuckDBSession (SQLFrame-compatible)
# F: pyspark.sql.functions
# Assign your result to 'result' (a DataFrame)
# Note: .collect() and .toPandas() are blocked

from pyspark.sql.window import Window

products = session.table("products")

result = (
  products
  .withColumn(
    'rank',
    F.row_number().over(
        Window.partitionBy('category').orderBy(F.col('rating').desc()
      )
    )
  )
  .filter(F.col('rank') <= 3)
  .select('category', 'product_name', 'rating', 'rank')
  .orderBy('category', 'rank')
)
