-- Fiscal Quarter Summary (Medium) · SQL
-- https://leetdata.ai/problems/fiscal-quarter-summary
-- Accepted on leetdata.ai · 2026-10-21

select 
case
  when month(txn_date) >= 7 and month(txn_date) <= 9 then 1
  when month(txn_date) >= 10 and month(txn_date) <= 12 then 2
  when month(txn_date) >= 1 and month(txn_date) <= 3 then 3
  when month(txn_date) >= 4 and month(txn_date) <= 6 then 4
end as fiscal_quarter, 
case
  when month(txn_date) >= 7 and month(txn_date) <= 12
  then extract(year from txn_date) + 1
  else extract(year from txn_date)
end as fiscal_year,
round(sum(amount), 2) as total_amount,
count(txn_id) as txn_count
from transactions
group by fiscal_year, fiscal_quarter
order by fiscal_year, fiscal_quarter;
