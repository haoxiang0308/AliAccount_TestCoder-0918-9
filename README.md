# Elixir 编译时日志宏

## 说明

本项目包含一个自定义的Elixir宏，用于在编译时打印信息并将其保存到随机命名的.ex文件中。

## 文件说明

1. `compile_time_logger.ex` - 包含宏定义的模块
2. `example_usage.ex` - 演示如何使用宏的示例文件

## 宏定义

`CompileTimeLogger.log_and_save/1` 宏的功能：

- 在编译时打印传入的消息
- 生成一个随机命名的.ex文件
- 将编译时信息写入该文件
- 包含时间戳和原始消息

## 宏实现细节

```elixir
defmodule CompileTimeLogger do
  @moduledoc """
  定义一个宏用于在编译时打印信息并保存到随机命名的.ex文件中
  """

  defmacro log_and_save(message) do
    # 生成随机文件名
    random_name = :crypto.strong_rand_bytes(10) |> Base.encode16() |> String.downcase()
    filename = "compile_log_#{random_name}.ex"
    
    # 编译时打印信息
    IO.puts("Compile-time log: #{inspect(message)}")
    
    # 准备要保存的内容
    content = """
    # Compile-time log generated at #{DateTime.utc_now() |> DateTime.to_iso8601()}
    # Message: #{inspect(message)}
    
    # This file was generated during compilation
    defmodule GeneratedCompileLog do
      @compile_time_message #{inspect(message)}
      @generated_at "#{DateTime.utc_now() |> DateTime.to_iso8601()}"
      
      def message, do: @compile_time_message
      def generated_at, do: @generated_at
    end
    """
    
    # 保存到文件
    File.write!(filename, content)
    IO.puts("Saved compile-time log to: #{filename}")
    
    # 返回原始消息
    quote do
      unquote(message)
    end
  end
end
```

## 使用方法

1. 首先需要有Elixir环境
2. 编译宏定义文件：`elixirc compile_time_logger.ex`
3. 编译使用宏的文件：`elixirc example_usage.ex`

当编译包含宏调用的文件时，将在控制台看到编译时输出，并生成随机命名的.ex文件。

## 示例用法

```elixir
defmodule Example do
  require CompileTimeLogger

  # 使用宏记录编译时信息
  CompileTimeLogger.log_and_save("Hello from compile time!")
  
  def test_function do
    "Runtime function"
  end
  
  # 再次使用宏
  CompileTimeLogger.log_and_save({:tuple_example, 42, "string"})
end
```

每次调用宏时，都会在编译时生成一个类似 `compile_log_a1b2c3d4e5.ex` 的文件，其中包含编译时信息。