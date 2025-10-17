#!/bin/bash

# Генерируем случайное имя файла
randomFileName="processes_$(shuf -i 1-99999 -n 1).txt"

# Сохраняем заголовки, аналогичные PowerShell Get-Process
{
    echo "Handles  NPM(K)    PM(K)      WS(K) VM(M)   CPU(s)     Id ProcessName"
    echo "-------  ------    -----      ----- -----   ------     -- -----------"
    # Получаем список процессов с помощью ps
    ps -eo pid,comm --no-headers | while read -r pid cmd; do
        # Выводим данные в формате, похожем на PowerShell
        echo "   -       -        -          -     -        -     $pid $cmd"
    done
} > "$randomFileName"

echo "Список процессов сохранен в файл: $randomFileName"