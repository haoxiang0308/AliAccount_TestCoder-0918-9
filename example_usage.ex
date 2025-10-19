defmodule Example do
  require CompileInfoMacro

  # 使用宏打印和保存编译时信息
  CompileInfoMacro.print_and_save_compile_info("这是示例编译信息")

  # 使用无参数版本
  CompileInfoMacro.print_and_save_compile_info()

  def test_function do
    "这是一个测试函数"
  end
end