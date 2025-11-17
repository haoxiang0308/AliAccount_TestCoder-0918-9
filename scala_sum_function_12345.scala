object NumberSummer {
  // Function to sum a list of numbers
  def sumList(numbers: List[Int]): Int = {
    numbers.sum
  }

  // Alternative implementation using fold
  def sumListWithFold(numbers: List[Int]): Int = {
    numbers.foldLeft(0)(_ + _)
  }

  // Generic version that works with any numeric type
  def sumListGeneric[T](numbers: List[T])(implicit numeric: Numeric[T]): T = {
    numbers.foldLeft(numeric.zero)(numeric.plus)
  }

  def main(args: Array[String]): Unit = {
    val testList = List(1, 2, 3, 4, 5)
    println(s"Sum of $testList is: ${sumList(testList)}")
    
    val testList2 = List(10, 20, 30)
    println(s"Sum of $testList2 is: ${sumListWithFold(testList2)}")
    
    val testList3 = List(1.5, 2.5, 3.0)
    println(s"Sum of $testList3 is: ${sumListGeneric(testList3)}")
  }
}