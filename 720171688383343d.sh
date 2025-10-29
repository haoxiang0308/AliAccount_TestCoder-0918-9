#!/bin/bash

# Check disk usage and alert if over 80%
THRESHOLD=80

# Get disk usage percentage (removing the % sign)
USAGE=$(df -h / | awk 'NR==2 {print $5}' | sed 's/%//')

# Check if usage is numeric
if ! [[ "$USAGE" =~ ^[0-9]+$ ]]; then
    echo "Error: Could not parse disk usage"
    exit 1
fi

# Compare usage to threshold
if [ "$USAGE" -gt "$THRESHOLD" ]; then
    echo "ALERT: Disk usage is ${USAGE}% which is above the ${THRESHOLD}% threshold!"
    # You can add additional alert mechanisms here (email, logging, etc.)
else
    echo "Disk usage is ${USAGE}%, which is within acceptable limits."
fi

exit 0