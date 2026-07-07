Analyze the Apache-style access log provided at `/app/access.log` and generate a summary report.

### Success Criteria
1. Save your findings to the absolute path `/app/report.json`.
2. The output must be a valid JSON object.
3. The report must contain the following fields:
    - `total_requests`: The total number of request entries in the log.
    - `unique_ips`: The count of unique IP addresses.
    - `top_path`: The most frequently requested URL path.

Ensure the values are calculated accurately based on the provided log file.