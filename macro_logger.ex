defmodule MacroLogger do
  defmacro log_compilation_info(message) do
    # 获取当前编译时信息
    file = __CALLER__.file
    line = __CALLER__.line
    module = __CALLER__.module
    
    # 在运行时生成随机文件名并获取时间戳和message值
    quote do
      # 生成随机文件名
      random_name = :crypto.strong_rand_bytes(10) |> Base.url_encode64()
      filename = "#{random_name}.ex"
      
      # 获取message的值
      message_value = unquote(message)
      
      # 获取当前时间戳
      timestamp = DateTime.utc_now() |> DateTime.to_string()
      
      # 将信息保存到随机命名的文件中
      compilation_info = %{
        message: message_value,
        file: unquote(file),
        line: unquote(line),
        module: unquote(module),
        timestamp: timestamp
      }
      
      File.write!(filename, inspect(compilation_info, pretty: true))
      
      # 打印编译时信息
      IO.puts("Compilation Info Saved to: #{filename}")
      IO.puts("Message: #{message_value}")
      IO.puts("File: #{unquote(file)}")
      IO.puts("Line: #{unquote(line)}")
      IO.puts("Module: #{unquote(module)}")
      IO.puts("Timestamp: #{timestamp}")
      
      # 返回message的值
      message_value
    end
  end
end