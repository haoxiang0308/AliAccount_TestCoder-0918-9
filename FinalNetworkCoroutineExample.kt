import kotlinx.coroutines.*
import java.io.File
import java.net.http.HttpClient
import java.net.http.HttpRequest
import java.net.URI
import java.time.Duration
import kotlin.random.Random

// 实际发起网络请求的函数
suspend fun fetchDataFromNetwork(): String {
    return withContext(Dispatchers.IO) {
        println("正在发起网络请求...")
        
        // 创建HTTP客户端
        val client = HttpClient.newBuilder()
            .connectTimeout(Duration.ofSeconds(5))
            .build()
        
        // 创建HTTP请求 - 使用一个公开的API来测试
        val request = HttpRequest.newBuilder()
            .uri(URI("https://httpbin.org/get?test=kotlin_coroutine"))
            .timeout(Duration.ofSeconds(10))
            .header("User-Agent", "Kotlin-Coroutine-Client/1.0")
            .GET()
            .build()
        
        try {
            // 发起同步请求（在IO调度器中执行，不会阻塞协程）
            val response = client.send(request, java.net.http.HttpResponse.BodyHandlers.ofString())
            
            if (response.statusCode() == 200) {
                """
        {
            "status": "success",
            "statusCode": ${response.statusCode()},
            "data": {
                "message": "Hello from actual network request!",
                "response": ${response.body().replace("\"", "\\\"")},
                "timestamp": "${System.currentTimeMillis()}",
                "randomValue": ${Random.nextInt(1000)}
            }
        }
                """.trimIndent()
            } else {
                """
        {
            "status": "error",
            "statusCode": ${response.statusCode()},
            "data": {
                "message": "Request failed",
                "timestamp": "${System.currentTimeMillis()}"
            }
        }
                """.trimIndent()
            }
        } catch (e: Exception) {
            """
        {
            "status": "exception",
            "error": "${e.message?.replace("\"", "\\\"")}",
            "data": {
                "message": "Network request failed",
                "timestamp": "${System.currentTimeMillis()}"
            }
        }
            """.trimIndent()
        }
    }
}

// 生成随机文件名
fun generateRandomFileName(extension: String = "kt"): String {
    val sb = StringBuilder()
    repeat(8) {
        sb.append(('a'..'z').random())
    }
    return "${sb.toString()}_${System.currentTimeMillis()}.$extension"
}

// 主函数
fun main() = runBlocking {
    try {
        println("开始协程网络请求任务...")
        
        // 使用协程发起网络请求
        val result = withTimeout(5000) { // 设置5秒超时
            fetchDataFromNetwork()
        }
        
        // 生成随机文件名
        val randomFileName = generateRandomFileName()
        val filePath = "/workspace/$randomFileName"
        
        // 将结果保存到文件
        File(filePath).writeText("""
            // 网络请求结果 - 生成时间: ${java.util.Date()}
            
            fun getNetworkResult(): String {
                return \"\"\"$result\"\"\"
            }
            
            fun main() {
                println("网络请求结果:")
                println(getNetworkResult())
            }
        """.trimIndent())
        
        println("\n网络请求成功完成！")
        println("结果已保存到: $filePath")
        
        // 验证文件内容
        println("\n生成的文件内容:")
        println("=".repeat(50))
        println(File(filePath).readText())
        println("=".repeat(50))
        
        // 列出当前目录中所有随机生成的.kt文件
        println("\n/workspace 目录中所有随机生成的.kt文件:")
        File("/workspace").listFiles { _, name -> name.endsWith(".kt") && name.contains('_') }?.forEach { file ->
            println("- ${file.name}")
        }
        
    } catch (e: TimeoutCancellationException) {
        println("网络请求超时: ${e.message}")
    } catch (e: Exception) {
        println("发生错误: ${e.message}")
        e.printStackTrace()
    }
}