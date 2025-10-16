#!/bin/bash

# 检查是否已安装Kotlin
if ! command -v kotlin &> /dev/null; then
    echo "正在安装Kotlin..."
    curl -s "https://get.sdkman.io" | bash
    source "$HOME/.sdkman/bin/sdkman-init.sh"
    sdk install kotlin
fi

source "$HOME/.sdkman/bin/sdkman-init.sh"

# 确保依赖库存在
if [ ! -d "/workspace/libs" ]; then
    mkdir -p /workspace/libs
    cd /workspace/libs
    wget -q https://repo1.maven.org/maven2/org/jetbrains/kotlinx/kotlinx-coroutines-core-jvm/1.8.1/kotlinx-coroutines-core-jvm-1.8.1.jar
    wget -q https://repo1.maven.org/maven2/org/jetbrains/kotlin/kotlin-stdlib/2.2.20/kotlin-stdlib-2.2.20.jar
fi

echo "正在编译并运行Kotlin协程网络请求程序..."

# 编译程序
kotlinc -cp "/workspace/libs/*" -include-runtime -d /workspace/network-app.jar /workspace/FinalNetworkCoroutineExample.kt

if [ $? -eq 0 ]; then
    echo "编译成功，正在运行程序..."
    java -cp "/workspace/libs/*:/workspace/network-app.jar" FinalNetworkCoroutineExampleKt
else
    echo "编译失败，尝试使用kotlin直接运行脚本..."

    # 如果编译失败，尝试运行脚本
    cp /workspace/FinalNetworkCoroutineExample.kt /workspace/temp_script.kts
    kotlin -cp "/workspace/libs/*" /workspace/temp_script.kts
fi

echo "程序执行完成。检查/workspace目录中生成的随机命名.kt文件："
ls -la /workspace/*_*.kt 2>/dev/null || echo "未找到随机命名的.kt文件"