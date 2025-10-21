# 编译目标
build:
	@echo "开始编译..."
	# 这里可以添加实际的编译命令，例如：
	# gcc -o myprogram main.c utils.c
	@echo "编译完成"

# 清理目标
clean:
	@echo "清理编译产物..."
	# 这里可以添加实际的清理命令，例如：
	# rm -f myprogram *.o
	@echo "清理完成"

# 重新编译（先清理再编译）
rebuild: clean build

# 帮助信息
help:
	@echo "可用目标:"
	@echo "  build  - 编译项目"
	@echo "  clean  - 清理编译产物"
	@echo "  rebuild - 重新编译(先清理再编译)"
	@echo "  help   - 显示此帮助信息"