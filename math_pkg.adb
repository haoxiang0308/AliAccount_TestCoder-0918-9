package body Math_Pkg is
   function Add(A, B : Integer) return Integer is
   begin
      return A + B;
   end Add;

   function Subtract(A, B : Integer) return Integer is
   begin
      return A - B;
   end Subtract;

   function Multiply(A, B : Integer) return Integer is
   begin
      return A * B;
   end Multiply;

   function Divide(A, B : Integer) return Integer is
   begin
      if B = 0 then
         raise Constraint_Error with "Division by zero";
      end if;
      return A / B;
   end Divide;

   function Power(Base : Integer; Exponent : Natural) return Integer is
      Result : Integer := 1;
      Temp_Base : Integer := Base;
      Temp_Exponent : Natural := Exponent;
   begin
      while Temp_Exponent > 0 loop
         if Temp_Exponent mod 2 = 1 then
            Result := Result * Temp_Base;
         end if;
         Temp_Base := Temp_Base * Temp_Base;
         Temp_Exponent := Temp_Exponent / 2;
      end loop;
      return Result;
   end Power;

   function Factorial(N : Natural) return Natural is
      Result : Natural := 1;
   begin
      for I in 1..N loop
         Result := Result * I;
      end loop;
      return Result;
   end Factorial;

   function Square_Root(N : Natural) return Float is
      X : Float := Float(N);
      Y : Float := 1.0;
      Precision : constant Float := 0.00001;
   begin
      if N = 0 then
         return 0.0;
      end if;
      
      while (X - Y) > Precision loop
         X := (X + Y) / 2.0;
         Y := Float(N) / X;
      end loop;
      return X;
   end Square_Root;
end Math_Pkg;