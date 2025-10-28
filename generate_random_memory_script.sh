#!/bin/bash

# Generate a random filename with .sh extension in the workspace directory
random_name=$(mktemp -p /workspace --suffix=.sh)
echo "Generated random filename: $random_name"

# Write the memory checking script to the random file
cat > "$random_name" << 'EOF'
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
echo "Memory Usage by Process (Top 10):"
echo "================================="
ps aux --sort=-%mem | head -11
EOF

# Make the random file executable
chmod +x "$random_name"

echo "Memory checking script saved to: $random_name"
echo "You can run it with: bash $random_name"