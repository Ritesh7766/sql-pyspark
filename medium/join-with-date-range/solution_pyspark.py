# Join with Date Range (Medium) · PySpark
# https://leetdata.ai/problems/join-with-date-range
# Accepted on leetdata.ai · 2026-12-12

# session: DuckDBSession (SQLFrame-compatible)
# F: pyspark.sql.functions
# Assign your result to 'result' (a DataFrame)
# Note: .collect() and .toPandas() are blocked

events = session.table("events")
subscriptions = session.table("subscriptions")

result = (
    events.alias("e")
    .join(
        subscriptions.alias("s"),
        kind="inner",
        on=(
            (F.col("e.user_id") == F.col("s.user_id"))
            & (F.col("s.start_date") <= F.col("e.event_date"))
            & (F.col("e.event_date") <= F.col("s.end_date"))
        )
    )
    .select(
        F.col("e.user_id").alias("user_id"),
        "event_id",
        "event_type",
        "event_date",
        "sub_id",
        "plan"
    )
    .orderBy("user_id", "event_date")
)
