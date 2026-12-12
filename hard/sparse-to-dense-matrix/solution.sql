-- Sparse to Dense Feature Matrix (Hard) · SQL
-- https://leetdata.ai/problems/sparse-to-dense-matrix
-- Accepted on leetdata.ai · 2026-10-28


select user_id, feature, coalesce(uses, 0) as uses
from users cross join features
left join feature_usage
using (feature, user_id);
