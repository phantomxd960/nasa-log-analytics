USE nasa_project;

-- Query 1
SELECT
log_date,
status_code,
COUNT(*) AS request_count,
SUM(bytes_transferred) AS total_bytes
FROM parsed_logs
GROUP BY log_date, status_code
ORDER BY log_date, status_code;

-- Query 2
SELECT
resource_path,
COUNT(*) AS request_count,
SUM(bytes_transferred) AS total_bytes,
COUNT(DISTINCT host) AS distinct_host_count
FROM parsed_logs
GROUP BY resource_path
ORDER BY request_count DESC
LIMIT 20;

-- Query 3
SELECT
log_date,
log_hour,
SUM(CASE WHEN status_code BETWEEN 400 AND 599 THEN 1 ELSE 0 END) AS error_request_count,
COUNT(*) AS total_request_count,
ROUND(
100.0 * SUM(CASE WHEN status_code BETWEEN 400 AND 599 THEN 1 ELSE 0 END) / COUNT(*),
2
) AS error_rate,
COUNT(DISTINCT CASE
WHEN status_code BETWEEN 400 AND 599 THEN host
END) AS distinct_error_hosts
FROM parsed_logs
GROUP BY log_date, log_hour
ORDER BY log_date, log_hour;
