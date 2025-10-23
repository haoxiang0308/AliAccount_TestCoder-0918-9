# Elixir 宏：打印编译时信息并保存到随机命名的.ex文件

## 文件说明

`compile_info_macro.ex` 文件包含一个Elixir宏，用于在编译时获取和打印信息，并将这些信息保存到一个随机命名的.ex文件中。

## 代码功能

1. **宏定义**：`print_and_save_compile_info/0` 宏在编译时执行
2. **信息收集**：
   - 编译时间
   - 源文件路径
   - 当前模块
   - 当前函数
   - 节点信息
   - Elixir版本
   - OTP版本

3. **输出**：
   - 在控制台打印编译时信息
   - 生成一个随机命名的.ex文件（格式为 `compile_info_[随机字符].ex`）
   - 将编译信息保存到该文件中

## 使用方法

要运行此代码，您需要安装Elixir环境：

```bash
# 安装Elixir (如果尚未安装)
# Ubuntu/Debian:
# apt-get install elixir

# 运行代码
elixir compile_info_macro.ex
```

## 代码结构

- `CompileInfoMacro` 模块定义了主要的宏
- `ExampleModule` 演示了如何使用该宏
- 宏使用 `__CALLER__` 获取编译时上下文信息
- 使用 `:crypto.strong_rand_bytes/1` 生成随机文件名后缀

## 生成的文件

每次运行代码时，都会创建一个类似 `compile_info_xxxxxxxx.ex` 的文件，其中包含编译时收集的信息。

## 注意

由于当前环境未安装Elixir，代码无法直接运行，但文件已创建并包含完整的功能实现。