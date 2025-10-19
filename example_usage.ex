defmodule ExampleModule do
  require MacroLogger

  # 使用宏记录编译时信息
  MacroLogger.log_compilation_info("Example compilation message")

  def example_function do
    "This is an example function"
  end

  # 再次使用宏
  MacroLogger.log_compilation_info("Second compilation message in the same module")
end

# 运行示例
IO.puts("Example module compiled and loaded successfully!")
IO.inspect(ExampleModule.example_function())