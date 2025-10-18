package body Dtsyzfcj_Package is
   function Add(A, B : Integer) return Integer is
   begin
      return A + B;
   end Add;
   
   function Factorial(N : Integer) return Integer is
      Result : Integer := 1;
   begin
      if N <= 1 then
         return 1;
      end if;
      
      for I in 2..N loop
         Result := Result * I;
      end loop;
      
      return Result;
   end Factorial;
   
   function Is_Prime(N : Integer) return Boolean is
   begin
      if N <= 1 then
         return False;
      end if;
      
      if N = 2 then
         return True;
      end if;
      
      if N mod 2 = 0 then
         return False;
      end if;
      
      for I in 3..Integer(Float(N)**0.5) loop
         if N mod I = 0 then
            return False;
         end if;
      end loop;
      
      return True;
   end Is_Prime;
   
   function GCD(A, B : Integer) return Integer is
      Temp_A, Temp_B, Remainder : Integer;
   begin
      Temp_A := abs A;
      Temp_B := abs B;
      
      while Temp_B /= 0 loop
         Remainder := Temp_A mod Temp_B;
         Temp_A := Temp_B;
         Temp_B := Remainder;
      end loop;
      
      return Temp_A;
   end GCD;
   
   function LCM(A, B : Integer) return Integer is
   begin
      if A = 0 or B = 0 then
         return 0;
      end if;
      
      return abs (A * B) / GCD(A, B);
   end LCM;
end Dtsyzfcj_Package;