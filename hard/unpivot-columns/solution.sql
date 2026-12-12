-- Unpivot Columns to Rows (Hard) · SQL
-- https://leetdata.ai/problems/unpivot-columns
-- Accepted on leetdata.ai · 2026-11-02

select product_name, q1_sales as sales_amount, 'Q1' as quarter
from quarterly_results
union all
select product_name, q2_sales as sales_amount, 'Q2' as quarter
from quarterly_results
union all
select product_name, q3_sales as sales_amount, 'Q3' as quarter
from quarterly_results
union all
select product_name, q4_sales as sales_amount, 'Q4' as quarter
from quarterly_results
order by product_name;
