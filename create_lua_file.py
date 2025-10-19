import random
import string
import os

def generate_random_filename():
    """生成随机的Lua文件名"""
    random_chars = ''.join(random.choices(string.ascii_letters + string.digits, k=8))
    return f"grades_{random_chars}.lua"

def create_lua_file():
    # 学生成绩数据
    student_grades = [
        {"name": "张三", "score": 85},
        {"name": "李四", "score": 92},
        {"name": "王五", "score": 78},
        {"name": "赵六", "score": 88},
        {"name": "孙七", "score": 95}
    ]
    
    # 计算平均分
    total_score = sum(student["score"] for student in student_grades)
    average_score = total_score / len(student_grades)
    
    # 生成随机文件名
    random_filename = generate_random_filename()
    
    # 创建Lua文件内容
    lua_content = f"""-- 学生成绩表及平均分
local student_grades = {{
"""
    
    for student in student_grades:
        lua_content += f'    {{name = "{student["name"]}", score = {student["score"]}}},\n'
    
    lua_content += f"""}}\n
local average_score = {average_score:.2f}
print("学生平均分: " .. average_score)

-- 输出所有学生成绩
for i, student in ipairs(student_grades) do
    print(student.name .. ": " .. student.score)
end

return {{students = student_grades, average = average_score}}
"""
    
    # 写入文件
    with open(random_filename, 'w', encoding='utf-8') as f:
        f.write(lua_content)
    
    print(f"学生成绩表已保存到文件: {random_filename}")
    return random_filename

if __name__ == "__main__":
    create_lua_file()