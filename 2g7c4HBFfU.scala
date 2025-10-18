object SumList {
  // Function to sum a list of numbers
  def sumList(numbers: List[Int]): Int = {
    numbers.sum
  }

  // Alternative implementation using fold
  def sumListFold(numbers: List[Int]): Int = {
    numbers.foldLeft(0)(_ + _)
  }

  // Generic version that works with any numeric type
  def sumListGeneric[T](numbers: List[T])(implicit numeric: Numeric[T]): T = {
    numbers.foldLeft(numeric.zero)(numeric.plus)
  }

  // Example usage
  def main(args: Array[String]): Unit = {
    val numbers = List(1, 2, 3, 4, 5)
    println(s"Sum of $numbers is: ${sumList(numbers)}")
    
    val emptyList = List[Int]()
    println(s"Sum of empty list is: ${sumList(emptyList)}")
    
    val negativeNumbers = List(-1, -2, 3, 4)
    println(s"Sum of $negativeNumbers is: ${sumList(negativeNumbers)}")
  }
}
