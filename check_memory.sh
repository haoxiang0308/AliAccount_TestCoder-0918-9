#!/bin/bash

# 检查系统内存使用情况
echo "=== 系统内存使用情况 ==="

# 使用 free 命令显示内存信息（以MB为单位）
free -h

echo ""
echo "详细信息："
# 显示更详细的内存信息
cat /proc/meminfo | grep -E "^MemTotal|^MemFree|^MemAvailable|^Buffers|^Cached"

echo ""
echo "内存使用百分比："
# 计算内存使用百分比
total=$(grep MemTotal /proc/meminfo | awk '{print $2}')
available=$(grep MemAvailable /proc/meminfo | awk '{print $2}')
used=$((total - available))
percentage=$((used * 100 / total))

echo "总内存: ${total} KB"
echo "可用内存: ${available} KB"
echo "已使用内存: ${used} KB"
echo "使用百分比: ${percentage}%"

# 保存到文件（如果需要持久化存储）
timestamp=$(date +"%Y%m%d_%H%M%S")
output_file="memory_usage_${timestamp}.log"

{
    echo "检查时间: $(date)"
    echo "===" 
    free -h
    echo ""
    echo "详细信息:"
    cat /proc/meminfo | grep -E "^MemTotal|^MemFree|^MemAvailable|^Buffers|^Cached"
    echo ""
    echo "使用统计:"
    echo "总内存: ${total} KB"
    echo "可用内存: ${available} KB"
    echo "已使用内存: ${used} KB"
    echo "使用百分比: ${percentage}%"
} > "$output_file"

echo ""
echo "详细报告已保存到: $output_file"