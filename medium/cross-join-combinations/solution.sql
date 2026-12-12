-- Cross Join Combinations (Medium) · SQL
-- https://leetdata.ai/problems/cross-join-combinations
-- Accepted on leetdata.ai · 2026-10-27

select color_name, size_name
from colors cross join sizes
order by color_name, size_name;
