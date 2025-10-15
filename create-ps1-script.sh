#!/bin/bash

# 创建PowerShell脚本内容 - 获取当前用户信息
cat > /tmp/user_info_template.ps1 << 'EOF'
# 获取当前用户信息
Write-Host "正在获取当前用户信息..."

# 在PowerShell中获取用户信息
$userInfo = @{
    UserName = $env:USERNAME
    UserDomain = $env:USERDOMAIN
    ComputerName = $env:COMPUTERNAME
    HomeDirectory = $env:USERPROFILE
}

# 显示用户信息
Write-Host "当前用户信息："
Write-Host "用户名: $($userInfo.UserName)"
Write-Host "用户域: $($userInfo.UserDomain)"
Write-Host "计算机名: $($userInfo.ComputerName)"
Write-Host "主目录: $($userInfo.HomeDirectory)"

# 返回用户信息
$userInfo
EOF

# 生成随机文件名 (使用时间戳和随机数)
random_filename="UserInfo_$(date +%s)_$((RANDOM % 99999)).ps1"

# 将模板复制到随机命名的文件
cp /tmp/user_info_template.ps1 "$random_filename"

echo "PowerShell脚本已创建: $random_filename"
echo "脚本内容："
cat "$random_filename"