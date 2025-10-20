# PowerShell скрипт для получения списка процессов и сохранения в файл со случайным именем
# Этот скрипт будет работать в Windows с PowerShell

# Получаем список процессов
$processes = Get-Process

# Генерируем случайное имя файла
$randomFileName = "processes_" + (Get-Random -Maximum 10000) + ".csv"

# Сохраняем список процессов в файл
$processes | Export-Csv -Path $randomFileName -NoTypeInformation

Write-Output "Список процессов сохранен в файл: $randomFileName"

# Примечание: В Linux-средах, где недоступен PowerShell, 
# можно использовать эквивалентный Bash-скрипт (get_processes.sh),
# который выполняет аналогичную задачу с помощью команды ps aux