-- Row Number Basics (Medium) · SQL
-- https://leetdata.ai/problems/row-number-basics
-- Accepted on leetdata.ai · 2026-10-18

select name, grade, score,
row_number() over(partition by grade order by score desc) as row_num
from students order by grade, row_num;
