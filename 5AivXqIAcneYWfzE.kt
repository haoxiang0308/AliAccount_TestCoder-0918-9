import kotlinx.coroutines.*
import java.io.File
import java.util.*
import java.net.HttpURLConnection
import java.net.URL

// 使用Kotlin协程发起网络请求的函数
suspend fun fetchDataFromNetwork(): String {
    return withContext(Dispatchers.IO) {
        try {
            // 使用一个测试API来模拟网络请求
            val url = URL("https://httpbin.org/get?source=kotlin_coroutine")
            val connection = url.openConnection() as HttpURLConnection
            connection.requestMethod = "GET"
            connection.connectTimeout = 5000
            connection.readTimeout = 5000
            
            val responseCode = connection.responseCode
            if (responseCode == HttpURLConnection.HTTP_OK) {
                val response = connection.inputStream.bufferedReader().readText()
                "网络请求成功！\nHTTP状态码: $responseCode\n响应内容预览: ${response.take(200)}..."
            } else {
                "网络请求失败，HTTP状态码: $responseCode"
            }
        } catch (e: Exception) {
            "网络请求发生异常: ${e.message}"
        }
    }
}

// 保存内容到随机命名的.kt文件
fun saveToRandomFile(content: String) {
    val randomFileName = "${UUID.randomUUID()}.kt"
    val file = File(randomFileName)
    file.writeText(content)
    println("内容已保存到: $randomFileName")
    return randomFileName
}

// 主函数演示协程网络请求
fun main() = runBlocking {
    println("开始使用Kotlin协程发起网络请求...")
    
    // 发起网络请求
    val result = fetchDataFromNetwork()
    println(result)
    
    // 将结果保存到随机命名的.kt文件
    val fileContent = """
        // 由Kotlin协程网络请求生成的文件
        package generated
        
        // 网络请求结果
        val networkResult = """${'"'}$result"""${'"'}
        
        // 获取网络请求结果的函数
        fun getNetworkResult(): String {
            return networkResult
        }
        
        // 打印结果的函数
        fun printNetworkResult() {
            println("网络请求结果: $networkResult")
        }
    """.trimIndent()
    
    saveToRandomFile(fileContent)
    println("程序执行完成！")
}
