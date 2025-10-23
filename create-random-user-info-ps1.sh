#!/bin/bash

# Script to create a PowerShell script with current user information in a randomly named .ps1 file

# Generate a random filename
random_name=$(cat /dev/urandom | tr -dc 'a-zA-Z0-9' | fold -w 12 | head -n 1).ps1

# Get current user information using bash commands (since PowerShell might not be available)
username=$(whoami)
hostname=$(hostname)
home_dir=$HOME
shell=$SHELL
current_dir=$(pwd)
date_info=$(date)

# Create the PowerShell script content
cat << 'EOF' > "$random_name"
# Generated PowerShell script with current user information
# This script was generated on: $(Get-Date)

Write-Host "Current User Information:" -ForegroundColor Green
Write-Host "===========================" -ForegroundColor Green

# Since this was generated in a bash environment, we'll include the bash-derived info
Write-Host "Username: $env:USERNAME"
Write-Host "Computer Name: $env:COMPUTERNAME"
Write-Host "User Domain: $env:USERDOMAIN"
Write-Host "Home Directory: $env:USERPROFILE"
Write-Host "Current Directory: $pwd"

Write-Host ""
Write-Host "Additional Information:" -ForegroundColor Yellow
Write-Host "-----------------------" -ForegroundColor Yellow

Write-Host "All Environment Variables Containing 'USER':"
Get-ChildItem env: | Where-Object {$_.Name -like "*USER*"} | ForEach-Object { Write-Host "$($_.Name) = $($_.Value)" }

Write-Host ""
Write-Host "Current Date/Time: $(Get-Date)"
EOF

# Since we can't use PowerShell variables in the here-document above, 
# we'll replace placeholder content using sed after file creation
sed -i "s/\$(Get-Date)/$(date)/g" "$random_name"

echo "Created PowerShell script with random name: $random_name"
echo "File location: $(pwd)/$random_name"

# Show the content of the generated file
echo ""
echo "Content of generated file:"
echo "=========================="
cat "$random_name"