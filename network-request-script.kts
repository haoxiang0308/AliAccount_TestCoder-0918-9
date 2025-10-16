// 使用Kotlin脚本实现网络请求功能
import kotlinx.coroutines.*
import java.io.File
import java.util.*

// 模拟网络请求的函数
suspend fun fetchDataFromNetwork(): String {
    delay(1000) // 模拟网络延迟
    return """
        {
            "status": "success",
            "data": {
                "message": "Hello from network request!",
                "timestamp": "${System.currentTimeMillis()}",
                "randomValue": ${Random().nextInt(1000)}
            }
        }
    """.trimIndent()
}

// 生成随机文件名
fun generateRandomFileName(extension: String = "kt"): String {
    val random = Random()
    val sb = StringBuilder()
    repeat(8) {
        sb.append(('a'..'z').random())
    }
    return "${sb.toString()}_${System.currentTimeMillis()}.$extension"
}

// 主函数
runBlocking {
    try {
        println("发起网络请求...")
        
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
        
        println("网络请求成功完成！")
        println("结果已保存到: $filePath")
        
        // 验证文件内容
        println("\n文件内容预览:")
        println(File(filePath).readText())
        
    } catch (e: kotlinx.coroutines.TimeoutCancellationException) {
        println("网络请求超时: ${e.message}")
    } catch (e: Exception) {
        println("发生错误: ${e.message}")
        e.printStackTrace()
    }
}