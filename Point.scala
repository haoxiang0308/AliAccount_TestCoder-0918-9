// 定义一个Scala样例类表示坐标点
case class Point(x: Double, y: Double) {
  override def toString: String = s"Point($x, $y)"
}

object PointApp extends App {
  // 创建一个示例坐标点
  val point = Point(3.5, 4.2)
  println(s"创建的坐标点: $point")
  
  // 将坐标点信息保存到随机命名的文件中
  import java.io.PrintWriter
  import java.io.File
  import scala.util.Random
  
  val fileName = s"point_data_${Random.nextInt(10000)}.txt"
  val file = new File(fileName)
  
  val writer = new PrintWriter(file)
  writer.write(point.toString)
  writer.close()
  
  println(s"坐标点信息已保存到文件: $fileName")
}