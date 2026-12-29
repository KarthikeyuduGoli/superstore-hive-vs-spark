#!/usr/bin/env bash
# Usage (from the repository root): bash gcp/copy_from_bucket.sh <your-bucket>
set -euo pipefail
BUCKET="${1:?Usage: copy_from_bucket.sh <your-bucket>}"
mkdir -p data
gsutil cp "gs://${BUCKET}/data/sales_records_cleaned.csv" data/
