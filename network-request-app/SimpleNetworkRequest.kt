import kotlinx.coroutines.*
import java.io.File
import java.util.*

// 简化的网络请求示例
class SimpleNetworkRequest {
    // 模拟网络请求函数
    suspend fun performNetworkRequest(): String {
        return withContext(Dispatchers.IO) {
            delay(500) // 模拟网络延迟
            // 模拟获取数据
            val responses = listOf(
                "Success: Data retrieved from API",
                "Success: User info loaded from server",
                "Success: Configuration updated from remote",
                "Success: New version available for download",
                "Success: Authentication successful"
            )
            responses.random()
        }
    }

    suspend fun saveResultToFile(result: String): String {
        val randomFileName = "RandomFile_${UUID.randomUUID()}.kt"
        val file = File("/workspace/network-request-app/$randomFileName")
        
        file.writeText("""
            // Generated file with network request result
            // Created at: ${Date()}
            
            fun getNetworkResult(): String {
                return "$result"
            }
            
            fun main() {
                println("Network request result: ${'$'}{getNetworkResult()}")
            }
        """.trimIndent())
        
        return randomFileName
    }
}

// 主函数演示
suspend fun main() {
    println("开始演示Kotlin协程网络请求...")
    val example = SimpleNetworkRequest()
    
    println("\n发起网络请求...")
    val result = example.performNetworkRequest()
    println("请求结果: $result")
    
    println("\n保存结果到随机命名的.kt文件...")
    val fileName = example.saveResultToFile(result)
    println("结果已保存到文件: $fileName")
    
    // 列出目录中的新生成的文件以验证
    val dir = File("/workspace/network-request-app/")
    val ktFiles = dir.listFiles { file -> 
        file.name.startsWith("RandomFile_") && file.extension == "kt" 
    }
    println("\n当前目录中随机生成的.kt文件:")
    ktFiles?.forEach { file ->
        println("- ${file.name}")
    }
    
    println("\n演示完成！")
}