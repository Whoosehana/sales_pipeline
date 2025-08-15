#!/bin/bash

RAW_FILE="data/raw/sales_report.csv"
PROCESSED_FILE="data/processed/sales_summary.csv"
STATS_FILE="data/processed/sales_stats.csv"

cut -d',' -f1,2,3,6 "$RAW_FILE" > "$PROCESSED_FILE"

awk -F',' 'NR>1 {sum+=$3; if($3>max) max=$3; count++} END{print "Count,Average,Max"; print count","sum/count","max}' "$RAW_FILE" > "$STATS_FILE"

echo "Pipeline completed. Processed file: $PROCESSED_FILE, Stats file: $STATS_FILE"
