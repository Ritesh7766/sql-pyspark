# Percent Rank Scores (Medium) · PySpark
# https://leetdata.ai/problems/percent-rank-scores
# Accepted on leetdata.ai · 2026-12-10

# session: DuckDBSession (SQLFrame-compatible)
# F: pyspark.sql.functions
# Assign your result to 'result' (a DataFrame)
# Note: .collect() and .toPandas() are blocked

from pyspark.sql.window import Window

test_scores = session.table("test_scores")

result = (
    test_scores
    .withColumn(
        'percent_rank',
        F.percent_rank().over(
            Window.orderBy('score')
        )
    )
    .select('name', 'score', 'percent_rank')
    .orderBy('percent_rank', 'name')
)
