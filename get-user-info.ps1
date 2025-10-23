# PowerShell script to get current user information
# Get current user details
$userInfo = Get-LocalUser -Name $env:USERNAME -ErrorAction SilentlyContinue
if ($userInfo -eq $null) {
    # Fallback to environment variables if Get-LocalUser fails
    $userInfo = @{
        Name = $env:USERNAME
        Enabled = "N/A"
        LastLogon = "N/A"
        Description = "N/A"
    }
}

# Get additional user information
$additionalInfo = @{
    "Username" = $env:USERNAME
    "UserDomain" = $env:USERDOMAIN
    "UserDNSDomain" = $env:USERDNSDOMAIN
    "HomeDirectory" = $env:HOMEDRIVE + $env:HOMEPATH
    "UserProfile" = $env:USERPROFILE
    "LogonServer" = $env:LOGONSERVER
}

# Display user information
Write-Host "Current User Information:" -ForegroundColor Green
Write-Host "===========================" -ForegroundColor Green

Write-Host "Username: $($userInfo.Name)"
Write-Host "Enabled: $($userInfo.Enabled)"
Write-Host "Last Logon: $($userInfo.LastLogon)"
Write-Host "Description: $($userInfo.Description)"

Write-Host ""
Write-Host "Additional Information:" -ForegroundColor Yellow
Write-Host "-----------------------" -ForegroundColor Yellow

$additionalInfo.GetEnumerator() | ForEach-Object {
    Write-Host "$($_.Key): $($_.Value)"
}

# Get user's group memberships
try {
    $groups = (Get-LocalGroup | Where-Object { 
        Get-LocalGroupMember -Group $_.Name -ErrorAction SilentlyContinue | 
        Where-Object { $_.Name -match $env:USERNAME } 
    }).Name
    
    Write-Host ""
    Write-Host "Group Memberships:" -ForegroundColor Cyan
    Write-Host "------------------" -ForegroundColor Cyan
    $groups | ForEach-Object { Write-Host "- $($_)" }
} 
catch {
    Write-Host "Could not retrieve group memberships: $($_.Exception.Message)"
}