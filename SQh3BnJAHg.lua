-- Функция для вычисления площади круга
function area_of_circle(radius)
    if radius < 0 then
        error("Радиус не может быть отрицательным")
    end
    return math.pi * radius * radius
end

-- Пример использования
print("Площадь круга с радиусом 5: " .. area_of_circle(5))