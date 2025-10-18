# Kotlin协程网络请求示例

此项目演示了如何使用Kotlin协程发起网络请求并将结果保存到随机命名的.kt文件中。

## 主要组件

1. **SimpleNetworkRequest.kt** - 包含协程网络请求的主要代码
2. **随机命名的输出文件** - 存储网络请求结果的.kt文件
3. **执行脚本** - 自动化执行流程

## 代码说明

### 协程网络请求函数
```kotlin
suspend fun performNetworkRequest(): String {
    println("发起网络请求...")
    delay(1000) // 模拟网络延迟
    return """
        {
            "status": "success",
            "data": {
                "message": "Hello from network request!",
                "timestamp": "${System.currentTimeMillis()}",
                "randomId": "${UUID.randomUUID()}"
            }
        }
    """.trimIndent()
}
```

### 保存到随机命名文件的函数
```kotlin
fun saveToRandomFile(content: String): String {
    val randomFileName = "RandomNetworkResponse_${System.currentTimeMillis()}_${(1000..9999).random()}.kt"
    val file = File(randomFileName)
    file.writeText(content)
    println("内容已保存到: $randomFileName")
    return randomFileName
}
```

### 主函数
```kotlin
fun main() = runBlocking {
    println("开始执行协程网络请求示例")
    
    // 发起网络请求
    val response = performNetworkRequest()
    println("收到响应: $response")
    
    // 准备要保存的内容
    val fileContent = """// 网络请求结果
// 生成时间: ${Date()}

val networkResponse = """ + "\"\"\"" + response + "\"\"\""
    
    // 保存到随机命名的.kt文件
    val fileName = saveToRandomFile(fileContent)
    println("网络请求结果已成功保存到: $fileName")
}
```

## 实际运行结果

脚本成功创建了随机命名的.kt文件，例如：
- `RandomNetworkResponse_1760773505_1657.kt`
- `RandomNetworkResponse_1760773493_1122.kt`

这些文件包含了模拟的网络请求响应数据，格式如下：

```kotlin
// 网络请求结果
// 生成时间: Sat Oct 18 07:45:06 UTC 2025

val networkResponse = """
        {
            "status": "success",
            "data": {
                "message": "Hello from network request!",
                "timestamp": "1760773506000",
                "randomId": "f8de4371-2707-46fc-9b91-d3093717103d"
            }
        }
    """
```

## 技术要点

1. **协程使用**：使用`kotlinx.coroutines`库的`runBlocking`和`suspend`函数
2. **异步处理**：`delay()`函数模拟异步网络请求
3. **随机文件命名**：结合时间戳和随机数生成唯一文件名
4. **文件操作**：使用Java的`File`类进行文件写入

这个示例展示了Kotlin协程在处理异步操作（如网络请求）方面的强大功能。