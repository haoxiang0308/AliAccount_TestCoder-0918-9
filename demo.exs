# 演示 Elixir 宏功能 - 编译时信息打印和保存

# 首先引入宏模块
Code.require_file("compile_info_macro.ex")

# 使用宏来记录编译时信息
defmodule Demo do
  require CompileInfoMacro

  # 使用宏记录模块编译信息
  CompileInfoMacro.print_compile_info(%{
    module: __MODULE__,
    file: __ENV__.file,
    line: __ENV__.line,
    compile_time: DateTime.utc_now(),
    elixir_version: System.version(),
    system_time: System.system_time(:second)
  })

  def test_function do
    "This is a test function"
  end
end

IO.puts("Demo 模块已编译完成")
IO.puts("查看生成的随机命名 .ex 文件以获取编译时信息")