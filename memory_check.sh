#!/bin/bash

# 脚本：检查系统内存使用情况
# 作者：AI助手
# 创建日期：$(date)

echo "系统内存使用情况报告"
echo "====================="
echo "生成时间：$(date)"
echo ""

# 显示总内存、已用内存和可用内存
echo "内存使用详情："
free -h

echo ""
echo "内存使用百分比："
# 获取内存使用百分比
MEM_INFO=$(free | grep '^Mem:')
TOTAL_MEM=$(echo $MEM_INFO | awk '{print $2}')
USED_MEM=$(echo $MEM_INFO | awk '{print $3}')
AVAILABLE_MEM=$(echo $MEM_INFO | awk '{print $4}')
MEM_PERCENTAGE=$(echo $MEM_INFO | awk '{printf("%.2f"), $3/$2 * 100.0}')

echo "总内存: $(echo $TOTAL_MEM | awk '{printf("%.2f GB", $1/1024/1024)}')"
echo "已使用: $(echo $USED_MEM | awk '{printf("%.2f GB", $1/1024/1024)}')"
echo "可用: $(echo $AVAILABLE_MEM | awk '{printf("%.2f GB", $1/1024/1024)}')"
echo "使用率: ${MEM_PERCENTAGE}%"

echo ""
echo "内存使用最高的进程："
# 显示内存使用最高的10个进程
ps aux --sort=-%mem | head -11

echo ""
echo "交换分区使用情况："
swapon --show

echo ""
echo "内存使用情况报告生成完成！"