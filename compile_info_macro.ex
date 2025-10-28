defmodule CompileInfoMacro do
  @moduledoc """
  宏模块，用于在编译时打印信息并保存到随机命名的.ex文件中
  """

  defmacro print_compile_info(info) do
    # 获取当前时间戳作为随机部分的一部分
    timestamp = System.system_time(:second)
    # 生成随机数
    random_num = :rand.uniform(1000000)
    # 创建随机文件名
    filename = "compile_info_#{timestamp}_#{random_num}.ex"
    
    # 编译时打印信息
    IO.puts("编译时信息: #{inspect(info)}")
    IO.puts("信息已保存到文件: #{filename}")
    
    # 准备要写入文件的内容
    content = """
    # 编译时生成的文件
    # 生成时间: #{DateTime.to_string(DateTime.utc_now())}
    
    # 编译信息:
    #{inspect(info)}
    
    # 文件名: #{filename}
    """
    
    # 将信息写入随机命名的文件
    File.write(filename, content)
    
    # 返回要插入到AST中的代码
    quote do
      unquote(info)
    end
  end
end