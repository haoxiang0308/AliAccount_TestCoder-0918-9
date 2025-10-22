# Elixir 编译时信息宏

这个项目定义了一个Elixir宏，用于在编译时打印系统信息并将其保存到随机命名的.ex文件中。

## 文件说明

- `compiler_info_macro.ex`: 包含宏定义的主文件
- `test_macro.exs`: 测试宏功能的示例文件
- `compile_info_*.ex`: 随机命名的编译时信息保存文件（每次运行都会生成新的文件）

## 宏功能

`print_and_save_compile_info()` 宏执行以下操作：

1. 收集编译时信息：
   - 时间戳
   - Elixir版本
   - OTP版本
   - 当前文件路径
   - 当前行号
   - 模块名
   - 函数信息

2. 在终端打印编译时信息

3. 生成随机后缀的文件名（例如：`compile_info_a1b2c3d4e5f6.ex`）

4. 将编译时信息保存到随机命名的.ex文件中

## 使用方法

```elixir
defmodule YourModule do
  import CompilerInfo

  def your_function do
    print_and_save_compile_info()  # 在编译时执行并保存信息
    # 你的代码
  end
end
```

## 实现细节

宏利用了Elixir的元编程能力，在编译时执行并收集环境信息。使用`:crypto.strong_rand_bytes/1`生成随机后缀，确保每次运行生成不同的文件名。