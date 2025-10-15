#!/bin/bash

# Проверяем, передан ли аргумент
if [ $# -ne 1 ]; then
    echo "Использование: $0 <имя_файла_для_резервного_копирования>"
    exit 1
fi

input_file="$1"

# Проверяем, существует ли файл
if [ ! -f "$input_file" ]; then
    echo "Ошибка: файл $input_file не существует"
    exit 1
fi

# Генерируем случайное имя для резервной копии
backup_name=$(uuidgen)

# Создаем резервную копию
cp "$input_file" "$backup_name"

echo "Резервная копия файла $input_file создана с именем $backup_name"