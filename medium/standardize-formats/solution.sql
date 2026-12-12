-- Standardize Formats (Medium) · SQL
-- https://leetdata.ai/problems/standardize-formats
-- Accepted on leetdata.ai · 2026-11-02

select address_id, name, city,
case
  when lower(state) like '%ca%' then 'CA'
  when lower(state) like '%new%' then 'NY'
  when lower(state) like '%ny%' then 'NY'
  when lower(state) like '%tx' then 'TX'
  when lower(state) like '%tex%' then 'TX'
  when lower(state) like '%fl%' then 'FL'
  when lower(state) like '%wa%' then 'WA'
end as state
from addresses order by address_id;
