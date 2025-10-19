-- 生成随机命名的Lua文件并保存学生成绩表
math.randomseed(os.time()) -- 设置随机种子

-- 生成随机文件名的函数
function generate_random_filename()
    local charset = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
    local filename = "grades_"
    
    for i = 1, 8 do  -- 生成8位随机字符
        filename = filename .. charset:sub(math.random(1, #charset), math.random(1, #charset))
    end
    
    filename = filename .. ".lua"
    return filename
end

-- 学生成绩表
local student_grades = {
    {name = "张三", score = 85},
    {name = "李四", score = 92},
    {name = "王五", score = 78},
    {name = "赵六", score = 88},
    {name = "孙七", score = 95}
}

-- 计算平均分的函数
function calculate_average(grades)
    local total = 0
    local count = 0
    
    for i, student in ipairs(grades) do
        total = total + student.score
        count = count + 1
    end
    
    if count > 0 then
        return total / count
    else
        return 0
    end
end

-- 计算平均分
local average_score = calculate_average(student_grades)

-- 生成随机文件名
local random_filename = generate_random_filename()

-- 创建并写入随机命名的Lua文件
local file = io.open(random_filename, "w")
if file then
    file:write("-- 学生成绩表及平均分\n")
    file:write("local student_grades = {\n")
    
    for i, student in ipairs(student_grades) do
        file:write(string.format("    {name = \"%s\", score = %d},\n", student.name, student.score))
    end
    
    file:write("}\n\n")
    file:write(string.format("local average_score = %.2f\n", average_score))
    file:write("print(\"学生平均分: \" .. average_score)\n\n")
    file:write("-- 输出所有学生成绩\n")
    file:write("for i, student in ipairs(student_grades) do\n")
    file:write("    print(student.name .. \": \" .. student.score)\n")
    file:write("end\n\n")
    file:write("return {students = student_grades, average = average_score}\n")
    
    file:close()
    print("学生成绩表已保存到文件: " .. random_filename)
else
    print("无法创建文件: " .. random_filename)
end