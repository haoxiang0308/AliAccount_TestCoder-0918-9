# Test file for the compile info macro
defmodule TestCompileInfo do
  require CompileInfoMacro

  # Use the macro to print compile-time information and save to file
  compile_info = CompileInfoMacro.print_and_save_compile_info()

  def get_compile_info do
    unquote(Macro.escape(compile_info))
  end
end