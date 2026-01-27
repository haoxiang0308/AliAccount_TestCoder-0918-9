-- Пакет для математических операций на языке Ada

package Math_Operations is

   -- Сложение двух чисел
   function Add (A, B : Float) return Float;

   -- Вычитание двух чисел
   function Subtract (A, B : Float) return Float;

   -- Умножение двух чисел
   function Multiply (A, B : Float) return Float;

   -- Деление двух чисел (с проверкой деления на ноль)
   function Divide (A, B : Float) return Float;

   -- Возведение в степень
   function Power (Base, Exponent : Float) return Float;

   -- Квадратный корень
   function Sqrt (X : Float) return Float;

   -- Факториал
   function Factorial (N : Integer) return Float;

end Math_Operations;