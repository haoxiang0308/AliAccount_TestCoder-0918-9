object PatternMatchingExample {
  def matchExample(value: Any): String = value match {
    case x: Int if x > 0 => s"Positive integer: $x"
    case x: Int if x < 0 => s"Negative integer: $x"
    case 0 => "Zero"
    case x: String if x.nonEmpty => s"Non-empty string: $x"
    case "" => "Empty string"
    case x: List[_] if x.nonEmpty => s"Non-empty list with ${x.length} elements"
    case List() => "Empty list"
    case (a, b) => s"Tuple with elements $a and $b"
    case Some(x) => s"Some value: $x"
    case None => "No value (None)"
    case _ => "Unknown value"
  }

  def main(args: Array[String]): Unit = {
    println(matchExample(42))
    println(matchExample(-5))
    println(matchExample(0))
    println(matchExample("Hello"))
    println(matchExample(""))
    println(matchExample(List(1, 2, 3)))
    println(matchExample(List()))
    println(matchExample((10, 20)))
    println(matchExample(Some("test")))
    println(matchExample(None))
    println(matchExample(3.14))
  }
}