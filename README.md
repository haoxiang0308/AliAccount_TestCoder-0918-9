# Elixir 编译时信息宏

这个项目定义了一个Elixir宏，用于在编译时打印信息并将其保存到随机命名的.ex文件中。

## 宏功能

`CompileInfoMacro.print_compile_info/1` 宏具有以下功能：

1. 在编译时打印传入的信息
2. 将相同的信息保存到一个随机命名的.ex文件中
3. 文件名格式为 `compile_info_{timestamp}_{random_number}.ex`

## 文件说明

- `compile_info_macro.ex` - 包含宏定义的模块
- `example_usage.ex` - 宏的基本使用示例
- `demo.exs` - 更完整的演示脚本
- `compile_info_*.ex` - 随机生成的文件（每次运行都会创建新的）

## 使用方法

1. 首先引入宏模块：
```elixir
Code.require_file("compile_info_macro.ex")
```

2. 在需要记录编译时信息的模块中使用宏：
```elixir
defmodule MyModule do
  require CompileInfoMacro

  CompileInfoMacro.print_compile_info(%{
    module: __MODULE__,
    file: __ENV__.file,
    compile_time: DateTime.utc_now()
  })

  # 模块的其余部分...
end
```

## 工作原理

宏在编译时执行，这意味着：
- 信息在编译期间被收集和打印
- 随机文件在编译期间被创建
- 宏返回的值会被插入到AST中

## 示例输出

运行示例时，您会看到类似以下的输出：
```
编译时信息: %{...}
信息已保存到文件: compile_info_1761670589_575764.ex
```

同时会生成一个包含编译信息的.ex文件。