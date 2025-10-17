defmodule CompileInfo do
  @moduledoc """
  模块定义了一个宏，用于在编译时打印信息并将其保存到随机命名的.ex文件中
  """

  defmacro print_compile_info(message) do
    # 生成随机文件名
    random_suffix = :crypto.strong_rand_bytes(8) |> Base.encode16(case: :lower)
    filename = "compile_info_#{random_suffix}.ex"
    
    # 获取当前时间戳
    timestamp = DateTime.utc_now() |> DateTime.to_string()
    
    # 编译时信息
    compile_info = %{
      message: unquote(message),
      timestamp: timestamp,
      file: __CALLER__.file,
      module: __CALLER__.module,
      function: __CALLER__.function
    }
    
    # 打印编译时信息
    IO.puts("编译时信息:")
    IO.puts("  消息: #{inspect(compile_info.message)}")
    IO.puts("  时间戳: #{compile_info.timestamp}")
    IO.puts("  文件: #{compile_info.file}")
    IO.puts("  模块: #{inspect(compile_info.module)}")
    IO.puts("  函数: #{inspect(compile_info.function)}")
    
    # 将信息保存到随机命名的文件中
    file_content = """
    # 编译时信息 - #{compile_info.timestamp}
    # 来源文件: #{compile_info.file}
    
    %{
      message: #{inspect(compile_info.message)},
      timestamp: "#{compile_info.timestamp}",
      file: "#{compile_info.file}",
      module: #{inspect(compile_info.module)},
      function: #{inspect(compile_info.function)}
    }
    """
    
    File.write(filename, file_content)
    IO.puts("编译时信息已保存到: #{filename}")
    
    # 返回一个简单的表达式，因为宏必须返回有效的Elixir AST
    quote do
      unquote(message)
    end
  end
end

# 使用示例
defmodule TestModule do
  require CompileInfo
  
  # 使用宏，这将在编译时执行
  CompileInfo.print_compile_info("这是一个测试消息")
  
  def test_function do
    "Hello from test function"
  end
end