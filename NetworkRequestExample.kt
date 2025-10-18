import kotlinx.coroutines.*
import java.io.File
import java.util.*

// 模拟网络请求的函数
suspend fun fetchNetworkData(): String {
    return withContext(Dispatchers.IO) {
        // 模拟网络延迟
        delay(1000)
        // 返回模拟的网络响应数据
        "Network response data: ${Date()}\nFetched at: ${System.currentTimeMillis()}"
    }
}

// 生成随机文件名
fun generateRandomFileName(): String {
    val random = Random()
    val fileName = "random_${random.nextInt(1000000)}.kt"
    return fileName
}

// 保存内容到文件
fun saveToFile(content: String, fileName: String) {
    val file = File(fileName)
    file.writeText(content)
    println("Content saved to: ${file.absolutePath}")
}

fun main() = runBlocking {
    println("发起网络请求...")
    
    // 发起网络请求
    val networkData = fetchNetworkData()
    
    println("网络请求完成，数据: $networkData")
    
    // 生成随机文件名
    val randomFileName = generateRandomFileName()
    
    // 创建包含网络请求结果的内容
    val fileContent = """
        // 网络请求结果保存文件
        // 生成时间: ${Date()}
        
        val networkResult = "$networkData"
        
        fun getNetworkResult(): String {
            return networkResult
        }
        
        fun main() {
            println("从文件中获取网络请求结果: $networkResult")
        }
    """.trimIndent()
    
    // 保存到随机命名的.kt文件
    saveToFile(fileContent, randomFileName)
    
    println("随机命名的文件已创建: $randomFileName")
}
