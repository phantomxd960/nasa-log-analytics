#!/bin/bash

# ==========================================
# NASA Log Dataset Preparation Script
# ==========================================

mkdir -p ~/Downloads
cd ~/Downloads

echo "Downloading NASA logs..."
wget https://ita.ee.lbl.gov/traces/NASA_access_log_Jul95.gz
wget https://ita.ee.lbl.gov/traces/NASA_access_log_Aug95.gz

echo "Extracting files..."
gunzip NASA_access_log_Jul95.gz
gunzip NASA_access_log_Aug95.gz

echo "Combining files..."
cat NASA_access_log_Jul95 NASA_access_log_Aug95 > nasa_combined_logs.txt

echo "Creating HDFS directories..."
hdfs dfs -mkdir -p /project/nasa_etl/raw

echo "Uploading raw files to HDFS..."
hdfs dfs -put -f NASA_access_log_Jul95 /project/nasa_etl/raw/
hdfs dfs -put -f NASA_access_log_Aug95 /project/nasa_etl/raw/

echo "If parsed PSV exists, convert to TSV..."
if [ -f /tmp/parsed_logs_clean.psv ]; then
    tr '|' '\t' < /tmp/parsed_logs_clean.psv > /tmp/parsed_logs.tsv
    cp /tmp/parsed_logs.tsv ~/parsed_logs.tsv
fi

echo "Data preparation complete."