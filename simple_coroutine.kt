import kotlinx.coroutines.*
import java.io.File
import java.util.*

// 简单的协程网络请求模拟
suspend fun performNetworkRequest(): String {
    println("发起网络请求...")
    delay(1000) // 模拟网络延迟
    return "网络请求结果: ${Date()}"
}

fun generateRandomFileName(): String {
    val chars = "abcdefghijklmnopqrstuvwxyz"
    return (1..10).map { chars.random() }.joinToString("") + ".kt"
}

fun main() = runBlocking {
    try {
        val result = performNetworkRequest()
        println("收到响应: $result")
        
        // 生成随机文件名
        val randomFileName = generateRandomFileName()
        val filePath = "/workspace/$randomFileName"
        
        // 创建包含结果的Kotlin文件
        val fileContent = """// 随机生成的Kotlin文件
// 网络请求结果: $result

fun main() {
    println("从网络获取的数据: $result")
    println("文件名: $randomFileName")
}
"""
        
        File(filePath).writeText(fileContent)
        println("已保存到随机命名的文件: $filePath")
        
        // 列出workspace目录中的所有.kt文件
        val ktFiles = File("/workspace").listFiles { _, name -> name.endsWith(".kt") }
        println("workspace目录中的.kt文件:")
        ktFiles?.forEach { println("  - ${it.name}") }
        
    } catch (e: Exception) {
        println("错误: ${e.message}")
    }
}