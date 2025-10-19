# Elixir 宏：打印编译时信息并保存到随机命名的.ex文件

## 概述

这个项目包含一个Elixir宏 `log_compilation_info/1`，它可以在编译时打印信息并将其保存到随机命名的.ex文件中。

## 宏功能

- 在编译时捕获以下信息：
  - 传入的消息内容
  - 文件路径
  - 行号
  - 模块名
  - 时间戳

- 将这些信息保存到一个随机命名的 `.ex` 文件中
- 在编译时打印这些信息到控制台

## 使用方法

1. 首先引入宏模块：
   ```elixir
   require MacroLogger
   ```

2. 在代码中使用宏：
   ```elixir
   MacroLogger.log_compilation_info("Your message here")
   ```

## 示例

```elixir
defmodule ExampleModule do
  require MacroLogger

  # 使用宏记录编译时信息
  MacroLogger.log_compilation_info("Example compilation message")

  def example_function do
    "This is an example function"
  end
end
```

## 实现细节

宏在运行时生成一个随机的Base64编码文件名，并将编译时信息保存到该文件中。每次调用宏都会创建一个新的随机命名文件，包含以下信息：

- `message`: 传入的字符串消息
- `file`: 源文件路径
- `line`: 源代码行号
- `module`: 当前模块名
- `timestamp`: 时间戳

## 文件结构

- `macro_logger.ex`: 包含宏定义的模块
- `test_macro.ex`: 简单测试示例
- `example_usage.ex`: 完整使用示例
- 随机命名的 `.ex` 文件: 编译时生成的包含信息的文件