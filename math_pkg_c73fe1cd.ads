package Math_Ops is
   -- Function to add two integers
   function Add(A, B : Integer) return Integer;
   
   -- Function to subtract two integers
   function Subtract(A, B : Integer) return Integer;
   
   -- Function to multiply two integers
   function Multiply(A, B : Integer) return Integer;
   
   -- Function to divide two integers (with division by zero check)
   function Divide(A, B : Integer) return Integer;
   
   -- Function to calculate power of a number
   function Power(Base, Exponent : Integer) return Integer;
   
   -- Function to calculate factorial
   function Factorial(N : Integer) return Integer;
   
   -- Function to find maximum of two numbers
   function Max(A, B : Integer) return Integer;
   
   -- Function to find minimum of two numbers
   function Min(A, B : Integer) return Integer;

end Math_Ops;