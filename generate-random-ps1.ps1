# PowerShell script to generate a random-named .ps1 file with current user information

# Function to generate a random filename
function Generate-RandomFileName {
    $chars = "abcdefghijklmnopqrstuvwxyz0123456789"
    $randomName = -join ((1..12) | ForEach-Object { $chars[(Get-Random -Maximum $chars.Length)] })
    return "${randomName}.ps1"
}

# Get current user information
function Get-UserInfo {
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

    # Get user's group memberships
    try {
        $groups = (Get-LocalGroup | Where-Object { 
            Get-LocalGroupMember -Group $_.Name -ErrorAction SilentlyContinue | 
            Where-Object { $_.Name -match $env:USERNAME } 
        }).Name
    } 
    catch {
        $groups = @()
    }

    return @{
        UserInfo = $userInfo
        AdditionalInfo = $additionalInfo
        Groups = $groups
    }
}

# Generate random filename
$randomFileName = Generate-RandomFileName
Write-Host "Generating user info script with random name: $randomFileName"

# Get user information
$userData = Get-UserInfo

# Create the content for the new .ps1 file
$content = @"
# Generated PowerShell script with current user information
# Generated on: $(Get-Date)

Write-Host "Current User Information:" -ForegroundColor Green
Write-Host "===========================" -ForegroundColor Green

Write-Host "Username: $($userData.UserInfo.Name)"
Write-Host "Enabled: $($userData.UserInfo.Enabled)"
Write-Host "Last Logon: $($userData.UserInfo.LastLogon)"
Write-Host "Description: $($userData.UserInfo.Description)"

Write-Host ""
Write-Host "Additional Information:" -ForegroundColor Yellow
Write-Host "-----------------------" -ForegroundColor Yellow

@($(($userData.AdditionalInfo.GetEnumerator() | ForEach-Object { "@{Key='$($_.Key)'; Value='$($_.Value)'}" }) -join ",`n  "))

$($userData.AdditionalInfo.GetEnumerator() | ForEach-Object { "Write-Host '$($_.Key): $($_.Value)'" })

Write-Host ""
Write-Host "Group Memberships:" -ForegroundColor Cyan
Write-Host "------------------" -ForegroundColor Cyan
"@ + 
($userData.Groups | ForEach-Object { "Write-Host '- $($_)'" } | Out-String)

# Add group membership display to content
if ($userData.Groups) {
    $content += "`n" + ($userData.Groups | ForEach-Object { "Write-Host '- $($_)'" } | Out-String)
} else {
    $content += "`nWrite-Host 'No group memberships found or unable to retrieve'"
}

# Write the content to the randomly named file
$content | Out-File -FilePath $randomFileName -Encoding UTF8

Write-Host "Successfully created $randomFileName with current user information!" -ForegroundColor Green
Write-Host "File location: $(Resolve-Path $randomFileName)" -ForegroundColor Cyan