import kotlinx.coroutines.*
import java.io.File
import java.util.*

// 模拟网络请求的函数
suspend fun fetchData(): String {
    delay(1000) // 模拟网络延迟
    return "Data fetched from network at ${Date()}"
}

// 使用协程发起网络请求并保存到随机命名的.kt文件
suspend fun performNetworkRequestAndSave() {
    try {
        println("发起网络请求...")
        val result = withContext(Dispatchers.IO) {
            fetchData()
        }
        println("请求成功: $result")
        
        // 生成随机文件名
        val randomFileName = "RandomFile_${System.currentTimeMillis()}.kt"
        val fileContent = """
            // 随机生成的Kotlin文件
            // 生成时间: ${Date()}
            
            fun main() {
                println("$result")
            }
        """.trimIndent()
        
        // 保存到文件
        File(randomFileName).writeText(fileContent)
        println("文件已保存为: $randomFileName")
        
    } catch (e: Exception) {
        println("网络请求失败: ${e.message}")
    }
}

fun main() = runBlocking {
    performNetworkRequestAndSave()
}