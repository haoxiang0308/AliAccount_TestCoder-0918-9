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