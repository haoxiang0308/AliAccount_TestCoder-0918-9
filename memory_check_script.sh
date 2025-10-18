#!/bin/bash

# Script to check system memory usage
echo "Memory Usage Report"
echo "==================="
echo "Date: $(date)"
echo ""
echo "Memory information:"
free -h
echo ""
echo "Memory usage percentage:"
echo "$(free | grep Mem | awk '{printf("%.2f%%"), $3/$2 * 100.0}')"
echo ""
echo "Detailed memory information:"
cat /proc/meminfo