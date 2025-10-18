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
