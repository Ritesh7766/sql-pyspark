-- Limit Top Results (Easy) · SQL
-- https://leetdata.ai/problems/limit-top-results
-- Accepted on leetdata.ai · 2026-10-30

select player_name, score
from scores
order by score desc
limit 5;
