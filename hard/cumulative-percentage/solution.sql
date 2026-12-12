-- Cumulative Sales Percentage (Hard) · SQL
-- https://leetdata.ai/problems/cumulative-percentage
-- Accepted on leetdata.ai · 2026-10-19

select category, product, sales_amount,
sum(sales_amount) over(
  partition by category
) as category_total,
sum(sales_amount) over(
  partition by category
  order by sales_amount desc
) as cumulative_sales,
round(cumulative_sales / category_total * 100, 2)
as cumulative_pct
from category_sales;
