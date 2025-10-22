#!/bin/bash

# 创建一个随机命名的.sh文件，其中包含内存检查脚本

# 生成随机文件名
random_filename="memory_check_$(date +%s)_$$.sh"

# 内存检查脚本内容
cat > "$random_filename" << 'EOF'
#!/bin/bash

# 脚本：检查系统内存使用情况
# 作者：Assistant
# 日期：$(date +%Y-%m-%d)

echo "系统内存使用情况报告"
echo "====================="
echo "时间: $(date)"
echo

# 显示内存使用情况
echo "内存使用详情："
free -h
echo

# 显示内存使用百分比
echo "内存使用百分比："
free | grep Mem | awk '{printf("%.2f%%\n"), $3/$2 * 100.0}'
echo

# 显示交换空间使用情况（如果存在）
if [ -n "$(swapon --show)" ]; then
    echo "交换空间使用情况："
    swapon --show
    echo
else
    echo "未使用交换空间"
    echo
fi

# 显示内存使用最高的前5个进程
echo "内存使用最高的前5个进程："
ps aux --sort=-%mem | head -6
echo

echo "报告生成完成。"
EOF

# 使脚本可执行
chmod +x "$random_filename"

echo "已创建内存检查脚本: $random_filename"
echo "脚本已设置为可执行"