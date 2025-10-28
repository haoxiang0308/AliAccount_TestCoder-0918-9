defmodule Example do
  require CompileInfoMacro

  # 使用宏来打印和保存编译时信息
  CompileInfoMacro.print_compile_info(%{
    module: __MODULE__,
    file: __ENV__.file,
    line: __ENV__.line,
    compile_time: DateTime.utc_now()
  })

  def hello do
    "Hello from Example module!"
  end
end