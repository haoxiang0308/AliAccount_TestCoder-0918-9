module Math = struct
  (* Basic arithmetic operations *)
  let add x y = x + y
  let subtract x y = x - y
  let multiply x y = x * y
  let divide x y = 
    if y = 0 then failwith "Division by zero"
    else x / y

  (* Power and exponential functions *)
  let power base exp =
    let rec aux acc n =
      if n = 0 then acc
      else aux (acc * base) (n - 1)
    in aux 1 exp

  let square x = x * x
  let cube x = x * x * x

  (* Square root using Newton's method *)
  let sqrt x =
    if x < 0 then failwith "Square root of negative number"
    else if x = 0 then 0
    else
      let rec aux guess =
        let new_guess = (guess +. x /. guess) /. 2.0 in
        if abs_float (new_guess -. guess) < 0.000001 then new_guess
        else aux new_guess
      in aux (float_of_int x)

  (* Trigonometric functions *)
  let pi = 3.14159265358979323846
  let deg_to_rad deg = deg *. pi /. 180.0
  let rad_to_deg rad = rad *. 180.0 /. pi

  let sin_deg deg = sin (deg_to_rad deg)
  let cos_deg deg = cos (deg_to_rad deg)
  let tan_deg deg = tan (deg_to_rad deg)

  (* Absolute value *)
  let abs x = if x < 0 then -x else x

  (* Maximum and minimum *)
  let max x y = if x > y then x else y
  let min x y = if x < y then x else y

  (* Factorial *)
  let factorial n =
    if n < 0 then failwith "Factorial of negative number"
    else
      let rec aux acc i =
        if i <= 1 then acc
        else aux (acc * i) (i - 1)
      in aux 1 n

  (* Greatest Common Divisor *)
  let gcd a b =
    let rec aux a b =
      if b = 0 then a
      else aux b (a mod b)
    in abs (aux (abs a) (abs b))

  (* Least Common Multiple *)
  let lcm a b =
    if a = 0 || b = 0 then 0
    else (abs a) * (abs b) / (gcd a b)
end