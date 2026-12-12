-- Rank with Ties (Medium) · SQL
-- https://leetdata.ai/problems/rank-with-ties
-- Accepted on leetdata.ai · 2026-10-18

select
    name, subject, score,
    dense_rank() over(partition by subject order by score desc) as dense_rank,
    rank() over(partition by subject order by score desc) as score_rank
from exam_scores
order by subject, score_rank, name;
