# Dormant Users Report (Medium) · pandas
# https://leetdata.ai/problems/dormant-users-report
# Accepted on leetdata.ai · 2026-10-27

# Tables are pre-loaded as pandas DataFrames: users, activity
# pd (pandas) and np (numpy) are available
# Assign your result DataFrame to 'result'

as_of = pd.Timestamp("2024-06-30")
last = activity.groupby("user_id", as_index=False).agg(last_ts=("event_time", "max"))
last["last_activity_date"] = last["last_ts"].dt.normalize()
joined = users.merge(last[["user_id", "last_activity_date"]], on="user_id", how="left")
joined["days_dormant"] = (as_of - joined["last_activity_date"]).dt.days
result = joined[joined["last_activity_date"].isna() | (joined["days_dormant"] > 14)][["user_id", "username", "last_activity_date", "days_dormant"]]
