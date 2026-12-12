# Top Scores With Ties (Easy) · PySpark
# https://leetdata.ai/problems/top-scores-with-ties
# Accepted on leetdata.ai · 2026-12-08

# session: DuckDBSession (SQLFrame-compatible)
# F: pyspark.sql.functions
# Assign your result to 'result' (a DataFrame)
# Note: .collect() and .toPandas() are blocked
# Tip: F.dense_rank().over(Window.orderBy(F.col('score').desc())).

leaderboard = session.table("leaderboard")

result = leaderboard.select(
  'player',
  'score',
  F.dense_rank().over(Window.orderBy(F.col('score').desc())).alias('score_rank')
).filter(F.col('score_rank') <= 3).orderBy('score_rank', 'player')
