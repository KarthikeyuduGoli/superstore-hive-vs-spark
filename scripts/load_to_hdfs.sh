#!/usr/bin/env bash
# Upload the cleaned file to HDFS. Run from the repository root on the cluster.
set -euo pipefail
TARGET="/user/$(whoami)/data/sales_records_cleaned"
hdfs dfs -mkdir -p "$TARGET"
hdfs dfs -put -f data/sales_records_cleaned.csv "$TARGET/"
hdfs dfs -ls "$TARGET"
