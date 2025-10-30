import kotlinx.coroutines.*
import java.io.File
import java.util.*

// 添加网络请求示例
class NetworkRequestExample {
    // 模拟网络请求函数
    suspend fun performNetworkRequest(): String {
        return withContext(Dispatchers.IO) {
            delay(1000) // 模拟网络延迟
            // 模拟获取数据
            val responses = listOf(
                "Success: Data retrieved",
                "Success: User info loaded",
                "Success: Configuration updated",
                "Success: New version available"
            )
            responses.random()
        }
    }

    suspend fun saveResultToFile(result: String): String {
        val randomFileName = "RandomFile_${UUID.randomUUID()}.kt"
        val file = File("/workspace/network-request-app/$randomFileName")
        
        file.writeText("""
            // Generated file with network request result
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
    val example = NetworkRequestExample()
    
    println("发起网络请求...")
    val result = example.performNetworkRequest()
    println("请求结果: $result")
    
    println("保存结果到随机命名的.kt文件...")
    val fileName = example.saveResultToFile(result)
    println("结果已保存到文件: $fileName")
    
    // 列出目录中的文件以验证
    val dir = File("/workspace/network-request-app/")
    val ktFiles = dir.listFiles { file -> file.extension == "kt" }
    println("当前目录中的.kt文件:")
    ktFiles?.forEach { file ->
        println("- ${file.name}")
    }
}