#!/bin/bash

# 检查是否安装了Kotlin
if ! command -v kotlin &> /dev/null; then
    echo "Kotlin is not installed. Installing Kotlin..."
    
    # 安装 SDKMAN (用于安装Kotlin)
    if ! command -v curl &> /dev/null; then
        apt update
        apt install -y curl
    fi
    
    # 使用 SDKMAN 安装 Kotlin
    curl -s "https://get.sdkman.io" | bash
    source "$HOME/.sdkman/bin/sdkman-init.sh"
    sdk install kotlin
fi

echo "Kotlin Coroutine Network Request Example"

# 创建包含网络请求模拟的Kotlin文件
cat > NetworkRequestExample.kt << 'EOF'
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
EOF

echo "Kotlin file created: NetworkRequestExample.kt"

# 说明如何运行
echo ""
echo "要运行此示例，您需要："
echo "1. 安装Kotlin和Kotlin协程库"
echo "2. 编译并运行Kotlin文件"
echo ""
echo "示例命令："
echo "kotlinc NetworkRequestExample.kt -include-runtime -o NetworkRequestExample.jar"
echo "kotlin NetworkRequestExample.jar"
echo ""
echo "当前工作目录中的文件："
ls -la *.kt