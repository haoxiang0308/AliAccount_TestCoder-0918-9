-- 学生成绩表
local student_grades = {
    {name = "张三", score = 85},
    {name = "李四", score = 92},
    {name = "王五", score = 78},
    {name = "赵六", score = 88},
    {name = "钱七", score = 95}
}

-- 计算平均分
local total_score = 0
local student_count = #student_grades

for i, student in ipairs(student_grades) do
    total_score = total_score + student.score
end

local average_score = total_score / student_count

-- 打印结果
print("学生成绩列表:")
for i, student in ipairs(student_grades) do
    print("  " .. student.name .. ": " .. student.score)
end

print("\n总分: " .. total_score)
print("学生人数: " .. student_count)
print("平均分: " .. string.format("%.2f", average_score))

-- 将数据保存到新的随机命名文件
math.randomseed(os.time()) -- 设置随机种子
local random_number = math.random(10000, 99999)
local filename = "/workspace/grades_" .. random_number .. ".lua"

local file = io.open(filename, "w")
if file then
    file:write("-- 学生成绩数据\n")
    file:write("local student_data = {\n")
    file:write("    grades = {\n")
    
    for i, student in ipairs(student_grades) do
        file:write(string.format('        {name = "%s", score = %d},\n', student.name, student.score))
    end
    
    file:write("    },\n")
    file:write(string.format("    average_score = %.2f,\n", average_score))
    file:write(string.format("    total_students = %d,\n", student_count))
    file:write(string.format("    total_score = %d\n", total_score))
    file:write("}\n\n")
    file:write("return student_data\n")
    
    file:close()
    print("\n数据已保存到文件: " .. filename)
else
    print("无法创建文件: " .. filename)
end