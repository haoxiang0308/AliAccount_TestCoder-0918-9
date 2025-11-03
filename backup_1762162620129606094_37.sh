#!/bin/bash

if [ $# -ne 1 ]; then
  echo "Использование: $0 <имя_файла>"
  exit 1
fi

original_file="$1"

if [ ! -f "$original_file" ]; then
  echo "Файл $original_file не существует или не является файлом"
  exit 1
fi

backup_file="${original_file}.bak"

cp "$original_file" "$backup_file"

echo "Резервная копия файла $original_file создана как $backup_file"