#!/bin/bash

# Script to check disk usage and alert if over 80%

# Get disk usage percentage (using df command and extracting the usage number)
disk_usage=$(df -h / | awk 'NR==2 {print $5}' | sed 's/%//')

# Check if disk usage is greater than 80%
if [ "$disk_usage" -gt 80 ]; then
    echo "ALERT: Disk usage is at ${disk_usage}%!"
    echo "Please check your disk space."
else
    echo "Disk usage is at ${disk_usage}%, which is within acceptable limits."
fi