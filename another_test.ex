# Another test file for the compile info macro
defmodule AnotherTestCompileInfo do
  require CompileInfoMacro

  # Use the macro again to verify it works in a different context
  compile_info = CompileInfoMacro.print_and_save_compile_info()

  def get_compile_info do
    unquote(Macro.escape(compile_info))
  end
end