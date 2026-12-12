-- Dedupe: Keep the Most Complete Row (Medium) · SQL
-- https://leetdata.ai/problems/dedupe-keep-most-complete
-- Accepted on leetdata.ai · 2026-10-18

-- Keep row with fewest null values
-- identify by email, keep min contact id
-- find completeness score of each row

with T as (
  select
    contact_id, 
    email,
    name,
    phone,
    company,
    (
      case when name is not null then 1 else 0 end
      +
      case when phone is not null then 1 else 0 end
      +
      case when company is not null then 1 else 0 end
    ) as completeness
  from contacts
)
select 
  contact_id, email, name, phone, company
from T
qualify row_number() over(
  partition by email
  order by completeness desc, contact_id
) == 1
order by email;
