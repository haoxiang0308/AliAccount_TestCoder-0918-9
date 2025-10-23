-- Ada package body for mathematical operations
package body Math_Operations is

   -- Function to calculate the sum of two numbers
   function Add(A, B : Float) return Float is
   begin
      return A + B;
   end Add;

   -- Function to calculate the difference of two numbers
   function Subtract(A, B : Float) return Float is
   begin
      return A - B;
   end Subtract;

   -- Function to calculate the product of two numbers
   function Multiply(A, B : Float) return Float is
   begin
      return A * B;
   end Multiply;

   -- Function to calculate the division of two numbers
   function Divide(A, B : Float) return Float is
   begin
      if B = 0.0 then
         raise Constraint_Error with "Division by zero";
      end if;
      return A / B;
   end Divide;

   -- Function to calculate the power of a number
   function Power(Base, Exponent : Float) return Float is
   begin
      return Base ** Exponent;
   end Power;

   -- Function to calculate the square root of a number
   function Square_Root(Value : Float) return Float is
   begin
      if Value < 0.0 then
         raise Constraint_Error with "Square root of negative number";
      end if;
      return Value ** 0.5;
   end Square_Root;

   -- Function to calculate the absolute value
   function Absolute_Value(Value : Float) return Float is
   begin
      if Value < 0.0 then
         return -Value;
      else
         return Value;
      end if;
   end Absolute_Value;

end Math_Operations;