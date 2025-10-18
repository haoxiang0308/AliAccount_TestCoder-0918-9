"""
Функция для решения квадратного уравнения вида ax^2 + bx + c = 0
Возвращает корни уравнения в виде кортежа (x1, x2)
"""
function solve_quadratic(a::Float64, b::Float64, c::Float64)
    # Вычисляем дискриминант
    discriminant = b^2 - 4*a*c
    
    if discriminant > 0
        # Два различных действительных корня
        x1 = (-b + sqrt(discriminant)) / (2*a)
        x2 = (-b - sqrt(discriminant)) / (2*a)
        return (x1, x2)
    elseif discriminant == 0
        # Один действительный корень (кратный)
        x = -b / (2*a)
        return (x, x)
    else
        # Комплексные корни
        real_part = -b / (2*a)
        imag_part = sqrt(-discriminant) / (2*a)
        x1 = complex(real_part, imag_part)
        x2 = complex(real_part, -imag_part)
        return (x1, x2)
    end
end

# Примеры использования:
println("Примеры решения квадратных уравнений:")
println("Корни уравнения x^2 - 5x + 6 = 0: ", solve_quadratic(1.0, -5.0, 6.0))
println("Корни уравнения x^2 - 2x + 1 = 0: ", solve_quadratic(1.0, -2.0, 1.0))
println("Корни уравнения x^2 + 1 = 0: ", solve_quadratic(1.0, 0.0, 1.0))