# Скрипт PowerShell для получения списка процессов и сохранения в файл со случайным именем

# Генерация случайного имени файла
$randomName = "processes_" + (Get-Random -Maximum 10000) + ".csv"

# Получение списка процессов и сохранение в CSV файл
Get-Process | Export-Csv -Path $randomName -NoTypeInformation

Write-Host "Список процессов сохранен в файл: $randomName"