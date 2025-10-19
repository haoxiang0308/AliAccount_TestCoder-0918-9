defmodule CompileInfoMacro do
  @moduledoc """
  宏模块，用于在编译时打印信息并保存到随机命名的.ex文件中
  """

  defmacro print_and_save_compile_info(message) do
    # 获取当前时间戳用于生成唯一文件名
    timestamp = System.system_time(:second)
    random_suffix = :rand.uniform(10000)
    filename = "/workspace/compile_info_#{timestamp}_#{random_suffix}.ex"

    # 编译时打印信息
    IO.puts("编译时信息: #{inspect(message)}")
    
    # 准备要保存的信息
    info = %{
      message: message,
      compile_time: DateTime.utc_now(),
      file: __CALLER__.file,
      line: __CALLER__.line,
      module: __CALLER__.module
    }
    
    # 保存信息到文件
    File.write!(filename, inspect(info, pretty: true))
    
    IO.puts("编译信息已保存到文件: #{filename}")
    
    # 返回宏的结果
    quote do
      unquote(message)
    end
  end
  
  # 重载宏，允许不带参数使用默认信息
  defmacro print_and_save_compile_info() do
    print_and_save_compile_info("默认编译时信息")
  end
end