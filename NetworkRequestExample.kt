import kotlinx.coroutines.*
import java.util.*

// 模拟网络请求的挂起函数
suspend fun fetchDataFromNetwork(): String {
    delay(2000) // 模拟网络延迟
    return "模拟的网络数据 - ${Date()}"
}

// 使用协程发起网络请求的函数
suspend fun performNetworkRequest() {
    try {
        println("开始发起网络请求...")
        
        // 使用协程发起网络请求
        val result = withContext(Dispatchers.IO) {
            fetchDataFromNetwork()
        }
        
        println("网络请求完成，结果: $result")
        return result
    } catch (e: Exception) {
        println("网络请求失败: ${e.message}")
        throw e
    }
}

// 主函数演示
fun main() = runBlocking {
    println("程序开始")
    
    // 启动一个协程来执行网络请求
    val job = launch {
        performNetworkRequest()
    }
    
    // 等待网络请求完成
    job.join()
    
    println("程序结束")
}

// 使用async方式的示例
suspend fun performNetworkRequestWithAsync() {
    println("使用async方式发起网络请求...")
    
    val deferredResult = async(Dispatchers.IO) {
        fetchDataFromNetwork()
    }
    
    val result = deferredResult.await()
    println("Async方式请求完成，结果: $result")
}