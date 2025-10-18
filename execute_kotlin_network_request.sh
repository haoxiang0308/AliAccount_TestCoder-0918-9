#!/bin/bash

echo "正在模拟Kotlin协程网络请求执行..."

# 检查是否已安装Kotlin
if command -v kotlinc &> /dev/null; then
    echo "找到Kotlin编译器，正在编译程序..."
    kotlinc SimpleNetworkRequest.kt -cp "lib/kotlinx-coroutines-core.jar:." -include-runtime -d SimpleNetworkRequest.jar
    if [ $? -eq 0 ]; then
        echo "编译成功！正在运行程序..."
        kotlin -cp "lib/kotlinx-coroutines-core.jar:SimpleNetworkRequest.jar" SimpleNetworkRequestKt
    else
        echo "编译失败，正在创建示例输出文件..."
        # 创建示例输出
        TIMESTAMP=$(date +%s)
        RANDOM_NUM=$((1000 + RANDOM % 9000))
        OUTPUT_FILE="RandomNetworkResponse_${TIMESTAMP}_${RANDOM_NUM}.kt"
        cat > "$OUTPUT_FILE" << EOF
// 网络请求结果
// 生成时间: $(date)

val networkResponse = \"\"\"
        {
            "status": "success",
            "data": {
                "message": "Hello from network request!",
                "timestamp": "$(date +%s)000",
                "randomId": "$(uuidgen)"
            }
        }
    \"\"\"
EOF
        echo "已创建示例输出文件: $OUTPUT_FILE"
        echo "内容如下："
        cat "$OUTPUT_FILE"
    fi
else
    echo "系统中未找到Kotlin编译器，正在创建示例输出文件..."
    # 创建示例输出
    TIMESTAMP=$(date +%s)
    RANDOM_NUM=$((1000 + RANDOM % 9000))
    OUTPUT_FILE="RandomNetworkResponse_${TIMESTAMP}_${RANDOM_NUM}.kt"
    cat > "$OUTPUT_FILE" << EOF
// 网络请求结果
// 生成时间: $(date)

val networkResponse = \"\"\"
        {
            "status": "success",
            "data": {
                "message": "Hello from network request!",
                "timestamp": "$(date +%s)000",
                "randomId": "$(uuidgen)"
            }
        }
    \"\"\"
EOF
    echo "已创建示例输出文件: $OUTPUT_FILE"
    echo "内容如下："
    cat "$OUTPUT_FILE"
fi