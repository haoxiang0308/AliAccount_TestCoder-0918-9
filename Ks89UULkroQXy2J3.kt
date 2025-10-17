import kotlinx.coroutines.*
import java.io.BufferedReader
import java.io.InputStreamReader
import java.net.HttpURLConnection
import java.net.URL
import java.util.*

/**
 * 使用Kotlin协程发起网络请求的示例
 */
class NetworkRequestWithCoroutine {
    
    /**
     * 使用协程发起GET请求
     */
    suspend fun performNetworkRequest(url: String): String = withContext(Dispatchers.IO) {
        val connection = URL(url).openConnection() as HttpURLConnection
        connection.requestMethod = "GET"
        connection.connectTimeout = 5000
        connection.readTimeout = 5000
        
        try {
            val responseCode = connection.responseCode
            if (responseCode == HttpURLConnection.HTTP_OK) {
                val inputStream = connection.inputStream
                val reader = BufferedReader(InputStreamReader(inputStream))
                val response = StringBuilder()
                var line: String?
                
                while (reader.readLine().also { line = it } != null) {
                    response.append(line)
                }
                
                reader.close()
                response.toString()
            } else {
                "Error: HTTP $responseCode"
            }
        } finally {
            connection.disconnect()
        }
    }
    
    /**
     * 执行网络请求并返回结果
     */
    suspend fun executeRequest(url: String): String {
        return try {
            performNetworkRequest(url)
        } catch (e: Exception) {
            "Error: ${e.message}"
        }
    }
}

/**
 * 主函数演示如何使用协程进行网络请求
 */
suspend fun main() {
    val networkRequest = NetworkRequestWithCoroutine()
    
    // 示例URL - 使用httpbin.org作为示例API
    val url = "https://httpbin.org/get"
    
    println("发起网络请求到: $url")
    
    // 使用协程发起网络请求
    val result = withTimeoutOrNull(10000) { // 10秒超时
        networkRequest.executeRequest(url)
    }
    
    when (result) {
        null -> println("请求超时")
        else -> {
            println("请求完成，响应长度: ${result.length} 字符")
            println("响应内容预览: ${result.take(200)}...")
        }
    }
    
    // 另一个示例 - 异步发起多个请求
    println("\n发起多个并发请求...")
    
    val deferredResults = listOf(
        async { networkRequest.executeRequest("https://httpbin.org/uuid") },
        async { networkRequest.executeRequest("https://httpbin.org/ip") },
        async { networkRequest.executeRequest("https://httpbin.org/user-agent") }
    )
    
    deferredResults.awaitAll().forEachIndexed { index, result ->
        println("请求 $index 结果: ${result.take(100)}")
    }
}