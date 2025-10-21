#!/bin/bash

# Check disk usage and alert if over 80%
THRESHOLD=80

# Get disk usage percentage (removing the % sign)
USAGE=$(df -h / | awk 'NR==2 {print $5}' | sed 's/%//')

# Convert to integer for comparison
USAGE_INT=$(echo $USAGE | sed 's/%//')

if [ $USAGE_INT -gt $THRESHOLD ]; then
    echo "ALERT: Disk usage is at ${USAGE}% which is above the threshold of ${THRESHOLD}%"
    # Optionally, you could send an email or log this to a file
    logger "Disk usage alert: ${USAGE}%"
else
    echo "Disk usage is at ${USAGE}%, which is within acceptable limits."
fi