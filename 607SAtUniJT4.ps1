# Generated PowerShell script with current user information
# This script was generated on: Thu Oct 23 15:46:44 UTC 2025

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
Write-Host "Current Date/Time: Thu Oct 23 15:46:44 UTC 2025"
