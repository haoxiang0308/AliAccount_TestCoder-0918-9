import kotlinx.coroutines.*
import java.io.File
import java.util.*

// 模拟网络请求的函数 - 实际使用时会用真实的HTTP客户端
suspend fun performNetworkRequest(): String {
    return withTimeout(5000) { // 5秒超时
        // 使用kotlinx.coroutines.delay模拟网络延迟
        delay(1000)
        
        // 这里会是真实的网络请求，例如使用Ktor或OkHttp
        // 为了演示目的，我们返回模拟数据
        val simulatedResponse = "{'status': 'success', 'data': 'Network response at ${java.util.Date()}', 'code': 200}"
        simulatedResponse
    }
}

fun generateRandomFileName(): String {
    val random = Random()
    val sb = StringBuilder()
    repeat(10) {
        sb.append(('a'..'z').random())
    }
    return "${sb}.kt"
}

suspend fun main() = runBlocking {
    try {
        println("开始发起网络请求...")
        val response = performNetworkRequest()
        println("网络请求完成，响应: $response")
        
        // 生成随机文件名
        val randomFileName = generateRandomFileName()
        val filePath = "/workspace/$randomFileName"
        
        // 创建包含网络请求代码的Kotlin文件
        val fileContent = """
            import kotlinx.coroutines.*
            
            // 这是从网络请求获取的数据
            val networkResponse = "$response"
            
            // 网络请求函数
            suspend fun fetchData(): String {
                return withTimeout(5000) {
                    delay(1000) // 模拟网络延迟
                    networkResponse
                }
            }
            
            // 主函数
            fun main() = runBlocking {
                println("从网络获取的数据: $${'$'}networkResponse")
                println("随机命名的.kt文件已创建并保存")
            }
        """.trimIndent()
        
        // 保存到随机命名的.kt文件
        File(filePath).writeText(fileContent)
        println("网络请求代码已保存到随机命名的文件: $filePath")
        
        // 验证文件是否创建成功
        val createdFile = File(filePath)
        if (createdFile.exists()) {
            println("文件创建成功！文件大小: ${createdFile.length()} 字节")
        } else {
            println("文件创建失败！")
        }
        
    } catch (e: TimeoutCancellationException) {
        println("网络请求超时: ${e.message}")
    } catch (e: Exception) {
        println("发生错误: ${e.message}")
        e.printStackTrace()
    }
}