# PowerShell script to get processes and save to a file with random name
$processes = Get-Process
$randomFileName = "processes_" + (Get-Random -Maximum 10000) + ".txt"
$processes | Out-File -FilePath $randomFileName
Write-Host "Processes saved to $randomFileName"

