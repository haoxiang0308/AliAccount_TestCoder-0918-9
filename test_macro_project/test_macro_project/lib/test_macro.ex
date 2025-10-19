defmodule TestMacro do
  @moduledoc """
  Documentation for `TestMacro`.
  """
  
  require CompileInfoMacro

  @doc """
  Hello world.

  ## Examples

      iex> TestMacro.hello()
      :world

  """
  def hello do
    # 使用宏打印和保存编译时信息
    CompileInfoMacro.print_and_save_compile_info("这是TestMacro模块的编译信息")
    :world
  end
  
  # 使用宏的无参数版本
  CompileInfoMacro.print_and_save_compile_info()
end
