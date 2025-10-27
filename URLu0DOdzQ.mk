# 编译目标
build:
	@echo "编译项目..."
	# 在这里添加实际的编译命令，例如：
	# gcc -o myprogram main.c utils.c -Wall -Wextra

# 清理目标
clean:
	@echo "清理编译产物..."
	# 在这里添加清理命令，例如：
	# rm -f myprogram *.o

# 重新编译（先清理再编译）
rebuild: clean build

# 默认目标
.PHONY: build clean rebuild