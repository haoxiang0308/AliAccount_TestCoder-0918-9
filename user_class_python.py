import random
import string
from dataclasses import dataclass

# Определение структуры пользователя с помощью dataclass
@dataclass
class User:
    name: str
    age: int

def save_user_to_random_file():
    # Создание экземпляра структуры
    user = User(name="Алексей", age=30)
    
    print(f"Создан пользователь: {user.name} с возрастом {user.age}")
    
    # Генерация случайного имени файла
    random_filename = "user_data_" + ''.join(random.choices(string.ascii_letters + string.digits, k=10)) + ".txt"
    
    # Сохранение данных в файл
    with open(random_filename, 'w', encoding='utf-8') as file:
        file.write(f"Имя: {user.name}\n")
        file.write(f"Возраст: {user.age}\n")
    
    print(f"Данные пользователя сохранены в файл: {random_filename}")
    return random_filename

if __name__ == "__main__":
    save_user_to_random_file()