defmodule TestModule do
  require MacroLogger

  # 使用宏记录编译时信息
  MacroLogger.log_compilation_info("This is a test message during compilation")

  def test_function do
    "This is a test function"
  end
end