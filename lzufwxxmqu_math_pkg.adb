-- Ada package for mathematical operations
package Math_Operations is
   -- Function to add two numbers
   function Add(A, B : in Float) return Float;
   
   -- Function to subtract two numbers
   function Subtract(A, B : in Float) return Float;
   
   -- Function to multiply two numbers
   function Multiply(A, B : in Float) return Float;
   
   -- Function to divide two numbers
   function Divide(A, B : in Float) return Float;
   
   -- Function to calculate power of a number
   function Power(Base, Exponent : in Float) return Float;
   
   -- Function to calculate square root
   function Square_Root(Value : in Float) return Float;
   
   -- Function to find maximum of two numbers
   function Max(A, B : in Float) return Float;
   
   -- Function to find minimum of two numbers
   function Min(A, B : in Float) return Float;
end Math_Operations;

-- Package body
package body Math_Operations is
   function Add(A, B : in Float) return Float is
   begin
      return A + B;
   end Add;
   
   function Subtract(A, B : in Float) return Float is
   begin
      return A - B;
   end Subtract;
   
   function Multiply(A, B : in Float) return Float is
   begin
      return A * B;
   end Multiply;
   
   function Divide(A, B : in Float) return Float is
   begin
      if B = 0.0 then
         raise Constraint_Error with "Division by zero";
      end if;
      return A / B;
   end Divide;
   
   function Power(Base, Exponent : in Float) return Float is
      Result : Float := 1.0;
      I : Integer;
   begin
      if Exponent = 0.0 then
         return 1.0;
      end if;
      
      if Exponent = Float(Integer(Exponent)) then  -- Integer exponent
         I := Integer(Exponent);
         if I > 0 then
            for Count in 1..I loop
               Result := Result * Base;
            end loop;
         elsif I < 0 then
            Result := Power(Base, Float(-I));
            Result := 1.0 / Result;
         end if;
      else  -- Non-integer exponent, use logarithms
         -- This is a simplified approach; in practice, you'd use the math library
         Result := Base ** Exponent;
      end if;
      
      return Result;
   end Power;
   
   function Square_Root(Value : in Float) return Float is
      X : Float := Value;
      Y : Float := 1.0;
      Precision : constant Float := 0.00001;
   begin
      if Value < 0.0 then
         raise Constraint_Error with "Square root of negative number";
      end if;
      
      while (X - Y) > Precision loop
         X := (X + Y) / 2.0;
         Y := Value / X;
      end loop;
      
      return X;
   end Square_Root;
   
   function Max(A, B : in Float) return Float is
   begin
      if A > B then
         return A;
      else
         return B;
      end if;
   end Max;
   
   function Min(A, B : in Float) return Float is
   begin
      if A < B then
         return A;
      else
         return B;
      end if;
   end Min;
end Math_Operations;