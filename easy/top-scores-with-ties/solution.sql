-- Top Scores With Ties (Easy) · SQL
-- https://leetdata.ai/problems/top-scores-with-ties
-- Accepted on leetdata.ai · 2026-10-17

select * from (
  select player, score,
  dense_rank() over (order by score desc) as score_rank
  from leaderboard
) where score_rank <= 3
order by score_rank, player;
