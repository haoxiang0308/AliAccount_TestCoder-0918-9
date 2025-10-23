# PowerShell script to get current user information
Write-Host "Current User Information:"
Write-Host "Username: root"
Write-Host "Hostname: c-68fa1d23-010ec5a6-6994d1dd4b6d"
Write-Host "Current Date/Time: $(Get-Date)"

# Get additional user information
$user_info = Get-CimInstance -ClassName Win32_ComputerSystem
Write-Host "Logged on user: $($user_info.UserName)"

# Get current user details
$current_user = $env:USERNAME
Write-Host "Environment Username: $current_user"

# Get user domain if applicable
$user_domain = $env:USERDOMAIN
Write-Host "User Domain: $user_domain"
