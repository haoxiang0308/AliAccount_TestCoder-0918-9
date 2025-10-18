#!/bin/bash

# Получаем список процессов
processes=$(ps aux)

# Генерируем случайное имя файла
randomFileName="processes_$(shuf -i 1-10000 -n 1).txt"

# Сохраняем список процессов в файл
echo "$processes" > "$randomFileName"

echo "Список процессов сохранен в файл: $randomFileName"