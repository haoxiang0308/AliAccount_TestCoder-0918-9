# 引入宏定义
Code.require_file("compiler_info_macro.ex")

# 使用宏
defmodule TestModule do
  import CompilerInfo

  def test_function do
    print_and_save_compile_info()
    IO.puts("宏已执行完成")
  end

  def another_function do
    print_and_save_compile_info()
    IO.puts("另一个函数中的宏执行完成")
  end
end

# 调用函数来触发宏
TestModule.test_function()
TestModule.another_function()