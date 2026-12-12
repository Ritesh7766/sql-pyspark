# Price As-Of Order Time (Medium) · PySpark
# https://leetdata.ai/problems/price-as-of-order
# Accepted on leetdata.ai · 2026-12-12

# session: DuckDBSession (SQLFrame-compatible)
# F: pyspark.sql.functions
# Assign your result to 'result' (a DataFrame)
# Note: .collect() and .toPandas() are blocked
# Tip: rename price_history's product_id before the conditional join,
# then F.row_number() per order_id ordered by effective_from desc.

orders = session.table("orders")
price_history = session.table("price_history")

result = (
    orders.alias("o")
    .join(
        price_history.alias("p"),
        how="inner",
        on=(
            (F.col("o.product_id") == F.col("p.product_id"))
            & (F.col("o.order_time") >= F.col("p.effective_from"))
        ),
    )
    .withColumn(
        "rn",
        F.row_number().over(
            Window
            .partitionBy("order_id")
            .orderBy(F.col("effective_from").desc())
        )
    )
    .filter(F.col("rn") == 1)
    .withColumn(
        "order_total",
        F.col("o.quantity") * F.col("p.price")
    )
    .select(
        F.col("o.order_id").alias("order_id"),
        F.col("o.product_id").alias("product_id"),
        F.col("p.price").alias("unit_price"),
        "order_total",
    )
    .orderBy("order_id")
)
