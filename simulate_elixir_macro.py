import datetime
import random
import string
import os


def simulate_compile_info_macro(message):
    """
    模拟Elixir宏的功能：
    - 打印编译时信息
    - 将信息保存到随机命名的.ex文件中
    """
    # 生成随机文件名后缀
    random_suffix = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    filename = f"compile_info_{random_suffix}.ex"
    
    # 获取当前时间戳
    timestamp = datetime.datetime.utcnow().strftime('%Y-%m-%d %H:%M:%S.%f')[:-3] + "Z"
    
    # 模拟的编译时信息
    compile_info = {
        'message': message,
        'timestamp': timestamp,
        'file': __file__,  # 当前文件路径
        'module': __name__,  # 当前模块名
        'function': 'simulate_compile_info_macro'  # 当前函数名
    }
    
    # 打印编译时信息
    print("编译时信息:")
    print(f"  消息: {compile_info['message']}")
    print(f"  时间戳: {compile_info['timestamp']}")
    print(f"  文件: {compile_info['file']}")
    print(f"  模块: {compile_info['module']}")
    print(f"  函数: {compile_info['function']}")
    
    # 将信息保存到随机命名的.ex文件中
    file_content = f'''# 编译时信息 - {compile_info["timestamp"]}
# 来源文件: {compile_info["file"]}

{{
  "message": "{compile_info["message"]}",
  "timestamp": "{compile_info["timestamp"]}",
  "file": "{compile_info["file"]}",
  "module": "{compile_info["module"]}",
  "function": "{compile_info["function"]}"
}}
'''
    
    with open(filename, 'w', encoding='utf-8') as f:
        f.write(file_content)
    
    print(f"编译时信息已保存到: {filename}")
    
    return compile_info


# 模拟使用宏
if __name__ == "__main__":
    print("模拟Elixir宏的行为:")
    simulate_compile_info_macro("这是一个测试消息")
    
    print("\n在实际的Elixir环境中，该宏会在编译时执行，而不是运行时。")
    print("这意味着当您编译包含此宏的Elixir代码时，信息会被打印和保存。")