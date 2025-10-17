# Генерируем случайное имя файла
$randomFileName = "processes_" + (Get-Random -Maximum 99999) + ".txt"

# Получаем список процессов и сохраняем в файл
Get-Process | Out-File -FilePath $randomFileName

Write-Output "Список процессов сохранен в файл: $randomFileName"