#!/bin/bash

LOG_DIR="/home/jithendra/logs"
ERROR_PATTREN=("ERROR" "FATAL" "CRITICAL")

LOG_FILES=$(find "$LOG_DIR" -name "*.log" -mtime -1)
echo -e "Log Files:\n$LOG_FILES"

for log_file in $LOG_FILES; do
    echo "============================================================="
    echo "==========$log_file=========="
    echo "============================================================="

    for pattren in "${ERROR_PATTREN[@]}"; do
        echo -e "\n$pattren issues in the $log_file:"
        grep -c "$pattren" "$log_file"
        echo -e "List:"
        grep "$pattren" "$log_file"
    done
done