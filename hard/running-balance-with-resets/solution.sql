-- Running Balance With Resets (Hard) · SQL
-- https://leetdata.ai/problems/running-balance-with-resets
-- Accepted on leetdata.ai · 2026-10-19

-- segment by resets
with T as (
  select txn_id, account_id, txn_time, amount,
  case
    when txn_type = 'deposit' then 1
    when txn_type = 'withdrawal' then -1
    when txn_type = 'reset' then 0
  end as factor,
  sum(case
    when txn_type = 'reset' then 1 else 0
  end) over(partition by account_id order by txn_time) as streak,
  from ledger
)
select txn_id, account_id, txn_time,
sum(factor * amount) over(partition by (account_id, streak) order by txn_time) as balance
from T order by account_id, txn_id;
