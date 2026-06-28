#!/bin/bash

THRESHOLD=90

DISK_USAGE=$(df / | grep / | awk '{print $5}' | sed 's/%//')

echo "Disk Usage $DISK_USAGE%"

if [ $DISK_USAGE -gt $THRESHOLD ]; then
    echo -e "\n Alert⚠️: Disk Reached the $THRESHOLD%, Current Used $DISK_USAGE%!!"
else
    echo "✅ Safe: Disk usage is under control ($DISK_USAGE%)."    
fi