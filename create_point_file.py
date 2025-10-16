import random
import string

# Определяем структуру точки
class Point:
    def __init__(self, x, y):
        self.x = x
        self.y = y

# Создаем экземпляр точки
point = Point(3.5, 7.2)

# Генерируем случайное имя файла
random_filename = ''.join(random.choices(string.ascii_letters + string.digits, k=15)) + '.txt'

# Сохраняем информацию о точке в файл
with open(random_filename, 'w') as file:
    file.write(f"Point coordinates:\nx = {point.x}\ny = {point.y}\n")

print(f"Point saved to file: {random_filename}")