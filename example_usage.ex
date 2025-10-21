# 引入宏定义
defmodule Example do
  require CompileTimeLogger

  # 使用宏记录编译时信息
  CompileTimeLogger.log_and_save("Hello from compile time!")
  
  def test_function do
    "Runtime function"
  end
  
  # 再次使用宏
  CompileTimeLogger.log_and_save({:tuple_example, 42, "string"})
end

# 测试另一个宏调用
defmodule AnotherExample do
  require CompileTimeLogger
  
  CompileTimeLogger.log_and_save(%{key: "value", number: 123})
end