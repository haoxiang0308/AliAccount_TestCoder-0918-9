# PowerShell script to get current user information and save to a randomly named .ps1 file

# Get current user information
$currentUserInfo = @{
    "UserName" = $env:USERNAME
    "UserDomain" = $env:USERDOMAIN
    "ComputerName" = $env:COMPUTERNAME
    "UserSID" = (Get-CimInstance Win32_UserAccount -Filter "Name='$env:USERNAME'").SID
    "HomeDirectory" = $env:USERPROFILE
    "PSVersion" = $PSVersionTable.PSVersion.ToString()
}

# Convert to string representation
$userInfoString = "Current User Information:`n"
$userInfoString += "Username: $($currentUserInfo.UserName)`n"
$userInfoString += "User Domain: $($currentUserInfo.UserDomain)`n"
$userInfoString += "Computer Name: $($currentUserInfo.ComputerName)`n"
$userInfoString += "User SID: $($currentUserInfo.UserSID)`n"
$userInfoString += "Home Directory: $($currentUserInfo.HomeDirectory)`n"
$userInfoString += "PowerShell Version: $($currentUserInfo.PSVersion)`n"

# Generate a random filename
$randomFileName = "UserInfo_" + (Get-Random -Maximum 100000) + ".ps1"

# Save the information to the randomly named file
$userInfoString | Out-File -FilePath $randomFileName -Encoding UTF8

Write-Host "Current user information has been saved to: $randomFileName"
Write-Host $userInfoString