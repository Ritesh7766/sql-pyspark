# Self Join Managers (Medium) · PySpark
# https://leetdata.ai/problems/self-join-managers
# Accepted on leetdata.ai · 2026-12-12

# session: DuckDBSession (SQLFrame-compatible)
# F: pyspark.sql.functions
# Assign your result to 'result' (a DataFrame)
# Note: .collect() and .toPandas() are blocked

employees = session.table("employees")

result = (
    employees.alias("e1")
    .join(
        employees.alias("e2"), 
        how="left", 
        on=F.col("e1.manager_id") == F.col("e2.emp_id")
    )
    .select(
        F.col("e1.emp_id").alias("emp_id"),
        F.col("e1.name").alias("employee_name"),
        F.col("e2.name").alias("manager_name")
    )
    .orderBy("e1.emp_id")
)
