# NASA Web Log Analytics using Hive and MongoDB

## Project Overview

This project implements a multi-pipeline ETL and analytics framework for NASA HTTP web server logs (July and August 1995).

Two technologies were implemented:

1. Apache Hive
2. MongoDB

The same dataset was processed using both systems and equivalent analytical queries were executed.

---

## Dataset

Source:

- NASA_access_log_Jul95
- NASA_access_log_Aug95

Fields extracted:

- host
- log_date
- log_hour
- http_method
- resource_path
- protocol_version
- status_code
- bytes_transferred

---

## Environment

- WSL Ubuntu 24.04
- Java 8
- Hadoop 3.x
- Hive 3.1.3
- MongoDB 7.0
- PostgreSQL 16

---

## Implemented Queries

### Query 1: Daily Traffic Summary

Output:

- log_date
- status_code
- request_count
- total_bytes

### Query 2: Top Requested Resources

Output:

- resource_path
- request_count
- total_bytes
- distinct_host_count

### Query 3: Hourly Error Analysis

Output:

- log_date
- log_hour
- error_request_count
- total_request_count
- error_rate
- distinct_error_hosts

---

## Files Included

- Hive_queries.sql
- Mongo_queries.js
- setup_commands.sh
- data_cleaning.sh

---

## How to Run

### Hive

```bash
hive -f Hive_queries.sql

mongosh Mongo_queries.js
```
