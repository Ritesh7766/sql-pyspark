# Rank with Ties (Medium) · PySpark
# https://leetdata.ai/problems/rank-with-ties
# Accepted on leetdata.ai · 2026-12-08

# session: DuckDBSession (SQLFrame-compatible)
# F: pyspark.sql.functions
# Assign your result to 'result' (a DataFrame)
# Note: .collect() and .toPandas() are blocked

from pyspark.sql.window import Window

exam_scores = session.table("exam_scores")

window = Window.partitionBy('subject').orderBy(F.col('score').desc())

result = exam_scores.select(
    'name',
    'subject',
    'score',
    F.dense_rank().over(window).alias('dense_rank'),
    F.rank().over(window).alias('score_rank')
).orderBy('subject', 'score_rank', 'name')
