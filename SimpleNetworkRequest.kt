import kotlinx.coroutines.*
import java.io.File
import java.util.*

// 模拟网络请求的函数
suspend fun performNetworkRequest(): String {
    println("发起网络请求...")
    delay(1000) // 模拟网络延迟
    return """
        {
            "status": "success",
            "data": {
                "message": "Hello from network request!",
                "timestamp": "${System.currentTimeMillis()}",
                "randomId": "${UUID.randomUUID()}"
            }
        }
    """.trimIndent()
}

// 保存内容到随机命名的.kt文件
fun saveToRandomFile(content: String): String {
    val randomFileName = "RandomNetworkResponse_${System.currentTimeMillis()}_${(1000..9999).random()}.kt"
    val file = File(randomFileName)
    file.writeText(content)
    println("内容已保存到: $randomFileName")
    return randomFileName
}

fun main() = runBlocking {
    println("开始执行协程网络请求示例")
    
    // 发起网络请求
    val response = performNetworkRequest()
    println("收到响应: $response")
    
    // 准备要保存的内容
    val fileContent = """// 网络请求结果
// 生成时间: ${Date()}

val networkResponse = """ + "\"\"\"" + response + "\"\"\""
    
    // 保存到随机命名的.kt文件
    val fileName = saveToRandomFile(fileContent)
    println("网络请求结果已成功保存到: $fileName")
}