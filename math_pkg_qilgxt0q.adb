package body Math_Pkg_qilgxt0q is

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
      Exp    : Integer := Integer(Exponent);
   begin
      -- Simple implementation for integer exponents
      if Exponent = Float(Exp) then
         for I in 1 .. abs(Exp) loop
            Result := Result * Base;
         end loop;
         
         if Exp < 0 then
            Result := 1.0 / Result;
         end if;
      else
         -- For non-integer exponents, we would need more complex implementation
         -- This is a simplified version that raises an exception for now
         raise Program_Error with "Non-integer exponents not implemented";
      end if;
      
      return Result;
   end Power;
   
   function Square_Root(Value : in Float) return Float is
      X      : Float := Value;
      Tolerance : constant Float := 0.00001;
      Diff   : Float;
   begin
      if Value < 0.0 then
         raise Constraint_Error with "Square root of negative number";
      elsif Value = 0.0 then
         return 0.0;
      else
         loop
            Diff := (X - Value / X) / 2.0;
            X := X - Diff;
            exit when abs(Diff) < Tolerance;
         end loop;
      end if;
      return X;
   end Square_Root;
   
   function Absolute_Value(Value : in Float) return Float is
   begin
      if Value < 0.0 then
         return -Value;
      else
         return Value;
      end if;
   end Absolute_Value;

end Math_Pkg_qilgxt0q;