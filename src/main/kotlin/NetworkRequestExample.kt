import kotlinx.coroutines.*
import java.io.File
import java.util.*

// 模拟网络请求的函数
suspend fun fetchNetworkData(): String {
    // 模拟网络延迟
    delay(1000)
    // 返回模拟的网络响应数据
    return """
        // 这是一个从网络获取的数据示例
        fun helloWorld() {
            println("Hello from network data!")
        }
        
        data class ApiResponse(
            val id: Int,
            val message: String,
            val timestamp: Long
        )
        
        suspend fun processData() {
            val response = ApiResponse(1, "Sample response from network", System.currentTimeMillis())
            println("Processing: \$response")
        }
    """.trimIndent()
}

// 生成随机文件名
fun generateRandomFileName(): String {
    val random = Random()
    val fileName = "RandomFile_${random.nextInt(10000)}.kt"
    return fileName
}

// 保存内容到文件
fun saveToFile(content: String, fileName: String) {
    val file = File(fileName)
    file.writeText(content)
    println("Content saved to: \${file.absolutePath}")
}

fun main() = runBlocking {
    println("Starting network request...")
    
    try {
        // 发起网络请求
        val networkData = withTimeout(5000) { // 5秒超时
            fetchNetworkData()
        }
        
        // 生成随机文件名
        val randomFileName = generateRandomFileName()
        
        // 保存到随机命名的.kt文件
        saveToFile(networkData, randomFileName)
        
        println("Network request completed and saved to \$randomFileName")
        
    } catch (e: TimeoutCancellationException) {
        println("Network request timed out: \${e.message}")
    } catch (e: Exception) {
        println("Error occurred: \${e.message}")
        e.printStackTrace()
    }
}