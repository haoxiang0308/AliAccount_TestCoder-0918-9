import java.io.{File, PrintWriter}
import scala.util.Random

// 定义表示坐标点的样例类
case class Point(x: Double, y: Double) {
  override def toString: String = s"Point($x, $y)"
}

object PointExample extends App {
  // 创建一个Point实例
  val point = Point(3.5, 7.2)
  
  // 生成随机文件名
  val randomFileName = s"point_${Random.nextInt(10000)}.txt"
  val file = new File(randomFileName)
  
  // 将Point信息写入文件
  val writer = new PrintWriter(file)
  writer.write(point.toString)
  writer.close()
  
  println(s"Point $point has been saved to file: $randomFileName")
}