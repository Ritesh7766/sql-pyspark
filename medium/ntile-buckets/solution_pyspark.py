# NTILE Buckets (Medium) · PySpark
# https://leetdata.ai/problems/ntile-buckets
# Accepted on leetdata.ai · 2026-12-12

# session: DuckDBSession (SQLFrame-compatible)
# F: pyspark.sql.functions
# Assign your result to 'result' (a DataFrame)
# Note: .collect() and .toPandas() are blocked

from pyspark.sql.window import Window

products = session.table("products")

result = (
    products
    .withColumn(
        "quartile",
        F.ntile(4).over(
            Window.orderBy("price")
        )
    )
    .orderBy("quartile", "price")
)
