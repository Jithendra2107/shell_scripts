#!/bin/bash

LOG_DIR="/home/jithendra/logs"
ERROR_PATTREN=("ERROR" "FATAL" "CRITICAL")
LOG_REPORT="/home/jithendra/logs/log_report.txt"

LOG_FILES=$(find "$LOG_DIR" -name "*.log" -mtime -1) 
echo -e "Log Files:\n$LOG_FILES" > "$LOG_REPORT"

for log_file in $LOG_FILES; do
    echo "=============================================================" >> "$LOG_REPORT"
    echo "==========$log_file==========" >> "$LOG_REPORT"
    echo "=============================================================" >> "$LOG_REPORT"

    for pattren in "${ERROR_PATTREN[@]}"; do
        echo -e "\n$pattren issues in the $log_file:" >> "$LOG_REPORT"
        grep -c "$pattren" "$log_file" >> "$LOG_REPORT"
        echo -e "List:" >> "$LOG_REPORT"
        grep "$pattren" "$log_file" >> "$LOG_REPORT"
    done
done

echo -e "\n Error Issues found, Log report is ready! File location:$LOG_REPORT"