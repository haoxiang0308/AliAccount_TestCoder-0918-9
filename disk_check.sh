#!/bin/bash

# Check disk usage and alert if over 80%
THRESHOLD=80

# Get disk usage percentage (removing the % sign)
USAGE=$(df / | grep -v Filesystem | awk '{print $5}' | sed 's/%//')

# Check if usage is numeric and compare with threshold
if [[ $USAGE =~ ^[0-9]+$ ]] && [ $USAGE -gt $THRESHOLD ]; then
    echo "ALERT: Disk usage is at ${USAGE}% which is above the ${THRESHOLD}% threshold!"
    exit 1
else
    echo "Disk usage is at ${USAGE}% - within acceptable limits."
    exit 0
fi