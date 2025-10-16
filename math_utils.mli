(* 数学函数模块接口 *)

(** 模块定义 *)
module MathUtils : sig
  (** 计算平方 *)
  val square : float -> float

  (** 计算立方 *)
  val cube : float -> float

  (** 计算绝对值 *)
  val abs : float -> float

  (** 计算两数的最大值 *)
  val max : float -> float -> float

  (** 计算两数的最小值 *)
  val min : float -> float -> float

  (** 计算幂运算 *)
  val pow : float -> float -> float

  (** 计算平方根 *)
  val sqrt : float -> float

  (** 计算阶乘 *)
  val factorial : int -> int

  (** 计算两点间距离 *)
  val distance : float -> float -> float -> float -> float

  (** 将角度从度转换为弧度 *)
  val deg_to_rad : float -> float

  (** 将角度从弧度转换为度 *)
  val rad_to_deg : float -> float
end

(** 便捷函数定义 *)

(** 计算平方 *)
val square : float -> float

(** 计算立方 *)
val cube : float -> float

(** 计算绝对值 *)
val abs : float -> float

(** 计算两数的最大值 *)
val max : float -> float -> float

(** 计算两数的最小值 *)
val min : float -> float -> float

(** 计算幂运算 *)
val pow : float -> float -> float

(** 计算平方根 *)
val sqrt : float -> float

(** 计算阶乘 *)
val factorial : int -> int

(** 计算两点间距离 *)
val distance : float -> float -> float -> float -> float

(** 将角度从度转换为弧度 *)
val deg_to_rad : float -> float

(** 将角度从弧度转换为度 *)
val rad_to_deg : float -> float