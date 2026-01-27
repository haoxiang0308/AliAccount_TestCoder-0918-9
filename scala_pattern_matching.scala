object PatternMatchingExample {
  
  // Función que usa pattern matching para evaluar una expresión matemática simple
  def evaluate(expression: Any): String = expression match {
    case x: Int => s"Es un entero: $x"
    case x: Double => s"Es un decimal: $x"
    case "suma" => "Operación de suma detectada"
    case "resta" => "Operación de resta detectada"
    case List(a, b) => s"Lista con dos elementos: $a y $b"
    case Array(_, _) => "Array con exactamente dos elementos"
    case _ => "Tipo no reconocido o estructura compleja"
  }
  
  // Función que procesa diferentes tipos de datos usando guardas (guards)
  def processValue(value: Any): String = value match {
    case n: Int if n > 0 => s"Número positivo: $n"
    case n: Int if n < 0 => s"Número negativo: $n"
    case n: Int if n == 0 => "Cero"
    case s: String if s.isEmpty => "String vacío"
    case s: String if s.length > 10 => s"String largo (${s.length} caracteres)"
    case s: String => s"String corto: $s"
    case list: List[_] if list.isEmpty => "Lista vacía"
    case list: List[_] => s"Lista con ${list.length} elementos"
    case _ => "Valor desconocido"
  }
  
  // Función principal para demostrar el pattern matching
  def main(args: Array[String]): Unit = {
    println("=== Ejemplos de Pattern Matching en Scala ===\n")
    
    // Ejemplo 1: evaluate
    println("Función evaluate:")
    println(evaluate(42))
    println(evaluate(3.14))
    println(evaluate("suma"))
    println(evaluate(List(1, 2)))
    println(evaluate(Array(1, 2)))
    println()
    
    // Ejemplo 2: processValue
    println("Función processValue:")
    println(processValue(15))
    println(processValue(-5))
    println(processValue(0))
    println(processValue(""))
    println(processValue("Hola Mundo"))
    println(processValue("Scala"))
    println(processValue(List()))
    println(processValue(List(1, 2, 3)))
  }
}