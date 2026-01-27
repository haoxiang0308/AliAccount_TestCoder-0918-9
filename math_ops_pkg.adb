-- Реализация пакета математических операций

package body Math_Operations is

   function Add (A, B : Float) return Float is
   begin
      return A + B;
   end Add;

   function Subtract (A, B : Float) return Float is
   begin
      return A - B;
   end Subtract;

   function Multiply (A, B : Float) return Float is
   begin
      return A * B;
   end Multiply;

   function Divide (A, B : Float) return Float is
   begin
      if B = 0.0 then
         raise Constraint_Error with "Division by zero";
      end if;
      return A / B;
   end Divide;

   function Power (Base, Exponent : Float) return Float is
      Result : Float := 1.0;
      Exp    : Integer := Integer(Exponent);
   begin
      if Exponent >= 0.0 then
         for I in 1 .. Exp loop
            Result := Result * Base;
         end loop;
         return Result;
      else
         for I in 1 .. -Exp loop
            Result := Result / Base;
         end loop;
         return Result;
      end if;
   end Power;

   function Sqrt (X : Float) return Float is
      -- Используем стандартную функцию Ada.Numerics.Elementary_Functions.Sqrt
      -- или приближённый метод Ньютона
      Epsilon : constant Float := 0.00001;
      Guess   : Float := X / 2.0;
      New_Guess : Float;
   begin
      if X < 0.0 then
         raise Constraint_Error with "Negative input for square root";
      elsif X = 0.0 then
         return 0.0;
      end if;

      loop
         New_Guess := (Guess + X / Guess) / 2.0;
         if abs (New_Guess - Guess) < Epsilon then
            return New_Guess;
         end if;
         Guess := New_Guess;
      end loop;
   end Sqrt;

   function Factorial (N : Integer) return Float is
   begin
      if N < 0 then
         raise Constraint_Error with "Factorial of negative number";
      elsif N = 0 or N = 1 then
         return 1.0;
      else
         Result : Float := 1.0;
      begin
         for I in 2 .. N loop
            Result := Result * Float(I);
         end loop;
         return Result;
      end;
   end Factorial;

end Math_Operations;