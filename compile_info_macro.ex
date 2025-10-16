defmodule CompileInfoMacro do
  @moduledoc """
  A module that provides a macro to print compile-time information
  and save it to a randomly named .ex file.
  """

  defmacro print_and_save_compile_info do
    # Get compile-time information
    module = __CALLER__.module
    file = __CALLER__.file
    line = __CALLER__.line
    
    # Create compile-time data
    compile_info = %{
      module: module,
      file: file,
      line: line,
      timestamp: DateTime.utc_now() |> DateTime.to_iso8601(),
      node: Node.self()
    }
    
    # Print compile-time information
    IO.puts("Compile-time information:")
    IO.puts("  Module: #{inspect(compile_info.module)}")
    IO.puts("  File: #{compile_info.file}")
    IO.puts("  Line: #{compile_info.line}")
    IO.puts("  Timestamp: #{compile_info.timestamp}")
    IO.puts("  Node: #{inspect(compile_info.node)}")
    
    # Generate random filename
    random_suffix = :crypto.strong_rand_bytes(8) |> Base.encode16(case: :lower)
    filename = "compile_info_#{random_suffix}.ex"
    
    # Save information to file
    file_content = """
    # Compile-time Information
    # Generated at: #{compile_info.timestamp}
    
    %{
      module: #{inspect(compile_info.module)},
      file: "#{compile_info.file}",
      line: #{compile_info.line},
      timestamp: "#{compile_info.timestamp}",
      node: #{inspect(compile_info.node)}
    }
    """
    
    File.write!(filename, file_content)
    IO.puts("Compile-time information saved to: #{filename}")
    
    # Return the compile info as an expression
    quote do
      unquote(Macro.escape(compile_info))
    end
  end
end