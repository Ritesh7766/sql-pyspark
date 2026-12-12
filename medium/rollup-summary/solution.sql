-- Rollup Summary (Medium) · SQL
-- https://leetdata.ai/problems/rollup-summary
-- Accepted on leetdata.ai · 2026-10-22

select cast(year as varchar) as year, quarter, total_sales from (
  select sum(amount) as total_sales, 'ALL' as year, 'ALL' as quarter
  from sales
  union all
  select sum(amount) as total_sales, year, 'ALL' as quarter
  from sales
  group by year
  union all
  select sum(amount) as total_sales, year, quarter
  from sales
  group by year, quarter
) order by cast(year as varchar), quarter;
