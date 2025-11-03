object PatternMatchingExample extends App {
  def matchExample(x: Any): String = x match {
    case 1 => "Uno"
    case "dos" => "Dos como cadena"
    case 2 => "Dos como número"
    case s: String => s"Es una cadena: $s"
    case i: Int if i > 10 => s"Es un número entero mayor que 10: $i"
    case i: Int => s"Es un número entero: $i"
    case _ => "No coincide con ningún patrón"
  }

  // Ejemplos de uso
  println(matchExample(1))           // Uno
  println(matchExample("dos"))       // Dos como cadena
  println(matchExample(2))           // Dos como número
  println(matchExample("hola"))      // Es una cadena: hola
  println(matchExample(15))          // Es un número entero mayor que 10: 15
  println(matchExample(7))           // Es un número entero: 7
  println(matchExample(true))        // No coincide con ningún patrón
}