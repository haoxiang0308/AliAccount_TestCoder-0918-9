(* 数学函数模块 *)
module MathUtils = struct
  (* 计算平方 *)
  let square x = x *. x

  (* 计算立方 *)
  let cube x = x *. x *. x

  (* 计算绝对值 *)
  let abs x = if x >= 0.0 then x else ~-.x

  (* 计算两数的最大值 *)
  let max x y = if x > y then x else y

  (* 计算两数的最小值 *)
  let min x y = if x < y then x else y

  (* 计算幂运算 *)
  let pow base exponent = base ** exponent

  (* 计算平方根 *)
  let sqrt x = x ** 0.5

  (* 计算阶乘 *)
  let factorial n =
    let rec fact acc i =
      if i <= 1 then acc
      else fact (acc * i) (i - 1)
    in
    if n < 0 then 1
    else fact 1 n

  (* 计算两点间距离 *)
  let distance x1 y1 x2 y2 = 
    sqrt ((x2 -. x1) ** 2.0 +. (y2 -. y1) ** 2.0)

  (* 将角度从度转换为弧度 *)
  let deg_to_rad deg = deg *. 3.14159265358979323846 /. 180.0

  (* 将角度从弧度转换为度 *)
  let rad_to_deg rad = rad *. 180.0 /. 3.14159265358979323846
end

(* 一些便捷函数，可以直接使用 *)
let square x = MathUtils.square x
let cube x = MathUtils.cube x
let abs x = MathUtils.abs x
let max x y = MathUtils.max x y
let min x y = MathUtils.min x y
let pow base exponent = MathUtils.pow base exponent
let sqrt x = MathUtils.sqrt x
let factorial n = MathUtils.factorial n
let distance x1 y1 x2 y2 = MathUtils.distance x1 y1 x2 y2
let deg_to_rad deg = MathUtils.deg_to_rad deg
let rad_to_deg rad = MathUtils.rad_to_deg rad