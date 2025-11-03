object PatternMatchingExample extends App {
  def matchExample(value: Any): String = value match {
    case x: Int if x > 0 => s"Positive integer: $x"
    case 0 => "Zero"
    case x: Int => s"Negative integer: $x"
    case x: String if x.nonEmpty => s"Non-empty string: $x"
    case "" => "Empty string"
    case _: List[_] => "A list"
    case _ => "Unknown type or value"
  }

  // Test cases
  println(matchExample(42))          // Positive integer: 42
  println(matchExample(-5))          // Negative integer: -5
  println(matchExample(0))           // Zero
  println(matchExample("Hello"))     // Non-empty string: Hello
  println(matchExample(""))          // Empty string
  println(matchExample(List(1,2,3))) // A list
  println(matchExample(3.14))        // Unknown type or value
}