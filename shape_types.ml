(* Definición de un tipo algebraico en OCaml para representar formas *)
type shape = 
  | Circle of float  (* círculo con radio *)
  | Rectangle of float * float  (* rectángulo con ancho y alto *)
  | Triangle of float * float * float  (* triángulo con tres lados *)
  | Square of float  (* cuadrado con lado *)
  | Pentagon of float  (* pentágono regular con lado *)
  | Hexagon of float  (* hexágono regular con lado *)

(* Ejemplos de uso *)
let my_circle = Circle 5.0
let my_rectangle = Rectangle (4.0, 6.0)
let my_square = Square 3.0
let my_triangle = Triangle (3.0, 4.0, 5.0)

(* Función para calcular el área de una forma *)
let area = function
  | Circle r -> 3.14159 *. r *. r
  | Rectangle (w, h) -> w *. h
  | Square s -> s *. s
  | Triangle (a, b, c) -> 
      let s = (a +. b +. c) /. 2.0 in
      sqrt (s *. (s -. a) *. (s -. b) *. (s -. c))
  | Pentagon side -> 1.72048 *. side *. side  (* Área de pentágono regular *)
  | Hexagon side -> (3.0 *. sqrt 3.0 /. 2.0) *. side *. side  (* Área de hexágono regular *)