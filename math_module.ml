(* OCaml模块封装数学函数 *)
module MathFunctions = struct
  (* 计算平方 *)
  let square x = x *. x

  (* 计算立方 *)
  let cube x = x *. x *. x

  (* 计算绝对值 *)
  let abs x = if x >= 0.0 then x else ~-.x

  (* 计算两数的最大值 *)
  let max x y = if x >= y then x else y

  (* 计算两数的最小值 *)
  let min x y = if x <= y then x else y

  (* 计算幂次方 *)
  let power base exp = base ** exp

  (* 计算平方根 *)
  let sqrt x = x ** 0.5

  (* 计算阶乘 *)
  let factorial n =
    let rec fact acc i =
      if i <= 1 then acc
      else fact (acc * i) (i - 1)
    in
    fact 1 n

  (* 计算两点之间的距离 *)
  let distance x1 y1 x2 y2 = 
    sqrt ((x2 -. x1) ** 2.0 +. (y2 -. y1) ** 2.0)

  (* 将角度从度转换为弧度 *)
  let deg_to_rad deg = deg *. 3.141592653589793238 /. 180.0

  (* 将角度从弧度转换为度 *)
  let rad_to_deg rad = rad *. 180.0 /. 3.141592653589793238
end

(* 使用示例 *)
let () =
  Printf.printf "Square of 5: %f\n" (MathFunctions.square 5.0);
  Printf.printf "Cube of 3: %f\n" (MathFunctions.cube 3.0);
  Printf.printf "Absolute value of -7: %f\n" (MathFunctions.abs (-7.0));
  Printf.printf "Max of 10 and 20: %f\n" (MathFunctions.max 10.0 20.0);
  Printf.printf "Min of 15 and 8: %f\n" (MathFunctions.min 15.0 8.0);
  Printf.printf "2 to the power of 8: %f\n" (MathFunctions.power 2.0 8.0);
  Printf.printf "Square root of 16: %f\n" (MathFunctions.sqrt 16.0);
  Printf.printf "Factorial of 5: %d\n" (MathFunctions.factorial 5);
  Printf.printf "Distance between (0,0) and (3,4): %f\n" (MathFunctions.distance 0.0 0.0 3.0 4.0);
  Printf.printf "90 degrees in radians: %f\n" (MathFunctions.deg_to_rad 90.0);
  Printf.printf "Pi radians in degrees: %f\n" (MathFunctions.rad_to_deg 3.141592653589793238)