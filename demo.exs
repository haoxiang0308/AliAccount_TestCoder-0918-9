#!/usr/bin/env elixir

# 演示Elixir宏：打印编译时信息并保存到随机命名的.ex文件中

# 引入宏定义
Code.require_file("compiler_info_macro.ex")

# 使用宏定义一个示例模块
defmodule DemoModule do
  import CompilerInfo

  def demo_function do
    IO.puts("正在执行演示函数...")
    print_and_save_compile_info()
    IO.puts("宏执行完成，编译时信息已保存到随机命名的.ex文件中")
  end
end

# 执行演示
IO.puts("开始演示Elixir编译时信息宏功能：")
DemoModule.demo_function()

# 显示生成的文件
generated_files = Path.wildcard("compile_info_*.ex")
IO.puts("\n生成的文件列表：")
Enum.each(generated_files, fn file -> 
  IO.puts("- #{file}")
end)

IO.puts("\n每个文件包含编译时的详细信息，包括时间戳、Elixir版本、OTP版本等。")