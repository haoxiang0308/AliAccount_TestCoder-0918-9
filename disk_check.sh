#!/bin/bash

# Check disk usage and alert if over 80%
THRESHOLD=80

# Get disk usage percentage (removing the % sign)
USAGE=$(df / | grep -v Filesystem | awk '{print $5}' | sed 's/%//')

# Compare usage to threshold
if [ "$USAGE" -gt "$THRESHOLD" ]; then
    echo "ALERT: Disk usage is at ${USAGE}% which is above the ${THRESHOLD}% threshold!"
    exit 1
else
    echo "Disk usage is at ${USAGE}%, which is below the ${THRESHOLD}% threshold. Current usage is OK."
    exit 0
fi