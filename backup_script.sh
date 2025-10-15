#!/bin/bash

# Проверяем, передан ли аргумент
if [ $# -ne 1 ]; then
    echo "Использование: $0 <имя_файла>"
    exit 1
fi

# Сохраняем имя исходного файла
original_file="$1"

# Проверяем, существует ли файл
if [ ! -f "$original_file" ]; then
    echo "Ошибка: файл $original_file не существует"
    exit 1
fi

# Генерируем случайное имя для резервной копии
backup_name=$(mktemp --suffix=_$(basename "$original_file"))

# Создаем резервную копию
cp "$original_file" "$backup_name"

echo "Резервная копия создана: $backup_name"