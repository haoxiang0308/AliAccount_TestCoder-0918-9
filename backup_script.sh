#!/bin/bash

# Функция для создания резервной копии файла с случайным именем
create_backup() {
    local source_file="$1"
    
    # Проверяем, существует ли файл
    if [[ ! -f "$source_file" ]]; then
        echo "Ошибка: файл $source_file не существует."
        exit 1
    fi
    
    # Генерируем случайное имя для резервной копии
    local random_name=$(mktemp --suffix=.bak)
    
    # Копируем файл с новым именем
    cp "$source_file" "$random_name"
    
    echo "Резервная копия создана: $random_name"
}

# Проверяем, передан ли аргумент
if [[ $# -ne 1 ]]; then
    echo "Использование: $0 <путь_к_файлу_для_резервного_копирования>"
    exit 1
fi

# Вызываем функцию с аргументом
create_backup "$1"