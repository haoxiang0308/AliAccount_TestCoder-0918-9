# PowerShell脚本：获取当前用户信息并保存到随机命名的.ps1文件中

# 获取当前用户信息
$currentUserInfo = @{
    UserName = $env:USERNAME
    UserDomain = $env:USERDOMAIN
    ComputerName = $env:COMPUTERNAME
    UserSID = (Get-CimInstance Win32_UserAccount -Filter "Name='$env:USERNAME'").SID
    HomeDirectory = $env:USERPROFILE
    FullName = (Get-CimInstance Win32_UserAccount -Filter "Name='$env:USERNAME'").FullName
}

# 创建包含用户信息的脚本内容
$scriptContent = @"
# 当前用户信息
`$userInfo = @{
    UserName = '$($currentUserInfo.UserName)'
    UserDomain = '$($currentUserInfo.UserDomain)'
    ComputerName = '$($currentUserInfo.ComputerName)'
    HomeDirectory = '$($currentUserInfo.HomeDirectory)'
    FullName = '$($currentUserInfo.FullName)'
    UserSID = '$($currentUserInfo.UserSID)'
}

# 显示用户信息
Write-Host "当前用户信息："
Write-Host "用户名: `$userInfo.UserName"
Write-Host "用户域: `$userInfo.UserDomain"
Write-Host "计算机名: `$userInfo.ComputerName"
Write-Host "主目录: `$userInfo.HomeDirectory"
Write-Host "全名: `$userInfo.FullName"
Write-Host "用户SID: `$userInfo.UserSID"

# 返回用户信息
return `$userInfo
"@

# 生成随机文件名
$randomFileName = "UserInfo_" + (Get-Random -Maximum 99999) + ".ps1"

# 保存脚本内容到随机命名的文件
$scriptContent | Out-File -FilePath $randomFileName -Encoding UTF8

Write-Host "用户信息已保存到文件: $randomFileName"
Write-Host "文件路径: $(Get-Location)\$randomFileName"