-- Percent Rank Scores (Medium) · SQL
-- https://leetdata.ai/problems/percent-rank-scores
-- Accepted on leetdata.ai · 2026-10-18

select name, score,
percent_rank() over (order by score) as percent_rank
from test_scores
order by percent_rank, name;
