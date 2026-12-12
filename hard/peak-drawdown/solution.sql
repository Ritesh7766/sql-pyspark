-- Peak and Drawdown (Hard) · SQL
-- https://leetdata.ai/problems/peak-drawdown
-- Accepted on leetdata.ai · 2026-10-20

select portfolio_id, value_day, value,
max(value) over(
  partition by portfolio_id order by value_day
  rows between unbounded preceding and current row
) as peak,
(peak - value) * 100.0 / peak as drawdown_pct
from portfolio_values order by portfolio_id, value_day;
