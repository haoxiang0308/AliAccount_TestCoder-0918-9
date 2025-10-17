# Elixir宏：打印编译时信息并保存到随机命名的.ex文件

## 说明

`print_compile_info.ex` 文件定义了一个名为 `CompileInfo` 的模块，其中包含一个宏 `print_compile_info/1`，该宏可以在编译时执行并打印编译时信息，然后将这些信息保存到一个随机命名的.ex文件中。

## 宏功能

- 在编译时打印当前的编译信息（消息、时间戳、文件、模块、函数等）
- 生成一个随机命名的.ex文件（格式为 `compile_info_XXXXXXXX.ex`）
- 将编译时信息写入该文件

## 使用方法

1. 将 `print_compile_info.ex` 文件保存到您的Elixir项目中
2. 确保您的系统已安装Elixir
3. 运行 `elixir print_compile_info.ex` 或在您的项目中使用 `require CompileInfo`

## 编译时信息内容

宏会收集以下信息：
- 消息：传入宏的参数
- 时间戳：编译时的UTC时间
- 文件：调用宏的文件路径
- 模块：调用宏的模块名
- 函数：调用宏的函数名

## 注意事项

要运行此代码，您需要：
- Elixir 1.0 或更高版本
- Erlang/OTP 19 或更高版本

您可以通过以下方式安装Elixir：
- 使用包管理器（如 apt, brew, yum）
- 从官方网站下载安装包
- 使用版本管理工具（如 asdf, kiex）

## 随机文件名

宏使用 `:crypto.strong_rand_bytes(8)` 生成一个安全的随机字符串，然后将其转换为十六进制格式作为文件名的一部分，以确保生成的文件名是唯一的。