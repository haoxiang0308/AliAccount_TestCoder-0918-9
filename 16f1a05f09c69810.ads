-- Ada package for mathematical operations
package Math_Operations is

   -- Function to calculate the sum of two numbers
   function Add(A, B : Float) return Float;

   -- Function to calculate the difference of two numbers
   function Subtract(A, B : Float) return Float;

   -- Function to calculate the product of two numbers
   function Multiply(A, B : Float) return Float;

   -- Function to calculate the division of two numbers
   function Divide(A, B : Float) return Float;

   -- Function to calculate the power of a number
   function Power(Base, Exponent : Float) return Float;

   -- Function to calculate the square root of a number
   function Square_Root(Value : Float) return Float;

   -- Function to calculate the absolute value
   function Absolute_Value(Value : Float) return Float;

end Math_Operations;