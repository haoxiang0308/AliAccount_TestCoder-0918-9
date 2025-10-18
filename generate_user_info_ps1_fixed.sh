#!/bin/bash

# 获取当前用户信息的PowerShell脚本内容
cat > /tmp/user_info_template.ps1 << 'EOF'
# Get current user information
Write-Host "Current User Information:"
Write-Host "==========================="

# Get the current user
$current_user = $env:USERNAME
Write-Host "Username: $current_user"

# Get user domain (if applicable)
$user_domain = $env:USERDOMAIN
Write-Host "Domain: $user_domain"

# Get user profile directory
$user_profile = $env:USERPROFILE
Write-Host "Profile Directory: $user_profile"

# Get user SID
try {
    $user_sid = (Get-CimInstance -ClassName Win32_UserAccount -Filter "Name='$env:USERNAME'").SID
    Write-Host "User SID: $user_sid"
} catch {
    Write-Host "Could not retrieve SID"
}

# Get groups the user belongs to
try {
    $groups = (Get-LocalGroup | Where-Object { (Get-LocalGroupMember $_.Name | Where-Object {$_.Name -like "*$env:USERNAME*"}) }).Name
    Write-Host "Groups: $($groups -join ", ")"
} catch {
    Write-Host "Could not retrieve groups"
}

Write-Host "==========================="
Write-Host "User information retrieval completed."
EOF

# 生成随机文件名
random_filename=$(cat /dev/urandom | tr -dc 'a-zA-Z0-9' | fold -w 12 | head -n 1)
output_file="${random_filename}.ps1"

# 将PowerShell脚本内容从临时文件复制到目标文件
cp /tmp/user_info_template.ps1 "$output_file"

echo "PowerShell script with user information has been saved to: $output_file"