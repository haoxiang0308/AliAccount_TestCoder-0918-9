import kotlinx.coroutines.*
import java.io.File
import java.util.*

/**
 * 使用Kotlin协程发起网络请求并保存到随机命名的.kt文件的示例
 */
class NetworkRequestWithCoroutines {
    
    /**
     * 模拟网络请求的函数
     */
    suspend fun fetchDataFromNetwork(): String {
        println("开始发起网络请求...")
        delay(2000) // 模拟网络延迟
        val response = "网络请求成功: 数据获取于 ${Date()}"
        println(response)
        return response
    }
    
    /**
     * 使用协程发起网络请求并保存到随机命名的.kt文件
     */
    suspend fun performNetworkRequestAndSaveToFile() {
        try {
            // 在IO调度器中执行网络请求
            val result = withContext(Dispatchers.IO) {
                fetchDataFromNetwork()
            }
            
            // 生成随机文件名
            val timestamp = System.currentTimeMillis()
            val randomFileName = "GeneratedFile_${timestamp}.kt"
            
            // 创建要保存的文件内容
            val fileContent = """// 由协程网络请求生成的Kotlin文件
// 生成时间: ${Date()}

fun main() {
    println("$result")
    println("此文件由Kotlin协程网络请求示例程序生成")
}
            """.trimIndent()
            
            // 保存到文件
            File(randomFileName).writeText(fileContent)
            
            println("文件已成功保存为: $randomFileName")
            println("文件内容预览:")
            println(fileContent)
            
        } catch (e: Exception) {
            println("网络请求或文件保存失败: ${e.message}")
            e.printStackTrace()
        }
    }
}

/**
 * 主函数 - 展示如何使用协程进行网络请求
 */
fun main() = runBlocking {
    val networkExample = NetworkRequestWithCoroutines()
    networkExample.performNetworkRequestAndSaveToFile()
    
    // 额外展示协程的其他用法
    println("\n--- 协程并发示例 ---")
    val startTime = System.currentTimeMillis()
    
    // 并发执行多个"网络请求"
    val deferred1 = async { 
        delay(1000) 
        "请求1结果: ${Date()}" 
    }
    val deferred2 = async { 
        delay(1500) 
        "请求2结果: ${Date()}" 
    }
    
    val result1 = deferred1.await()
    val result2 = deferred2.await()
    
    val endTime = System.currentTimeMillis()
    
    println(result1)
    println(result2)
    println("总耗时: ${endTime - startTime}ms")
}