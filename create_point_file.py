import random
import string
import json

# Определяем структуру точки
class Point:
    def __init__(self, x, y):
        self.x = x
        self.y = y

    def to_dict(self):
        return {"x": self.x, "y": self.y}

# Создаем экземпляр точки
point = Point(3.5, 7.2)

# Генерируем случайное имя файла
random_filename = "point_" + ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + ".json"

# Сохраняем информацию о точке в файл
with open(random_filename, 'w') as f:
    json.dump(point.to_dict(), f)

print(f"Точка сохранена в файл: {random_filename}")
print(f"Координаты точки: x = {point.x}, y = {point.y}")