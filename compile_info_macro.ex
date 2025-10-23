defmodule CompileInfoMacro do
  defmacro print_and_save_compile_info do
    # 获取编译时信息
    compile_time = DateTime.utc_now()
    file_name = __CALLER__.file
    module_name = __CALLER__.module
    function_name = elem(__CALLER__.function || {:unknown, 0}, 0)
    
    # 创建编译信息
    compile_info = %{
      datetime: compile_time,
      file: file_name,
      module: module_name,
      function: function_name,
      node: Node.self(),
      elixir_version: System.version(),
      otp_version: System.otp_release()
    }
    
    # 打印编译时信息
    IO.puts("=== 编译时信息 ===")
    IO.puts("时间: #{DateTime.to_string(compile_info.datetime)}")
    IO.puts("文件: #{compile_info.file}")
    IO.puts("模块: #{compile_info.module}")
    IO.puts("函数: #{compile_info.function}")
    IO.puts("节点: #{compile_info.node}")
    IO.puts("Elixir版本: #{compile_info.elixir_version}")
    IO.puts("OTP版本: #{compile_info.otp_version}")
    IO.puts("==================")
    
    # 生成随机文件名
    random_suffix = :crypto.strong_rand_bytes(8) |> Base.encode16(case: :lower)
    random_file_name = "compile_info_#{random_suffix}.ex"
    
    # 将信息保存到随机命名的.ex文件中
    file_content = """
    # 编译时信息
    # 生成时间: #{DateTime.to_string(compile_info.datetime)}
    # 源文件: #{compile_info.file}
    # 模块: #{compile_info.module}
    # 函数: #{compile_info.function}
    
    %{
      datetime: #{inspect(compile_info.datetime)},
      file: #{inspect(compile_info.file)},
      module: #{inspect(compile_info.module)},
      function: #{inspect(compile_info.function)},
      node: #{inspect(compile_info.node)},
      elixir_version: #{inspect(compile_info.elixir_version)},
      otp_version: #{inspect(compile_info.otp_version)}
    }
    """
    
    File.write(random_file_name, file_content)
    IO.puts("编译信息已保存到文件: #{random_file_name}")
    
    # 返回一个简单的值，这样宏可以被使用在表达式中
    quote do
      unquote(Macro.escape(compile_info))
    end
  end
end

# 使用示例
defmodule ExampleModule do
  require CompileInfoMacro
  
  def example_function do
    # 调用宏来打印编译时信息并保存到随机命名的.ex文件
    compile_info = CompileInfoMacro.print_and_save_compile_info()
    IO.inspect(compile_info, label: "编译信息映射")
    :ok
  end
end

# 编译模块以触发宏
ExampleModule.example_function()