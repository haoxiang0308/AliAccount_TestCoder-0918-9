#!/bin/bash

# Имитируем получение списка процессов (аналог Get-Process в PowerShell)
processes=$(ps aux --sort=pid)

# Генерируем случайное имя файла (аналог [Get-Random] в PowerShell)
randomFileName="processes_$(shuf -i 1000-9999 -n 1).txt"

# Сохраняем список процессов в файл
echo "$processes" > "$randomFileName"

echo "Список процессов сохранен в файл: $randomFileName"

# Показываем, что файл был создан
ls -la "$randomFileName"