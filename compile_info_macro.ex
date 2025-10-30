defmodule CompileInfoMacro do
  @moduledoc """
  定义一个宏来打印编译时信息，并将其保存到随机命名的.ex文件中
  """

  defmacro print_compile_info(module_name \\ nil) do
    # 获取当前时间戳作为基本信息
    timestamp = DateTime.utc_now() |> DateTime.to_string()
    
    # 获取当前文件和行号
    file = __CALLER__.file
    line = __CALLER__.line
    
    # 获取模块名称
    module = module_name || __CALLER__.module
    
    # 生成随机文件名
    random_suffix = :crypto.strong_rand_bytes(8) |> Base.encode16(case: :lower)
    random_filename = "compile_info_#{random_suffix}.ex"
    
    # 构建编译时信息
    compile_info = %{
      module: module,
      file: file,
      line: line,
      timestamp: timestamp,
      node: Node.self(),
      elixir_version: System.version(),
      otp_version: System.otp_release()
    }
    
    # 打印编译时信息
    IO.puts("=== 编译时信息 ===")
    IO.puts("模块: #{inspect(compile_info.module)}")
    IO.puts("文件: #{compile_info.file}")
    IO.puts("行号: #{compile_info.line}")
    IO.puts("时间戳: #{compile_info.timestamp}")
    IO.puts("节点: #{compile_info.node}")
    IO.puts("Elixir版本: #{compile_info.elixir_version}")
    IO.puts("OTP版本: #{compile_info.otp_version}")
    IO.puts("==================")
    
    # 将编译时信息写入随机命名的文件
    file_content = """
    # 编译时信息 - #{compile_info.timestamp}
    # 文件: #{compile_info.file}:#{compile_info.line}
    
    %{
      module: #{inspect(compile_info.module)},
      file: "#{compile_info.file}",
      line: #{compile_info.line},
      timestamp: "#{compile_info.timestamp}",
      node: #{inspect(compile_info.node)},
      elixir_version: "#{compile_info.elixir_version}",
      otp_version: "#{compile_info.otp_version}"
    }
    """
    
    File.write(random_filename, file_content)
    IO.puts("编译时信息已保存到: #{random_filename}")
    
    # 返回一个简单的值，因为宏需要返回有效的Elixir表达式
    quote do
      unquote({:ok, compile_info})
    end
  end
end

# 使用示例
defmodule ExampleModule do
  require CompileInfoMacro
  
  # 调用宏来打印编译时信息并保存到随机文件
  CompileInfoMacro.print_compile_info(__MODULE__)
  
  def hello do
    "Hello from #{__MODULE__}"
  end
end