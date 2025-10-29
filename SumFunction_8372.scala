object SumFunction {
  def sumList(numbers: List[Int]): Int = {
    numbers.sum
  }

  // Alternative implementation using fold
  def sumListFold(numbers: List[Int]): Int = {
    numbers.foldLeft(0)(_ + _)
  }

  def main(args: Array[String]): Unit = {
    val testList = List(1, 2, 3, 4, 5)
    println(s"Sum of $testList is: ${sumList(testList)}")
    
    val emptyList = List()
    println(s"Sum of $emptyList is: ${sumList(emptyList)}")
    
    val negativeList = List(-1, -2, -3)
    println(s"Sum of $negativeList is: ${sumList(negativeList)}")
  }
}