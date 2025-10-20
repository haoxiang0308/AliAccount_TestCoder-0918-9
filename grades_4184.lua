-- Lua表存储学生成绩并计算平均分
local student_grades = {
    ["Alice"] = 85,
    ["Bob"] = 92,
    ["Charlie"] = 78,
    ["Diana"] = 96,
    ["Eve"] = 88
}

-- 计算平均分的函数
function calculate_average(grades)
    local total = 0
    local count = 0
    
    for name, grade in pairs(grades) do
        total = total + grade
        count = count + 1
    end
    
    if count > 0 then
        return total / count
    else
        return 0
    end
end

-- 计算平均分
local average = calculate_average(student_grades)

-- 输出结果
print("学生成绩:")
for name, grade in pairs(student_grades) do
    print(name .. ": " .. grade)
end

print("\n平均分: " .. string.format("%.2f", average))

-- 返回成绩表和平均分
return {
    grades = student_grades,
    average = average
}
