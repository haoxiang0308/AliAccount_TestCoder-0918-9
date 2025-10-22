#!/bin/bash

# Script to check system memory usage
echo "Memory Usage Information:"
echo "========================="
free -h

echo ""
echo "Detailed Memory Information:"
echo "============================"
cat /proc/meminfo

echo ""
echo "Memory Usage Percentage:"
echo "========================"
MEM_USAGE=$(free | grep Mem | awk '{printf("%.2f%%", $3/$2 * 100.0)}')
echo "Memory Usage: $MEM_USAGE"

# Generate random name for the output file
RANDOM_NAME="memory_report_$(date +%s)_$$.sh"

# Save the memory information to the randomly named file
{
    echo "# Memory Report Generated on $(date)"
    echo "# Memory Usage Information:"
    free -h
    echo ""
    echo "# Detailed Memory Information:"
    cat /proc/meminfo
    echo ""
    echo "# Memory Usage Percentage:"
    echo "# Memory Usage: $MEM_USAGE"
} > "$RANDOM_NAME"

echo ""
echo "Memory information saved to: $RANDOM_NAME"