# LAG & LEAD Comparison (Medium) · PySpark
# https://leetdata.ai/problems/lag-lead-comparison
# Accepted on leetdata.ai · 2026-12-12

# session: DuckDBSession (SQLFrame-compatible)
# F: pyspark.sql.functions
# Assign your result to 'result' (a DataFrame)
# Note: .collect() and .toPandas() are blocked

from pyspark.sql.window import Window

stock_prices = session.table("stock_prices")

w = Window.partitionBy("ticker").orderBy("date")

result = (
    stock_prices
    .withColumn(
        "prev_price",
        F.lag("price").over(w)
    )
    .withColumn(
        "next_price",
        F.lead("price").over(w)
    )
    .orderBy("ticker", "date")
)
