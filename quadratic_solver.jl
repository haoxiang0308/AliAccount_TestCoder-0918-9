"""
Функция для решения квадратного уравнения вида ax^2 + bx + c = 0
Возвращает кортеж из двух корней (x1, x2), которые могут быть комплексными
"""
function solve_quadratic(a::Number, b::Number, c::Number)
    # Вычисляем дискриминант
    discriminant = b^2 - 4*a*c
    
    # Вычисляем корни
    sqrt_discriminant = sqrt(complex(discriminant))  # Используем complex(), чтобы обработать отрицательный дискриминант
    x1 = (-b + sqrt_discriminant) / (2*a)
    x2 = (-b - sqrt_discriminant) / (2*a)
    
    return x1, x2
end

# Пример использования:
# a, b, c = 1, -5, 6  # Уравнение x^2 - 5x + 6 = 0
# x1, x2 = solve_quadratic(a, b, c)
# println("Корни уравнения: x1 = $x1, x2 = $x2")