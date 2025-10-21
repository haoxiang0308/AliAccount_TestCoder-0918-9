import kotlinx.coroutines.*
import okhttp3.*
import java.io.IOException
import kotlin.coroutines.resume
import kotlin.coroutines.resumeWithException
import kotlin.random.Random

// 创建OkHttpClient实例
val client = OkHttpClient()

// 使用协程挂起函数包装网络请求
suspend fun makeNetworkRequest(url: String): String = withContext(Dispatchers.IO) {
    // 创建请求
    val request = Request.Builder()
        .url(url)
        .build()

    // 使用挂起函数执行请求
    suspendCancellableCoroutine { continuation ->
        client.newCall(request).enqueue(object : Callback {
            override fun onFailure(call: Call, e: IOException) {
                if (continuation.isActive) {
                    continuation.resumeWithException(e)
                }
            }

            override fun onResponse(call: Call, response: Response) {
                if (continuation.isActive) {
                    if (response.isSuccessful) {
                        continuation.resume(response.body?.string() ?: "Empty response")
                    } else {
                        continuation.resumeWithException(IOException("Request failed with code: ${response.code}"))
                    }
                }
            }
        })
    }
}

// 示例：发起网络请求
suspend fun performRealNetworkRequest() {
    val urls = listOf(
        "https://httpbin.org/get",
        "https://jsonplaceholder.typicode.com/posts/1",
        "https://api.github.com/users/octocat"
    )
    
    // 随机选择一个URL进行请求
    val randomUrl = urls[Random.nextInt(urls.size)]
    
    try {
        println("正在请求: $randomUrl")
        val result = makeNetworkRequest(randomUrl)
        println("请求成功，响应长度: ${result.length} 字符")
        println("响应预览: ${result.take(200)}...")
        return result
    } catch (e: Exception) {
        println("网络请求失败: ${e.message}")
        throw e
    }
}

// 并发发起多个网络请求
suspend fun performMultipleRequests() {
    println("开始并发发起多个网络请求...")
    
    val urls = listOf(
        "https://httpbin.org/get",
        "https://jsonplaceholder.typicode.com/posts/1",
        "https://api.github.com/users/octocat"
    )
    
    val deferredList = urls.map { url ->
        async { makeNetworkRequest(url) }
    }
    
    // 等待所有请求完成
    val results = deferredList.awaitAll()
    
    results.forEachIndexed { index, result ->
        println("请求 ${index + 1} 完成，响应长度: ${result.length} 字符")
    }
}

// 主函数演示
fun main() = runBlocking {
    println("程序开始")
    
    // 执行单个网络请求
    performRealNetworkRequest()
    
    println("\n--- 分隔线 ---\n")
    
    // 执行多个并发请求
    performMultipleRequests()
    
    println("\n程序结束")
}