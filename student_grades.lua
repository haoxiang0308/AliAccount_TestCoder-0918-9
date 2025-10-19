-- Lua表存储学生成绩并计算平均分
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

-- 计算并输出平均分
local average_score = calculate_average(student_grades)
print("学生平均分: " .. string.format("%.2f", average_score))

-- 输出所有学生成绩
print("\n所有学生成绩:")
for i, student in ipairs(student_grades) do
    print(student.name .. ": " .. student.score)
end

-- 返回数据表和平均分
return {
    students = student_grades,
    average = average_score
}