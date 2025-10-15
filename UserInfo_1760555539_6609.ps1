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
