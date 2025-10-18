-- Функция для вычисления площади круга
function area_of_circle(radius)
    if radius < 0 then
        error("Радиус не может быть отрицательным")
    end
    return math.pi * radius * radius
end

-- Пример использования
-- print(area_of_circle(5))