#!/bin/bash

# Script to check disk usage and alert if over 80%

# Get the disk usage percentage (using df command and extracting the usage number)
disk_usage=$(df -h / | awk 'NR==2 {print $5}' | sed 's/%//')

# Check if the disk usage is greater than 80%
if [ "$disk_usage" -gt 80 ]; then
    echo "ALERT: Disk usage is at ${disk_usage}%!"
    echo "Please free up some disk space."
else
    echo "Disk usage is at ${disk_usage}%, which is within acceptable limits."
fi
