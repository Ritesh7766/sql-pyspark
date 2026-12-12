-- Median Score by Department (Hard) · SQL
-- https://leetdata.ai/problems/median-calculation
-- Accepted on leetdata.ai · 2026-10-19

select department,
median(score) as median_score
from scores group by department order by department;
