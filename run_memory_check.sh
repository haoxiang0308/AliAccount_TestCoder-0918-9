#!/bin/bash

# Execute the memory check script and save output to a file with random name
OUTPUT_FILE="/workspace/memory_usage_$(openssl rand -hex 8).txt"
echo "Running memory check and saving to: $OUTPUT_FILE"
/workspace/memory_check_script.sh > "$OUTPUT_FILE"

echo "Memory check completed. Output saved to: $OUTPUT_FILE"
ls -la "$OUTPUT_FILE"