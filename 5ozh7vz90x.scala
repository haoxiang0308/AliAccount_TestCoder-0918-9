object NumberSummer {
  def sumList(numbers: List[Int]): Int = {
    numbers.foldLeft(0)(_ + _)
  }

  def main(args: Array[String]): Unit = {
    val testList = List(10, 20, 30, 40, 50)
    println(s"Sum of $testList is: ${sumList(testList)}")
  }
}