# Semi Join Exists (Medium) · PySpark
# https://leetdata.ai/problems/semi-join-exists
# Accepted on leetdata.ai · 2026-12-12

# session: DuckDBSession (SQLFrame-compatible)
# F: pyspark.sql.functions
# Assign your result to 'result' (a DataFrame)
# Note: .collect() and .toPandas() are blocked

suppliers = session.table("suppliers")
shipments = session.table("shipments")

result = (
    suppliers.alias("sup")
    .join(
        shipments.alias("shp"),
        how="right",
        on=F.col("sup.supplier_id") == F.col("shp.supplier_id")
    )
    .select(
        F.col("sup.supplier_id").alias("supplier_id"),
        F.col("sup.supplier_name").alias("supplier_name"),
        F.col("sup.country").alias("country")
    )
    .distinct()
    .orderBy("supplier_id")
)
